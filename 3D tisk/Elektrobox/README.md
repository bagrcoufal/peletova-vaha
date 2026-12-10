# Zkušební čelo elektroniky

[Zkušební STL](celo-zkusebni.stl) se tiskne vnější stranou naplocho na podložce. Čelo má 132 × 64 × 3 mm. Bez podpor lze ověřit zasunutí LCD, dosednutí na čtyři sloupky i montáž tlačítek.

| Prvek | Rozměr |
| --- | --- |
| Část LCD procházející čelem, podle měření | 106 × 35,5 mm |
| Výřez LCD v modelu | 106,5 × 36,0 mm |
| Rozteč středů sloupků | 115 × 37 mm |
| Dosedací rovina LCD | 4 mm za vnějším lícem |
| Přesah LCD | 1 mm před čelem při vzdálenosti 5 mm mezi lícem LCD a dosedací rovinou |
| Tlačítka v řadě | 3 otvory Ø11,8 mm podle nastavení 11,5 + 0,3 mm, sousední středy 32 mm |
| Slepé otvory sloupků | Zkušební vodicí Ø2 mm, podle skutečných šroubů |

[Model OpenSCAD](../Zdroje/elektro-box/elektro-box.scad) se otevírá na [detailu držáku USB‑C](detail-usb.png). V nabídce `dil` lze přepnout na celý box o hloubce 45 mm nebo na zkušební čelo pro tisk. Koncept obsahuje držák USB‑C na spodní straně s roztečí 16,5 mm. Středy vodicích otvorů leží 3,5 mm od vnějšího líce spodní stěny ve směru zasunutí zástrčky. Konektor přečnívá přes hranu desky o 1,5 mm, takže je pod hranou desky odlehčení. Výřez 9,6 × 4,0 mm, výška jeho osy vůči desce a vodicí otvory Ø2 mm jsou zkušební hodnoty.  K finálnímu návrhu zbývá ověřit obrys zadní části LCD, délku závitu a prostor pro koncovky tlačítek, rozměry USB‑C modulu. [Původní návrh zapojení](../../dokumentace/panel-elektroniky.md)


## Rozložení elektroniky

V nabídce `dil` vyber **Rozložení elektroniky**. [Náhled zezadu](rozlozeni-elektroniky.png) ukazuje pájivé pole za LCD uprostřed, HX711 vlevo dole, USB‑C uprostřed spodní stěny a Nano ve vlastní kolébce vpravo. Náhled vynechává zadní rám, aby byly vidět desky i konektory.

HX711 má zaměřený obrys **21 × 34 mm** a rozteč otvorů **15 mm** napříč deskou. Středy otvorů jsou **5 mm od bližší krátké hrany**. PCB LCD, HX711, USB‑C a pájivého pole mají montážní otvory Ø3 mm. V tištěném boxu jsou přidané dva sloupky pro HX711 se slepými vodicími otvory Ø2 mm pro zkoušku se šrouby M2,5. Před finálním tiskem se ještě ověří přístup k mini‑USB Nano při zasunutém kabelu.


Pájivé pole má obrys **70 × 30 mm**, rozteč otvorů **66 × 26 mm** a průchozí otvory **Ø3 mm**. Tisknou se dva stejné [můstky](mustek-pajiveho-pole.stl), širokou stranou naplocho. Můstky se uchycují do boxu přes průchozí Ø2,8 mm. Deska nad nimi dosedá na čtyři distanční výstupky, které ponechávají 2 mm pro spodní pájené vývody. Do slepých otvorů Ø2 mm v můstcích a v boxu se při zkoušce použijí šrouby M2,5. Délku šroubů zvol podle tloušťky dílů a hloubky otvorů.


## Kolébka Nano V3.0

[Kolébku](kolebka-nano-v3.stl) vytiskni naplocho se západkami vzhůru. V návrhu boxu má vlastní dvojici kotev na pravé bočnici. Otvory v kolébce mají **Ø2,8 mm**, rozteč **24 mm** a počítají se šrouby M2,5. Připevni kolébku k boxu a potom do ní opatrně usaď Nano konektorem mini‑USB dolů. Čtyři západky drží desku za rohy. Uprostřed je otvor pro pájené kolíky.

Návrh používá referenční desku Nano V3.0 **43,2 × 18 × 1,6 mm** a celkovou vůli **0,45 mm** v šířce i délce. Před finálním tiskem ověř lícování na vlastním Nano a prostor pro nasazený mini‑USB kabel. [Náhled kolébky](kolebka-nano-v3.png) · [Mechanický výkres Arduino Nano](https://docs.arduino.cc/resources/datasheets/A000005-datasheet.pdf#page=11)


Pájivé pole je vycentrované mezi horní a spodní stěnou. Vnitřní výška boxu je 59 mm. Deska vysoká 30 mm má u obou delších hran **14,5 mm** k vnitřnímu líci stěny. J5, J2, J4, J6a a J6b jsou v modelu rohové. J8, JP1, J1 a J7 jsou rovné. Pro rohové zástrčky s kabelem je v CAD ověřená orientační obálka do **13,5 mm od osy kolíků** směrem k hraně. Přeměř skutečné zástrčky včetně ohybu kabelů.

Vycentrování desky mění polohu dvou dosedacích výstupků na můstku. Pro tuto verzi použij aktuální můstek ve dvou kusech.


## Délky šroubů

| Uchycení | Počet a velikost | Hloubka slepého otvoru v CAD |
| --- | --- | ---: |
| LCD a USB‑C modul | 6× M2,5 × 4 mm (4 + 2) | 3,0 mm u LCD, 3,3 mm u USB‑C |
| HX711 | 2× M2,5 × 6 mm | 6 mm |
| Pájivé pole k můstkům | 4× M2,5 × 5 mm | 4,6 mm |
| Můstky k boxu | 4× M2,5 × 8 mm | 6 mm |
| Kolébka Nano k boxu | 2× M2,5 × 6 mm | 6 mm |
| Box přes přírubu k plášti | 4× M3 × 16 mm s maticemi a podložkami | Průchozí spoj, délku dolaď podle protirámečku a těsnění |

Pro PCB tabulka předpokládá tloušťku přibližně 1,6 mm a metrické šrouby s nezápustnou hlavou. Délka se měří pod hlavou. U každého slepého otvoru zkontroluj skutečnou hloubku a délku zašroubování. U LCD zabere šroub M2,5 × 4 mm při tloušťce desky 1,6 mm přibližně 2,4 mm. U tlačítek použij matice z balení.
