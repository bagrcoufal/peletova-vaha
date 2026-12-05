#include <Arduino.h>

#if !defined(ARDUINO_AVR_NANO)
#error Select Arduino Nano in the Arduino AVR Boards package.
#endif
#include <HX711.h>
#include <EEPROM.h>
#include <Servo.h>
#include <stddef.h>
#include <math.h>

#ifndef PELETY_OLED
#define PELETY_OLED 0  // 1 = optional SSD1306 128x64 I2C using SSD1306Ascii
#endif
#if PELETY_OLED
#include <Wire.h>
#include <SSD1306AsciiWire.h>
SSD1306AsciiWire display;
#endif

constexpr uint8_t hxDataPin = A0;
constexpr uint8_t hxClockPin = A1;
constexpr uint8_t servoPin = 6;
constexpr uint8_t closedPin = 5;
constexpr uint8_t openPin = 7;
constexpr uint8_t faultLedPin = LED_BUILTIN;

constexpr uint32_t stableMs = 500;
constexpr uint32_t travelLimitMs = 1600;
constexpr uint32_t drainMs = 400;
constexpr uint32_t motionQuietMs = 200;
constexpr uint32_t sampleLimitMs = 750;
constexpr uint32_t settleLimitMs = 5000;
constexpr float stableBandG = 0.6f;
constexpr float newBatchG = 1.2f;
constexpr float minDropG = 0.5f;
constexpr float benchLimitG = 120.0f;

HX711 scale;
Servo actuator;
enum class Stage { Idle, Jog, ManualOpen, ManualClose, ArmClose, Initial, Observe,
                   Opening, Draining, Closing, Reweigh, Fault };
Stage stage = Stage::Idle;

struct Contact {
  explicit Contact(uint8_t inputPin) : pin(inputPin) {}
  uint8_t pin;
  bool state = false;
  bool candidate = false;
  uint32_t changedAt = 0;

  void update(uint32_t now) {
    const bool value = digitalRead(pin) == LOW;
    if (value != candidate) {
      candidate = value;
      changedAt = now;
    }
    if (now - changedAt >= 30) state = candidate;
  }
};

struct Window {
  float low = 0;
  float high = 0;
  float sum = 0;
  uint32_t since = 0;
  uint32_t last = 0;
  uint16_t count = 0;

  void clear() { count = 0; }

  void add(float value, float width, uint32_t now) {
    if (!count || now - last > 230 || fmaxf(high, value) - fminf(low, value) > width
        || count >= 200) {
      low = high = sum = value;
      since = now;
      count = 1;
    } else {
      low = fminf(low, value);
      high = fmaxf(high, value);
      sum += value;
      ++count;
    }
    last = now;
  }

  bool stable(uint32_t now) const {
    return count >= 5 && last - since >= stableMs && now - last <= 230;
  }

  float mean() const { return sum / count; }
};

Contact closedContact{closedPin};
Contact openContact{openPin};
Window motionWindow;
Window rawWindow;
uint32_t entered = 0;
uint32_t lastSample = 0;
uint32_t lastSave = 0;
bool pwmEnabled = false;
bool pulseConfigured = false;
bool hasZero = false;
uint16_t closedPulse = 1100;
uint16_t openPulse = 1900;
int32_t zero = 0;
float countsPerG = 0;
float baseline = 0;
float beforeDump = 0;
float totalG = 0;
#if PELETY_OLED
float lastBatchG = 0;
#endif
unsigned unsaved = 0;
char commandBuffer[72];
size_t commandLength = 0;
bool commandOverflow = false;

struct SetupRecord {
  uint16_t version;
  uint16_t closed;
  uint16_t opened;
  int32_t offset;
  float factor;
  uint8_t flags;
  uint16_t check;
} __attribute__((packed));

struct TotalRecord {
  uint32_t sequence;
  float grams;
  uint16_t check;
} __attribute__((packed));

constexpr uint16_t setupVersion = 0x5041;
constexpr int totalStart = 32;
constexpr uint8_t totalSlots = 32;
uint32_t savedSequence = 0;
uint8_t savedSlot = totalSlots - 1;

uint16_t checksum(const void *record, size_t count) {
  const auto *bytes = static_cast<const uint8_t *>(record);
  uint16_t crc = 0xFFFF;
  for (size_t i = 0; i < count; ++i) {
    crc ^= uint16_t(bytes[i]) << 8;
    for (uint8_t bit = 0; bit < 8; ++bit) {
      crc = crc & 0x8000 ? (crc << 1) ^ 0x1021 : crc << 1;
    }
  }
  return crc;
}

