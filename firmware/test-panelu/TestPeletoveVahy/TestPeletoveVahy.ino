#include <LiquidCrystal.h>

// TM162G. Argumenty jsou RS, E, DB4, DB5, DB6 a DB7.
LiquidCrystal lcd(8, 9, 10, 11, 12, A2);

struct Button {
  uint8_t pin;
  const char *label;
  bool lastReading;
  bool stableState;
  unsigned long changedAt;
};

Button buttons[] = {
  {2, "START/STOP", HIGH, HIGH, 0},
  {3, "TARE", HIGH, HIGH, 0},
  {4, "SEZONA", HIGH, HIGH, 0},
};

constexpr unsigned long debounceMs = 30;

void setup() {
  Serial.begin(115200);
  pinMode(LED_BUILTIN, OUTPUT);
  for (const Button &button : buttons) {
    pinMode(button.pin, INPUT_PULLUP);
  }

  lcd.begin(16, 2);
  lcd.print(F("Test TM162G"));
  lcd.setCursor(0, 1);
  lcd.print(F("Stiskni tlacitko"));
  Serial.println(F("Test pripraven. Stiskni tlacitko D2, D3 nebo D4."));
}

void loop() {
  const unsigned long now = millis();
  bool anyPressed = false;

  for (Button &button : buttons) {
    const bool reading = digitalRead(button.pin);
    if (reading != button.lastReading) {
      button.lastReading = reading;
      button.changedAt = now;
    }

    if (reading != button.stableState && now - button.changedAt >= debounceMs) {
      button.stableState = reading;
      if (reading == LOW) {
        lcd.setCursor(0, 1);
        lcd.print(F("                "));
        lcd.setCursor(0, 1);
        lcd.print(button.label);
        Serial.print(F("Stisk D"));
        Serial.print(button.pin);
        Serial.print(F("  "));
        Serial.println(button.label);
      }
    }

    if (button.stableState == LOW) {
      anyPressed = true;
    }
  }

  digitalWrite(LED_BUILTIN, anyPressed ? HIGH : LOW);
}
