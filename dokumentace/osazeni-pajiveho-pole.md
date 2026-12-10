# Osazení pájivého pole

Deska má **70 × 30 mm**. Návrh používá mřížku popsanou **A–X a 01–10**. Souřadnice jsou při pohledu ze strany součástek. Natoč desku tak, aby písmeno A bylo vlevo a řada 01 dole. Před pájením si na rub přenes značku A01 a ověř multimetrem, zda jsou sousední plošky oddělené.

![Pohled shora na osazení](osazeni-pajiveho-pole.png)

[Detail R1, R2 a kondenzátorů C1–C4 včetně polarity](detail-odporu-a-kondenzatoru.png) ukazuje přesné pájecí body u Hallových snímačů, serva a HX711.

[Rub desky s trasami propojek](rub-pajiveho-pole.png) je zrcadlený zleva doprava. Při pohledu ze strany pájení je A vpravo a řada 01 dole. Barevné čáry značí izolované vodiče. Tečky vyznačují pájené plošky.

## Konektory

[Podrobné pořadí vodičů v zástrčkách](konektory-pajiveho-pole.md) přiřazuje ke každému pinu lišty plošku a cílový pin na modulu.

| Označení | Pozice od pinu 1 | Zapojení ve stejném pořadí |
| --- | --- | --- |
| J1 Servo | W03, W04, W05 | GND, +5V_SERVO, D6 |
| J2 Hall | F09 až J09 | GND, +5V_LOGIC, D5 zavřeno, D7 otevřeno, volný |
| J3 Tenzometr | U modulu HX711 | E+ červený, E− černý, A+ zelený, A− bílý |
| J4 LCD | L09 až T09 | GND, +5V_LOGIC, VO, RS/D8, E/D9, DB4/D10, DB5/D11, DB6/D12, DB7/A2 |
| J5 HX711 | A09 až D09 | GND, +5V_LOGIC, DOUT/A0, SCK/A1 |
| J6a Nano | A04 až H04 | GND, 5V, A0, A1, D5, D7, D6, D2 |
| J6b Nano | J04 až Q04 | D3, D4, D8, D9, D10, D11, D12, A2 |
| J7 přívod USB‑C | T02, T04 | VBUS/+5 V, GND. Lze použít dvoupólovou svorku s roztečí 5,08 mm nebo připájet oba vodiče přímo. |
| J8 tlačítka | R07 až U07 | Společná GND, START/STOP/D2, TARE/D3, SEZÓNA/D4 |
| JP1 napájení logiky | V07, V08 | VBUS ze vstupu, +5V_LOGIC |

J5, J2 a J4 použij rohové a otoč je k horní delší hraně desky. J6a a J6b jsou rohové směrem k dolní delší hraně. **J8, JP1, J1 a přívod USB‑C na J7 zůstávají rovné.** Souřadnice kolíků zůstávají podle tabulky. Při zkoušce nasaď i protikusy s vodiči a ověř ohyb kabelů.

U odpojovaných svazků označ pin 1 na desce i na kabelu. U J1 a J7 použij konektor dimenzovaný na skutečný proud nebo připájený svazek s odlehčením tahu. J6a a J6b jsou dva odpojitelné svazky od Nano, takže se deska připojí samostatně mimo pole.

## Napájení z USB‑C

- Z červeného USB‑C modulu zaveď na pole dva vodiče, **VBUS → T02** a **GND → T04**. Vodiče D+ a D− se pro napájení nepřipojují. Před připojením dalších modulů ověř polaritu a napětí přibližně 5 V. Odpory CC jsou na modulu osazené. Před zapojením ostatních desek ověř 5 V i po otočení USB-C zástrčky.
- Na spodku desky veď přímo **T02 → W04** a **T04 → W03** krátkými vodiči přibližně **0,34 mm²**. Na W04 a W03 připoj paralelně elektrolyt **C1 (470–1000 µF / min. 10 V)** a keramiku **C2 (100 nF)**. Elektrolyt dej naležato mezi řady 04 a 09 a ověř jeho výšku vůči zadnímu dílu. Kladný vývod jde na W04.
- Z bodu **T02** odboč také na **V07**. Za JP1 vede **V08** na rozvod **+5V_LOGIC**, například přes I06. Zem logiky veď vlastní odbočkou z **T04**, například přes A06. Návrat serva vede přímo do T04.
- **Zem logiky:** A06 propojit s A04, A09, F09, L09 a R07. **+5V_LOGIC:** I06 propojit s V08, B04, B09, G09, M09, E06 a J06. Kladné propojky pro servo a logiku se potkají na vstupu jen při zasunuté JP1.
- Pro programování vyjmi JP1 a odpoj přívod USB‑C i servo. Připoj mini‑USB Nano k počítači podle [postupu zapojení](panel-elektroniky.md#napájení).

## Pevný kontrast LCD

Stolní zkouška s konkrétním LCD TM162G potvrdila dobrou čitelnost po připojení pinu **3 (VO)** na pin **1 (GND)**. Ve finálním zapojení propoj na rubu pole izolovaným drátkem **N09–L09**. Ploška **M09** mezi nimi patří na **+5 V**.

## Signálové propojky

Propojky veď izolovanými vodiči na spodní straně. Při křížení vodičů dbej na to, aby se spojily jen plošky uvedené v tabulce.

| Signál | Propojené plošky |
| --- | --- |
| DOUT / SCK | C09–C04 a D09–D04 |
| Hall zavřeno / otevřeno | H09–E04–E07 a I09–F04–J07 |
| Servo PWM | W05–G04 |
| Tlačítka D2 / D3 / D4 | S07–H04, T07–J04 a U07–K04 |
| Kontrast VO | N09–L09 |
| LCD RS / E / DB4 / DB5 / DB6 / DB7 | O09–L04, P09–M04, Q09–N04, R09–O04, S09–P04, T09–Q04 |

- Připájej **R1 4,7 kΩ mezi E06–E07** a **R2 4,7 kΩ mezi J06–J07**. Každý odpor přitahuje jeden Hallův výstup k +5V_LOGIC.
- Kondenzátory **C3 (10 µF)** a **C4 (100 nF)** připájej paralelně mezi VCC a GND co nejblíž HX711. Pokud je C3 elektrolyt, má kladný vývod na VCC. Tenzometr připoj přímo k HX711. Analogové vodiče veď mimo proudový svazek serva.
- Před připojením Nano nejdřív zkontroluj, že mezi VBUS a GND není zkrat. S odpojenou JP1 ověř, že se na V08 z USB‑C nepřenáší 5 V. Po zasunutí JP1 ověř polaritu a napětí na napájecích konektorech.

Rozložení je návrh pro ruční pájení. Výšku svorky, kondenzátoru a nasazených zástrček je potřeba ověřit v boxu.