bool validPulses(long closed, long opened) {
  return closed >= 700 && closed <= 2300 && opened >= 700 && opened <= 2300
         && labs(closed - opened) >= 300;
}

void saveSetup() {
  SetupRecord record{};
  record.version = setupVersion;
  record.closed = closedPulse;
  record.opened = openPulse;
  record.offset = zero;
  record.factor = countsPerG;
  record.flags = (pulseConfigured ? 1 : 0) | (hasZero ? 2 : 0);
  record.check = checksum(&record, offsetof(SetupRecord, check));
  EEPROM.put(0, record);
}

void loadSettings() {
  SetupRecord setup{};
  EEPROM.get(0, setup);
  if (setup.version == setupVersion && setup.check == checksum(&setup, offsetof(SetupRecord, check))) {
    zero = setup.offset;
    hasZero = setup.flags & 2;
    countsPerG = setup.factor;
    if ((setup.flags & 1) && validPulses(setup.closed, setup.opened)) {
      closedPulse = setup.closed;
      openPulse = setup.opened;
      pulseConfigured = true;
    }
  }
  for (uint8_t slot = 0; slot < totalSlots; ++slot) {
    TotalRecord record{};
    EEPROM.get(totalStart + slot * sizeof(record), record);
    if (!isfinite(record.grams) || record.grams < 0 ||
        record.check != checksum(&record, offsetof(TotalRecord, check))) continue;
    if (static_cast<int32_t>(record.sequence - savedSequence) > 0) {
      savedSequence = record.sequence;
      savedSlot = slot;
      totalG = record.grams;
    }
  }
}

void enter(Stage next, uint32_t now) {
  stage = next;
  entered = now;
  motionWindow.clear();
}

void stopPwm() {
  if (!pwmEnabled) return;
  actuator.detach();
  pwmEnabled = false;
  pinMode(servoPin, OUTPUT);
  digitalWrite(servoPin, LOW);
}

void fault(const __FlashStringHelper *reason, uint32_t now) {
  stopPwm();
  enter(Stage::Fault, now);
  digitalWrite(faultLedPin, HIGH);
  Serial.print(F("CHYBA "));
  Serial.println(reason);
}

bool drive(uint16_t pulse, Stage next, uint32_t now) {
  actuator.writeMicroseconds(pulse);
  if (!pwmEnabled) {
    actuator.attach(servoPin);
    pwmEnabled = actuator.attached();
  }
  if (!pwmEnabled) {
    fault(F("nelze ovladat servo"), now);
    return false;
  }
  rawWindow.clear();
  enter(next, now);
  return true;
}

bool calibrated() {
  return hasZero && isfinite(countsPerG) && fabsf(countsPerG) >= 1.0f;
}

void saveTotal(uint32_t now) {
  if (!unsaved) return;
  TotalRecord record{};
  record.sequence = savedSequence + 1;
  record.grams = totalG;
  record.check = checksum(&record, offsetof(TotalRecord, check));
  const uint8_t slot = (savedSlot + 1) % totalSlots;
  EEPROM.put(totalStart + slot * sizeof(record), record);
  savedSequence = record.sequence;
  savedSlot = slot;
  lastSave = now;
  unsaved = 0;
}

void help() {
  Serial.println(F("115200, konec radku LF. PULSE zavreno otevreno, JOG us, OPEN, CLOSE"));
  Serial.println(F("TARE (prazdna), CAL gramy, RUN (prazdna), STOP, STATUS, SAVE, HELP"));
}

