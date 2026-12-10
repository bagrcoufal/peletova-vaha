# Konektory pájivého pole a pořadí vodičů

[Schéma ve velkém rozlišení](konektory-pajiveho-pole.png) navazuje na [plánek osazení](osazeni-pajiveho-pole.png) a [rub s propojkami](rub-pajiveho-pole.png).

Číslování začíná vždy od vyznačeného pinu 1. Na desku se díváš ze strany součástek, s A vlevo a řadou 01 dole. Vodorovné lišty se číslují zleva doprava. Svislé J1, J7 a JP1 se číslují zdola nahoru. Na zástrčce si označ kontakt, který po zasunutí dosedne na pin 1 lišty. Pohled do čela zástrčky a pohled ze strany vodičů se vůči sobě zrcadlí.

Na straně Nano, HX711 a USB‑C se řiď nápisy u pinů. Pořadí v projektové zástrčce se může od pořadí na modulu lišit.

## J1 Servo MG90S

| Pin zástrčky | Ploška nebo svorka | Druhý konec | Funkce nebo barva |
| ---: | --- | --- | --- |
| 1 | W03 | GND | hnědý |
| 2 | W04 | +5 V serva | červený |
| 3 | W05 | SIG / D6 | žlutý |

Na desce jde pořadí odspodu W03 → W04 → W05.

## J2 Dva Hallovy snímače

| Pin zástrčky | Ploška nebo svorka | Druhý konec | Funkce nebo barva |
| ---: | --- | --- | --- |
| 1 | F09 | GND | oba snímače |
| 2 | G09 | +5 V / VCC | oba snímače |
| 3 | H09 | OUT | zavřeno / D5 |
| 4 | I09 | OUT | otevřeno / D7 |
| 5 | J09 | Volný | bez vodiče |

GND i +5 V rozboč k oběma snímačům.

## J5 Napájení a data HX711

| Pin zástrčky | Ploška nebo svorka | Druhý konec | Funkce nebo barva |
| ---: | --- | --- | --- |
| 1 | A09 | GND | HX711 |
| 2 | B09 | VCC | HX711 |
| 3 | C09 | DT / DOUT | HX711 → A0 |
| 4 | D09 | SCK | HX711 ← A1 |

Na modulu se řiď popisem vývodů.

## J8 Tři tlačítka

| Pin zástrčky | Ploška nebo svorka | Druhý konec | Funkce nebo barva |
| ---: | --- | --- | --- |
| 1 | R07 | GND | společný vodič |
| 2 | S07 | START | D2 |
| 3 | T07 | TARE | D3 |
| 4 | U07 | SEZÓNA | D4 |

Každé tlačítko spíná svůj signál na společnou GND.

## J7 Přívod z USB-C

| Pin zástrčky | Ploška nebo svorka | Druhý konec | Funkce nebo barva |
| ---: | --- | --- | --- |
| 1 | T02 | VBUS / +5 V | USB-C modul |
| 2 | T04 | GND | USB-C modul |

Rozteč 5,08 mm. T03 zůstává mezi piny volná.

## JP1 Napájecí propojka

| Pin zástrčky | Ploška nebo svorka | Druhý konec | Funkce nebo barva |
| ---: | --- | --- | --- |
| 1 | V07 | VBUS | ze vstupu |
| 2 | V08 | +5 V LOGIC | napájení logiky |

Nasadit pro provoz. Vyjmout při programování.

## J4 Displej TM162G

| Pin zástrčky | Ploška nebo svorka | Druhý konec | Funkce nebo barva |
| ---: | --- | --- | --- |
| 1 | L09 | 1 · VSS | GND |
| 2 | M09 | 2 · VCC | +5 V |
| 3 | N09 | 3 · VO | GND přes L09 |
| 4 | O09 | 4 · RS | D8 |
| 5 | P09 | 6 · E | D9 |
| 6 | Q09 | 11 · DB4 | D10 |
| 7 | R09 | 12 · DB5 | D11 |
| 8 | S09 | 13 · DB6 | D12 |
| 9 | T09 | 14 · DB7 | A2 |

Pin 5 (R/W) spoj na LCD s pinem 1 (GND). Piny 7–10, 15 a 16 zůstávají volné.

## J6a Arduino Nano · první svazek

| Pin zástrčky | Ploška nebo svorka | Druhý konec | Funkce nebo barva |
| ---: | --- | --- | --- |
| 1 | A04 | GND | zem |
| 2 | B04 | 5V | logika |
| 3 | C04 | A0 | HX711 DT |
| 4 | D04 | A1 | HX711 SCK |
| 5 | E04 | D5 | Hall zavřeno |
| 6 | F04 | D7 | Hall otevřeno |
| 7 | G04 | D6 | servo |
| 8 | H04 | D2 | START |

Na Nano připoj B04 k pinu 5V.

## J6b Arduino Nano · druhý svazek

| Pin zástrčky | Ploška nebo svorka | Druhý konec | Funkce nebo barva |
| ---: | --- | --- | --- |
| 1 | J04 | D3 | TARE |
| 2 | K04 | D4 | SEZÓNA |
| 3 | L04 | D8 | LCD RS |
| 4 | M04 | D9 | LCD E |
| 5 | N04 | D10 | LCD DB4 |
| 6 | O04 | D11 | LCD DB5 |
| 7 | P04 | D12 | LCD DB6 |
| 8 | Q04 | A2 | LCD DB7 |

Označ J6a i J6b na obou koncích kabelů.

## J3 Tenzometr · přímo na HX711

| Pin zástrčky | Ploška nebo svorka | Druhý konec | Funkce nebo barva |
| ---: | --- | --- | --- |
| 1 | E+ | Buzení + | **červený** |
| 2 | E− | Buzení − | **černý** |
| 3 | A+ | Signál + | **zelený** |
| 4 | A− | Signál − | **bílý** |

B+ a B− zůstávají volné. Barvy jsou podle specifikace 1kg tenzometru s délkou 75 mm a roztečí závitů 10 mm, který odpovídá naměřenému kusu. Zapojení ověř malým závažím při první kalibraci. [Specifikace tenzometru Drátek](https://dratek.cz/arduino-platforma/2205-vahovy-senzor-1kg.html)

Před zapnutím proměř každý svazek pípákem od pinu 1 do posledního pinu. U J6a i J6b ověř správnou zástrčku. U J7 ověř polaritu a přibližně 5 V ještě před připojením dalších modulů. U Hallových snímačů ověř VCC, GND a OUT podle konkrétních kusů. Jsou-li tlačítka se svorkami COM a NO, propojuj GND na COM a signál na NO.
