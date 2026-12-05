#include <cassert>
#include "../PeletovaVahaNano/PeletovaVahaNano.ino"

void advanceBy(unsigned ms, float grams) {
  sample=long(10000+grams*100);
  for(unsigned i=0;i<ms;i+=100){tick+=100; loop();}
}
void send(const char *text){
  char buffer[72];
  assert(std::strlen(text)<sizeof buffer);
  std::strcpy(buffer,text);
  command(buffer,tick);
}
void contacts(bool closed,bool open){
  pins[closedPin]=!closed;
  pins[openPin]=!open;
}
int main(){
  contacts(true,false);
  setup();
  advanceBy(800,0);
  assert(stage==Stage::Idle && !pwm);
  send("RUN");
  assert(stage==Stage::Idle);
  send("TARE");
  advanceBy(800,100);
  send("CAL 100");
  assert(countsPerG==100);
  send("PULSE 1150 1940");
  advanceBy(800,0);
  send("RUN");
  advanceBy(1000,0);
  assert(stage==Stage::Observe);
  advanceBy(300,25);
  advanceBy(400,60);
  assert(stage==Stage::Observe);
  advanceBy(200,60);
  assert(stage==Stage::Opening);
  contacts(false,true);
  advanceBy(200,60);
  assert(stage==Stage::Draining);
  advanceBy(400,4);
  assert(stage==Stage::Closing);
  contacts(true,false);
  advanceBy(1000,4);
  assert(stage==Stage::Observe && totalG==56 && baseline==4);
  send("SAVE");
  assert(!unsaved && savedSequence==1);
  totalG=0; savedSequence=0; savedSlot=totalSlots-1;
  loadSettings();
  assert(totalG==56 && savedSequence==1 && calibrated());
  advanceBy(700,20);
  assert(stage==Stage::Opening);
  advanceBy(1800,20);
  assert(stage==Stage::Fault && !pwm && pins[faultLedPin] && totalG==56);
  send("STOP");
  assert(stage==Stage::Idle && !pins[faultLedPin]);
  advanceBy(800,10);
  send("RUN");
  advanceBy(1200,10);
  assert(stage==Stage::Fault && totalG==56);
  send("STOP");
  advanceBy(300,0);
  send("RUN");
  advanceBy(1000,0);
  assert(stage==Stage::Observe);
  adcAvailable=false;
  advanceBy(1000,0);
  assert(stage==Stage::Fault && !pwm);
  puts("bench firmware scenarios passed");
}
