# Váha pelet

Stolní prototyp měří hmotnost jednotlivých dávek dřevěných pelet. Pelety padají do misky s otočným dnem. Po ustálení hmotnosti servo otevře výsyp a dva Hallovy snímače ověřují krajní polohy.

První zkoušky probíhají mimo hořák. Mechanické díly se tisknou z PLA a pelety se sypou ručně do misky. Verze pro montáž k hořáku zatím není ověřená.

## Dokumentace

- [Seznam součástek](dokumentace/seznam-soucastek.md)
- [Osazení pájivého pole a přívod USB‑C](dokumentace/osazeni-pajiveho-pole.md)
- [Schéma zapojení](dokumentace/zapojeni.md) pro Nano, HX711, servo, Hallovy snímače, LCD a tlačítka

## 3D tisk

- [Kompletní 3D sestava](3D%20tisk/3D%20sestava) obsahuje upravitelný model OpenSCAD a barevný GLB pro prohlížení dílů.
- [Aktuální tiskové díly](3D%20tisk) zahrnují mechaniku, plášť, měrky a polohovatelné víko.
- [Mechanika](3D%20tisk/Mechanika) obsahuje STL pro přímý pohon, včetně základny a držáku pro tenzometr s roztečí 64 mm mezi krajními otvory. Pohon používá hladkou hřídel Ø8 mm, dvě ložiska 688-2RS a polohové servo MG90S.
- [Elektrobox](3D%20tisk/Elektrobox) obsahuje zkušební čelo pro zaměřené LCD a tlačítka.
- [Polohovatelné víko Ø64 mm](3D%20tisk/Polohovatelné%20víko) má rozsah náklonu 0–20°.
- [Zdroje OpenSCAD](3D%20tisk/Zdroje) a [starší varianty](3D%20tisk/Starší%20varianty) jsou v samostatných podsložkách.

## Firmware

- [Vážení a výsyp pro Arduino Nano V3.0](firmware/nano) používá HX711 a řídí servo s kontrolou otevření a zavření. Podporuje sériové ovládání a volitelný OLED SSD1306. Program ukládá celkovou spotřebu do EEPROM.
- [Stolní test panelu](firmware/test-panelu/TestPeletoveVahy) používá TM162G a tři tlačítka. Vyžaduje knihovnu LiquidCrystal. Test tlačítek i zobrazení proběhl na skutečném Nano. Test panelu je samostatný program.
- Společný firmware pro TM162G, tlačítka, součet aktuálního topného cyklu a sezónní reset je další část vývoje.
