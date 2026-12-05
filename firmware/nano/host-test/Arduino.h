#pragma once
#include <cstddef>
#include <cstdint>
#include <cstdlib>
#include <cstdio>
#include <cstring>
constexpr int LOW=0, HIGH=1, OUTPUT=1, INPUT_PULLUP=2, LED_BUILTIN=13, A0=14, A1=15;
using __FlashStringHelper=char;
#define F(x) x
#define PSTR(x) x
#define sscanf_P sscanf
inline uint32_t tick;
inline bool pins[40];
inline bool pwm;
inline uint32_t millis(){return tick;}
inline void pinMode(uint8_t,int){}
inline void digitalWrite(uint8_t pin,int value){pins[pin]=value;}
inline int digitalRead(uint8_t pin){return pins[pin];}
struct SerialMock{
  void begin(int){}
  int available(){return 0;}
  int read(){return -1;}
  void println(const char* x){puts(x);}
  template<typename T> void println(T,int=0){}
  template<typename T> void print(T,int=0){}
} inline Serial, SerialUSB;
