# Váha pelet

Stolní prototyp měří hmotnost jednotlivých dávek dřevěných pelet. Pelety padají do misky s otočným dnem. Po ustálení hmotnosti servo otevře výsyp a dva Hallovy snímače ověřují krajní polohy.

První zkoušky probíhají mimo hořák. Mechanické díly se tisknou z PLA a pelety se sypou ručně do misky. Verze pro montáž k hořáku zatím není ověřená.

## Dokumentace

- [Seznam součástek](dokumentace/seznam-soucastek.md)
- [Schéma zapojení](dokumentace/zapojeni.md) pro Nano, HX711, servo, Hallovy snímače, LCD a tlačítka

## Mechanika

- [Přímý pohon](mechanika/primy-pohon) obsahuje zdroj OpenSCAD, 16 STL a montážní podklady. Používá hladkou hřídel Ø8 mm, dvě ložiska 688-2RS a polohové servo MG90S 180°.
- [Horní víko s polohovatelným nátrubkem Ø64 mm](mechanika/polohovatelne-viko) je přímo kompatibilní s horním pláštěm kazety. Rozsah náklonu je 0–20°.
- [Otočná redukce Ø64 mm](mechanika/otocna-redukce) je samostatný návrh pro nastavení sklonu vstupu v rozsahu 0–20°.
- [Rozpracované STL pro snímač s roztečí 10 mm](mechanika/rozpracovane/uchyceni-10mm) obsahují alternativní základnu a držák. Montáž na konkrétní snímač čeká na ověření.
- Před tiskem základny a držáku ověř rozteč závitů na váhovém snímači. Aktuální model má rozteč 15 mm. U vybraného 1kg snímače prodejce uvádí 10 mm.

## Firmware

- [Vážení a výsyp pro Arduino Nano V3.0](firmware/nano) používá HX711 a řídí servo s kontrolou otevření a zavření. Podporuje sériové ovládání a volitelný OLED SSD1306. Program ukládá celkovou spotřebu do EEPROM.
- [Stolní test panelu](firmware/test-panelu/TestPeletoveVahy) používá TM162G a tři tlačítka. Vyžaduje knihovnu LiquidCrystal. Test tlačítek i zobrazení proběhl na skutečném Nano. Test panelu je samostatný program.
- Společný firmware pro TM162G, tlačítka, součet aktuálního topného cyklu a sezónní reset je další část vývoje.