void command(char *line, uint32_t now) {
  if (!strcmp(line, "STOP")) {
    stopPwm();
    enter(Stage::Idle, now);
    digitalWrite(faultLedPin, LOW);
    Serial.println(F("STOP: PWM vypnuto"));
    return;
  }
  if (!strcmp(line, "HELP")) {
    help();
    return;
  }
  if (!strcmp(line, "STATUS")) {
    Serial.print(F("stav=")); Serial.print(static_cast<unsigned>(stage));
    Serial.print(F(" zavreno=")); Serial.print(closedContact.state);
    Serial.print(F(" otevreno=")); Serial.print(openContact.state);
    Serial.print(F(" counts/g=")); Serial.print(countsPerG, 3);
    Serial.print(F(" celkem_g=")); Serial.println(totalG, 2);
    return;
  }
  if (!strcmp(line, "SAVE")) {
    saveTotal(now);
    Serial.print(F("celkem_g=")); Serial.println(totalG, 2);
    return;
  }
  if (stage != Stage::Idle) {
    Serial.println(F("Nejdriv STOP."));
    return;
  }

  long a, b;
  char tail;
  if (sscanf_P(line, PSTR("PULSE %ld %ld %c"), &a, &b, &tail) == 2) {
    if (!validPulses(a, b)) {
      Serial.println(F("Neplatne pulzy; zmer koncove polohy bez tlaku na doraz."));
      return;
    }
    closedPulse = a;
    openPulse = b;
    pulseConfigured = true;
    saveSetup();
    Serial.print(F("zavreno_us=")); Serial.print(closedPulse);
    Serial.print(F(" otevreno_us=")); Serial.println(openPulse);
  } else if (sscanf_P(line, PSTR("JOG %ld %c"), &a, &tail) == 1) {
    if (a < 700 || a > 2300) {
      Serial.println(F("JOG: 700 az 2300 us, nejprve bez nasazeneho kotouce."));
      return;
    }
    drive(a, Stage::Jog, now);
  } else if (!strcmp(line, "OPEN") || !strcmp(line, "CLOSE")) {
    if (!pulseConfigured) { Serial.println(F("Nejdriv nastav PULSE.")); return; }
    const bool open = line[0] == 'O';
    drive(open ? openPulse : closedPulse, open ? Stage::ManualOpen : Stage::ManualClose, now);
  } else if (!strcmp(line, "TARE")) {
    if (!closedContact.state || openContact.state || !rawWindow.stable(now)) {
      Serial.println(F("Prazdna zavrena komora musi byt ustalena."));
      return;
    }
    zero = lroundf(rawWindow.mean());
    hasZero = true;
    saveSetup();
    Serial.print(F("nula=")); Serial.println((long)zero);
  } else if (!strncmp(line, "CAL ", 4)) {
    char *end;
    const float grams = strtod(line + 4, &end);
    if (end == line + 4 || *end) {
      Serial.println(F("Zadej CAL a hmotnost zavazi v gramech s desetinnou teckou."));
      return;
    }
    if (!hasZero || !closedContact.state || openContact.state || !rawWindow.stable(now)
        || !isfinite(grams) || grams < 10 || grams > 300) {
      Serial.println(F("Potrebujes TARE a ustalene zavazi 10 az 300 g."));
      return;
    }
    const float factor = (rawWindow.mean() - zero) / grams;
    if (!isfinite(factor) || fabsf(factor) < 1.0f) {
      Serial.println(F("Signal se dost nezmenil. Zkontroluj zatizeni."));
      return;
    }
    countsPerG = factor;
    saveSetup();
    Serial.print(F("counts/g=")); Serial.println(countsPerG, 3);
  } else if (!strcmp(line, "RUN")) {
    if (!calibrated() || !pulseConfigured) {
      Serial.println(F("Nejdriv PULSE, TARE a CAL."));
      return;
    }
    drive(closedPulse, Stage::ArmClose, now);
  } else {
    help();
  }
}

void pollSerial(uint32_t now) {
  while (Serial.available()) {
    const char c = Serial.read();
    if (c == '\r') continue;
    if (c == '\n') {
      if (!commandOverflow && commandLength) {
        commandBuffer[commandLength] = '\0';
        command(commandBuffer, now);
      }
      commandLength = 0;
      commandOverflow = false;
    } else if (commandLength + 1 < sizeof(commandBuffer)) {
      commandBuffer[commandLength++] = c;
    } else {
      commandOverflow = true;
    }
  }
}

void onMass(float mass, uint32_t now) {
  if (stage != Stage::Initial && stage != Stage::Observe && stage != Stage::Reweigh) return;
  if (mass > benchLimitG || mass < -5.0f) {
    fault(F("hmotnost mimo rozsah stolni zkousky"), now);
    return;
  }

  if (now - entered < motionQuietMs) return;
  motionWindow.add(mass, stableBandG, now);
  if (!motionWindow.stable(now)) return;
  const float steady = motionWindow.mean();

  if (stage == Stage::Initial) {
    if (fabsf(steady) > 4.0f) {
      fault(F("RUN vyzaduje prazdnou zvazenou komoru"), now);
      return;
    }
    baseline = steady;
    enter(Stage::Observe, now);
  } else if (stage == Stage::Observe && steady - baseline >= newBatchG) {
    beforeDump = steady;
    drive(openPulse, Stage::Opening, now);
  } else if (stage == Stage::Reweigh) {
    const float dispensed = beforeDump - steady;
    if (dispensed < minDropG) {
      fault(F("ubytek se nepotvrdil; zkontroluj komoru a klapku"), now);
      return;
    }
    totalG += dispensed;
    ++unsaved;
#if PELETY_OLED
    lastBatchG = dispensed;
#endif
    Serial.print(F("davka_g=")); Serial.print(dispensed, 2);
    Serial.print(F(" zbytek_g=")); Serial.print(steady, 2);
    Serial.print(F(" celkem_kg=")); Serial.println(totalG / 1000.0, 4);
    if (unsaved >= 25) saveTotal(now);
    baseline = steady;
    enter(Stage::Observe, now);
  }
}

