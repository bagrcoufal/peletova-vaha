# Vyjímatelný panel elektroniky s USB‑C

Návrh pro stolní prototyp. Čelo boxu nese LCD TM162G a tři tlačítka. Krátké distanční můstky spojují čelo s pájivým polem. Nano V3.0 a HX711 se vyjímají spolu s panelem. V kazetě zůstávají servo, oba Hallovy snímače a tenzometr.

## Napájení

```mermaid
flowchart LR
    charger["Vyhrazený USB‑C zdroj 5 V / 3 A"] --> input["Panelová USB‑C zásuvka<br/>Modul 5 V s CC1 a CC2"]
    input --> star["Rozvod +5 V a GND"]
    star -->|"+5 V a GND vlastní dvojicí vodičů"| servo["J1 · Servo<br/>470–1000 µF + 100 nF"]
    star -->|"+5 V přes propojku JP1"| logic["+5V_LOGIC"]
    star --- ground["Společná GND"]
    logic --> nano["Nano · pin 5V"]
    logic --> hx["HX711 · pin VCC"]
    logic --> hall["J2 · 2× Hall 3144"]
    logic -->|"+5 V · J4/M09 · LCD pin 2 VCC"| panel["J4 · LCD TM162G"]
    ground ---|"J4/L09 · LCD piny 1 VSS a 5 R/W"| panel
    ground ---|"Propojka L09–N09 · LCD pin 3 VO"| panel
    nano -->|D6| servo
    hall -->|D5 a D7| nano
    hx -->|A0 a A1| nano
    cell["J3 · Tenzometr"] --- hx
```

