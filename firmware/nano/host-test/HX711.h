#pragma once
inline long sample;
inline bool adcAvailable=true;
struct HX711{
  void begin(int,int){}
  bool is_ready(){return adcAvailable;}
  long read(){return sample;}
};