void advance(uint32_t now) {
  if (stage == Stage::Idle || stage == Stage::Fault) return;
  const uint32_t elapsed = now - entered;
  if (stage == Stage::Jog) {
    if (elapsed >= 650) { stopPwm(); enter(Stage::Idle, now); }
    return;
  }
  if (openContact.state && closedContact.state) {
    fault(F("sepnuly oba koncove kontakty"), now);
    return;
  }

  switch (stage) {
    case Stage::ManualOpen:
    case Stage::Opening:
      if (openContact.state && !closedContact.state) {
        if (stage == Stage::Opening) enter(Stage::Draining, now);
        else enter(Stage::Idle, now);
      } else if (elapsed > travelLimitMs) fault(F("otevreni nepotvrzeno"), now);
      return;

    case Stage::ManualClose:
    case Stage::ArmClose:
    case Stage::Closing:
      if (closedContact.state && !openContact.state) {
        if (stage == Stage::ArmClose) enter(Stage::Initial, now);
        else if (stage == Stage::Closing) enter(Stage::Reweigh, now);
        else enter(Stage::Idle, now);
      } else if (elapsed > travelLimitMs) fault(F("zavreni nepotvrzeno"), now);
      return;

    case Stage::Draining:
      if (!openContact.state) fault(F("kotouc opustil otevrenou polohu"), now);
      else if (elapsed >= drainMs) drive(closedPulse, Stage::Closing, now);
      return;

    case Stage::Initial:
    case Stage::Observe:
    case Stage::Reweigh:
      if (!closedContact.state) fault(F("kotouc neni zavreny"), now);
      else if (now - lastSample > sampleLimitMs) fault(F("HX711 neodpovida"), now);
      else if (stage != Stage::Observe && elapsed > settleLimitMs) fault(F("vaha se neustalila"), now);
      return;

    default:
      return;
  }
}

void setup() {
  Serial.begin(115200);
  pinMode(closedPin, INPUT_PULLUP);
  pinMode(openPin, INPUT_PULLUP);
  pinMode(faultLedPin, OUTPUT);
  pinMode(servoPin, OUTPUT);
  digitalWrite(servoPin, LOW);
  digitalWrite(faultLedPin, LOW);
  scale.begin(hxDataPin, hxClockPin);

  loadSettings();
#if PELETY_OLED
  Wire.begin();
  Wire.setWireTimeout(2500, true);
  display.begin(&Adafruit128x64, 0x3C);
  display.setFont(System5x7);
  display.setCursor(0, 0);
  display.print(F("VAHA PELET"));
#endif
  lastSample = lastSave = millis();
  help();
}

#if PELETY_OLED
void updateDisplay(uint32_t now) {
  static uint32_t lastRefresh = 0;
  static Stage shownStage = Stage::Fault;
  static float shownTotal = -1;
  if (stage == shownStage && totalG == shownTotal) return;
  if (now - lastRefresh < 400) return;
  lastRefresh = now;
  shownStage = stage;
  shownTotal = totalG;
  display.setCursor(0, 2);
  if (stage == Stage::Fault) display.print(F("CHYBA"));
  else if (stage == Stage::Idle) display.print(F("STOP"));
  else if (stage == Stage::Observe) display.print(F("VAZENI"));
  else display.print(F("KOTOUC"));
  display.clearToEOL();
  display.setCursor(0, 4);
  display.print(lastBatchG, 1);
  display.print(F(" g davka"));
  display.clearToEOL();
  display.setCursor(0, 6);
  display.print(totalG / 1000.0f, 3);
  display.print(F(" kg sum"));
  display.clearToEOL();
}
#endif

void loop() {
  const uint32_t now = millis();
  closedContact.update(now);
  openContact.update(now);
  pollSerial(now);
  advance(now);

  if (scale.is_ready()) {
    const long raw = scale.read();
    lastSample = now;
    const float rawBand = calibrated() ? fmaxf(60, fabsf(countsPerG) * stableBandG) : 180;
    rawWindow.add(raw, rawBand, now);
    if (calibrated()) onMass((float(raw) - zero) / countsPerG, now);
  }
  if (unsaved && now - lastSave >= 60000) saveTotal(now);
#if PELETY_OLED
  updateDisplay(now);
#endif
}
