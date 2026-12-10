# Rozpracované uchycení tenzometru s roztečí 10 mm

Sada obsahuje jen upravenou základnu a držák měřicího konce tenzometru. Jde o zkušební díly pro stolní prototyp. Na skutečném snímači ještě neproběhlo ověření otvorů ani montáže.

| Rozměr | Hodnota v tomto návrhu |
|---|---:|
| Celková délka těla tenzometru | 75 mm podle měření |
| Rozteč uvnitř každé dvojice | 10 mm |
| Rozteč mezi středy obou dvojic | 54 mm |
| Vzdálenost mezi středy vnitřních otvorů | 44 mm podle měření |
| Vzdálenost mezi středy krajních otvorů | 64 mm podle měření |
| Průchozí otvory v základně | Ø5,5 mm |
| Průchozí otvory v držáku | Ø4,5 mm |

Před tiskem ověř rozteč 10 mm uvnitř obou dvojic i závity na obou koncích snímače. Drátek uvádí u vybraného 1kg snímače rozteč 10 mm. Další montážní rozměry je potřeba ověřit na skutečném kusu. [Váhový snímač Drátek](https://dratek.cz/arduino-platforma/2205-vahovy-senzor-1kg.html)

[Zapojení vodičů tenzometru na J3 u HX711](../../dokumentace/konektory-pajiveho-pole.md#j3-tenzometr--přímo-na-hx711).

Zdroj je [hlavní model OpenSCAD](../Zdroje/primy-pohon/peletova-vaha-primy-pohon.scad). Pro tyto STL byly při exportu nastaveny `cell_pair_pitch=10` a `cell_mount_spacing=54`. Ve výchozí sadě zůstává rozteč 15 mm. Rozteč mezi středy dvojic a průměry průchozích otvorů lze nastavit parametry `cell_mount_spacing`, `cell_free_clearance` a `cell_fixed_clearance`.