- Použij pevný režim **5 V** a zdroj, který na použitém portu při 5 V deklaruje **3 A**. Pro USB‑C ↔ USB‑C použij vstupní modul s vlastním odporem 5,1 kΩ z CC1 na GND a druhým z CC2 na GND. U použitého modulu jsou odpory CC osazené. Zásuvku přišroubuj k boxu nebo uchyť na samostatný šroubovaný držák. [Zapojení 5V vstupu USB‑C podle TI](https://www.ti.com/lit/an/slvafm6/slvafm6.pdf)
- Rozděl +5 V a GND hned za USB‑C. Napájení serva veď krátkou dvojicí vodičů přibližně 0,34 mm² na J1. Pro jeho proud použij vodičové propojky i na pájivém poli. Na J1 dej paralelně mezi +5 V a GND elektrolyt **470–1000 µF / min. 10 V** a keramiku **100 nF**. Zkontroluj polaritu elektrolytu. Na větvi logiky dej k HX711 **100 nF + 10 µF**.
- Logickou větev přiveď na **pin 5V** klasického Nano V3.0. Servo i logika mají společnou GND, každý napájecí návrat vede samostatně k USB‑C. [Napájení klasického Nano](https://store.arduino.cc/arduino-nano)
- **Provoz** používá zasunutou JP1. **Programování** začni odpojením externího USB‑C a J1, poté vyjmi JP1 a připoj mini‑USB Nano k počítači. Nano přes svůj pin 5V napájí pouze větev logiky. Po odpojení mini‑USB vrať JP1 na místo a připoj J1 a USB‑C. Na desce označ JP1 i obě větve +5 V.
- Udávané 3 A jsou dostupná kapacita zdroje. Proud skutečného serva a pokles napětí ověř při pohybu sestaveného kotouče. Na stole zároveň sleduj návrat váhy k nule bez pohybu kabelů a případné restarty Nano.

## Konektory na pájivém poli

[Podrobné pořadí vodičů v zástrčkách](konektory-pajiveho-pole.md) přiřazuje ke každému pinu lišty plošku a cílový pin na modulu.

[Plánek osazení, přívod USB‑C a tabulka propojek](osazeni-pajiveho-pole.md) používají souřadnice desky 70 × 30 mm.

Použij polarizované konektory s aretací. U J1 zvol typ a kontakty dimenzované na proud serva. Označ konektory a pin 1 na desce i na kabelu. Čísla níže jsou navržené pořadí pinů tohoto projektu.

| Konektor | Pin 1 a další piny v pořadí | Protikus |
| --- | --- | --- |
| J1 · SERVO · 3 piny | GND, +5V_SERVO, D6 | Polohové servo |
| J2 · HALL · 5 pinů | GND, +5V_LOGIC, D5 ZAVŘENO, D7 OTEVŘENO, volný | Společný svazek obou Hallových snímačů |
| J3 · VÁHA · 4 piny | E+, E−, A+, A− | Tenzometr podle značení na HX711 |
| J4 · LCD · 9 pinů | GND, +5V_LOGIC, VO, RS/D8, E/D9, DB4/D10, DB5/D11, DB6/D12, DB7/A2 | LCD podle číslování na jeho desce |

Každý Hallův výstup má vlastní pull‑up 4,7 kΩ na +5V_LOGIC. U obou 3144 ověř pořadí vývodů konkrétního kusu. HX711 má DOUT na A0 a SCK na A1. Tenzometr připoj na E+, E−, A+ a A− přímo u HX711 přes odpojitelný J3; B+ a B− zůstanou volné. Vodiče A+/A− veď jako dvojici. Svazek serva veď opačnou stranou než analogový vstup HX711. Svazky přichyť k pevné části kazety a na přechodu z váženého rámu ponech volnou smyčku, která nepřenáší tah na váhu. [Datový list Allegro 3144](https://dratek.cz/docs/produkty/0/908/a3144eu.pdf)

Na LCD spoj R/W přímo s GND. Pro pevný kontrast propoj také pin 3 (VO) s GND. Dobrou čitelnost jsme ověřili na stolním zapojení. [Propojka na pájivém poli](osazeni-pajiveho-pole.md#pevný-kontrast-lcd) Tři tlačítka spínají D2, D3 a D4 na GND. Pro fyzické pořadí vývodů použij známé [zapojení ověřeného TM162G](zapojeni.md#ověřený-test-panelu-s-tm162g). Podsvícení a DB0–DB3 zůstávají volné.

## Pěti­stěnný box

```text
KAZETA             PEVNÝ PLÁŠŤ      VYJÍMATELNÝ BOX                 VEN
                                    ┌────────────────────────────────┐
servo / Hall ─┐    servisní otvor   │ J1–J3  pájivé pole na můstcích │ LCD
tenzometr ────┴─── přes rámeček ─────┤        Nano + HX711            │ tlačítka
                                    └──── USB‑C ve spodní stěně ──────┘
                                            zástrčka odspodu
```

- **Umístění** na rovné boční stěně spodního pláště (`x = 160 mm` v CAD, rovná plocha široká 90 mm). Záda boxu jsou otevřená směrem k plášti. Box dosedá po obvodu na těsnění z tenké uzavřené pěny. Uvnitř otvor zakryje pevný rámeček s dělenou průchodkou na kabely. Konektory zůstanou v boxu dostupné po povolení čtyř šroubů.
- **Výchozí obálka pro zkoušku** je asi **132 × 64 × 45 mm** (šířka × výška × přesah ven). Zadní příruba **82 × 80 mm**, otvor v plášti orientačně **62 × 44 mm**. Čtyři M3 jsou přístupné zvenku na horních a dolních uších za čelem boxu. Přírubu stáhni přes vnitřní protirámeček, který otvor vyztuží. Poloha rámečku a šroubů se ověří proti vnitřním tyčím a pohyblivým dílům, než se upraví plášť.
- **Uvnitř** dej LCD na vlastní sloupky s roztečí 115 × 37 mm za výřez 106,5 × 36,0 mm. Při hloubce 5 mm mezi čelem LCD a dosedací plochou modulu leží sloupky 4 mm za vnějším lícem boxu a LCD vyčnívá 1 mm. Aktuální zkušební čelo má tři průchody Ø11,8 mm podle nastavení 11,5 + 0,3 mm. Pájivé pole je uprostřed za LCD na dvou odnímatelných můstcích se čtyřmi dosedacími výstupky. Rozvádí napájení a signály a nese kolíkové lišty, pull‑upy Hallových snímačů, kondenzátory a propojku JP1. Obrys je **70 × 30 mm** a rozteč čtyř montážních otvorů **66 × 26 mm**. HX711 **21 × 34 mm** s roztečí **15 mm** a středy otvorů **5 mm od krátké hrany** je vlevo dole vedle USB‑C na vlastních sloupcích. Nano je vpravo v samostatné přišroubované kolébce. Mini‑USB směřuje dolů. K zásuvce a konektorům musí jít sáhnout po odejmutí zadního adaptéru, který se dopracuje po zaměření součástek. USB‑C zásuvka je ve spodní stěně. Držák má rozteč 16,5 mm a při lícování zásuvky s povrchem jsou středy montážních otvorů 3,5 mm od vnějšího líce. Uvnitř je odlehčení pro hranu desky, která končí 1,5 mm nad vnějším lícem. Rozměr výřezu se ověří se skutečnou zásuvkou a zástrčkou. Desky LCD, pájivého pole, HX711 a USB‑C mají montážní otvory Ø3 mm. Pro montáž do tištěných sloupků počítá návrh s M2,5.
- **Pro finální CAD** ověř obrys zadní části LCD, délku závitu a hloubku těla tlačítek včetně konektorů, obrys USB‑C modulu včetně montážních otvorů a rozměru zástrčky. Pokud jsou konektory na LCD přímo proti Nano, počítej i s výškou nasazených konektorů.

Nejdřív zapoj na stole napájení bez zátěže, ověř 5 V a správnou polaritu. Potom přidej Nano s LCD a tlačítky, HX711 a Hallovy snímače. Servo připoj jako poslední. Piny jsou shodné se stávajícím testem panelu a firmwarem váhy. Jejich společná obsluha v jednom programu zůstává další krok.
