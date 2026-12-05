#pragma once
struct Servo {
  void attach(int){pwm=true;}
  void detach(){pwm=false;}
  bool attached() const{return pwm;}
  void writeMicroseconds(int){}
};
