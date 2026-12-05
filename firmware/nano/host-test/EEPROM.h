#pragma once
#include <cstdint>
#include <cstring>
struct EepromMock {
  uint8_t bytes[1024]{};
  template<class T> void get(int address, T &obj) {
    std::memcpy(&obj,bytes+address,sizeof(obj));
  }
  template<class T> void put(int address,const T &obj) {
    std::memcpy(bytes+address,&obj,sizeof(obj));
  }
} inline EEPROM;
