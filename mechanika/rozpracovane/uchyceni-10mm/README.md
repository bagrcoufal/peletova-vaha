# Rozpracované uchycení tenzometru s roztečí 10 mm

Sada obsahuje jen upravenou základnu a držák měřicího konce tenzometru. Jde o zkušební díly pro stolní prototyp. Na skutečném snímači ještě neproběhlo ověření otvorů ani montáže.

| Rozměr | Hodnota v tomto návrhu |
|---|---:|
| Rozteč uvnitř každé dvojice | 10 mm |
| Rozteč mezi středy obou dvojic | 55 mm, dosavadní předpoklad |
| Průchozí otvory v základně | Ø5,5 mm |
| Průchozí otvory v držáku | Ø4,5 mm |

Před tiskem změř rozteč uvnitř obou dvojic i vzdálenost mezi jejich středy a ověř závity na obou koncích snímače. Drátek uvádí u vybraného 1kg snímače rozteč 10 mm. Další montážní rozměry je potřeba ověřit na skutečném kusu. [Váhový snímač Drátek](https://dratek.cz/arduino-platforma/2205-vahovy-senzor-1kg.html)

Zdroj je [hlavní model OpenSCAD](../../primy-pohon/peletova-vaha-primy-pohon.scad). Pro tyto STL byl při exportu nastaven `cell_pair_pitch=10`. Ve výchozí sadě zůstává rozteč 15 mm. Rozteč mezi středy dvojic a průměry průchozích otvorů lze nastavit parametry `cell_mount_spacing`, `cell_free_clearance` a `cell_fixed_clearance`.
