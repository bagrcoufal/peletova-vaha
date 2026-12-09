# Zapojení Arduino Nano V3.0

## Napájení a signály

```mermaid
flowchart LR
    usb["Mini-USB"] --> nano["Arduino Nano V3.0"]
    usb --> logic["+5 V z Nano"]
    logic --> hx["HX711"]
    logic --> hall["2× Hallův spínač"]
    logic -->|"+5 V · pin 2 VCC"| lcd["LCD TM162G"]
    nano --- ground["Společná GND"]
    ground ---|"Piny 1 VSS, 3 VO a 5 R/W"| lcd
    snimac["Tenzometr 1 kg"] -->|"E+, E−, A+, A−"| hx
    hx -->|"DAT A0 · CLK A1"| nano
    hall -->|"D5 zavřeno · D7 otevřeno"| nano
    buttons["Tři tlačítka"] -->|"D2, D3, D4"| nano
    nano -->|"D8 až D12 a A2"| lcd
    nano -->|"D6 signál"| servo["Servo MG90S"]
    supply["Samostatný zdroj 5 V / 2 A"] -->|"Napájení serva"| servo
    supply --- ground
```

Nano běží z mini-USB. Pin 5V z Nano napájí logiku na červené liště nepájivého pole a GND jde na modrou lištu. Servo napájej přímo z vlastního stabilizovaného zdroje. Připoj GND zdroje ke GND Nano a kladný výstup zdroje serva veď pouze k servu. Všechny signály mají společnou zem.

## Váha a výsyp

| Nano | Zařízení nebo signál |
|---|---|
| A0 | HX711 DAT / DOUT |
| A1 | HX711 CLK / SCK |
| D5 | Hallův spínač ZAVŘENO |
| D6 | Signál serva |
| D7 | Hallův spínač OTEVŘENO |

Tenzometr zapoj k HX711 podle označení signálů `E+` a `E−` pro buzení můstku a `A+` a `A−` pro měřicí výstup. U použitého typu ověř barvy vodičů. Napájecí svorky HX711 zapoj podle označení na modulu.

Samostatné Hallovy spínače mají napájení z logické větve 5 V. Každý výstup má vlastní pull-up 4,7 kΩ na 5 V a při sepnutí jde do nuly. Před složením ověř pinout konkrétního typu a polaritu magnetu.

Svazek od obou snímačů a serva přichyť k vnitřním tyčím M4. Mezi váženým rámem a pevnou základnou nech volnou smyčku z pružných vodičů. Po přichycení svazku ověř, že se při zatížení váha ustálí a po odlehčení se vrací na nulu.

## Ověřený test panelu s TM162G

| Pin LCD | Signál | Zapojení |
|---:|---|---|
| 1 | VSS | GND |
| 2 | VCC | +5 V |
| 3 | VEE / VO | GND, ověřený pevný kontrast |
| 4 | RS | D8 |
| 5 | R/W | GND |
| 6 | E | D9 |
| 7–10 | DB0–DB3 | Volné |
| 11 | DB4 | D10 |
| 12 | DB5 | D11 |
| 13 | DB6 | D12 |
| 14 | DB7 | A2 |
| 15–16 | Plošky podsvícení | Volné u ověřeného kusu |

Při pohledu zepředu na ověřený TM162G se spodní lištou je fyzické pořadí pinů **zprava 15, 16, 1, 2, 3 až 14**. U jiného modulu ověř orientaci podle značení a výkresu. [Výkres TM162G](https://datasheet4u.com/pdf/534323/tm162g.pdf)

| Nano | Tlačítko |
|---|---|
| D2 | START/STOP |
| D3 | TARE |
| D4 | SEZÓNA |

Každé tlačítko spíná mezi vstup Nano a GND. Test používá interní `INPUT_PULLUP`.

## Stav softwaru

Na stolním Nano byl ověřen [samostatný test LCD a tlačítek](../firmware/test-panelu/TestPeletoveVahy). [Firmware váhy](../firmware/nano) zatím ovládá vážení a výsyp přes sériovou linku a podporuje volitelný OLED. Spojení obou programů, obsluha LCD v programu váhy, sezónní reset a evidence topného cyklu jsou rozpracované.
