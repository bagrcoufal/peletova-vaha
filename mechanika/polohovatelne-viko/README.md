# Horní víko s polohovatelným nátrubkem Ø64 mm

Víko se montuje na stávající horní plášť vážicí kazety. V jeho desce je natištěná vodorovná příruba. Na ní se otáčí spodní klín, který určuje směr náklonu. Mezi oběma klíny se nastavuje velikost náklonu od 0 do 20°. Nasazovací konec má vnitřní Ø64,8 mm pro nátrubek s vnějším Ø64 mm.

Při nulovém náklonu je horní okraj 90 mm nad spodní plochou víka, přibližně o 17 mm níž než se samostatnou redukcí na původním víku. Rozteče čtyř montážních otvorů a dosedací plocha kazety odpovídají původnímu víku. Při naklopení počítej i s pohybem koncovky do strany.

![Víko s nátrubkem při náklonu 20°](viko-20.png)

## Co vytisknout

| Počet | Soubor | Díl |
| ---: | --- | --- |
| 1 | [lid.stl](stl/lid.stl) | Víko s vodorovnou přírubou |
| 1 | [integrated_lower_wedge.stl](stl/integrated_lower_wedge.stl) | Spodní klín mezi víkem a horním klínem |
| 1 | [upper_wedge.stl](../otocna-redukce/stl/upper_wedge.stl) | Horní klín s nátrubkem |
| 2 | [pilot_ring.stl](../otocna-redukce/stl/pilot_ring.stl) | Středicí prstenec, jeden pro každý spoj |
| 4 | [clamp_half.stl](../otocna-redukce/stl/clamp_half.stl) | Půlka objímky, dvě pro každý spoj |

Horní klín, prstence a půlky objímek jsou stejné jako u samostatné redukce. Pokud už jsou vytištěné, lze je použít. Připrav si také čtyři šrouby M4 × 35–40 mm s podložkami a samojistnými maticemi a jednu hadicovou sponu na vnější Ø74 mm horního klínu.

## Tisk a sestavení

1. Pro studený prototyp použij PLA. Tiskni víko plochou na podložce. U spodního klínu zkontroluj v náhledu sliceru podpory v dolním zahloubení pro prstenec. U objímek zkontroluj vodorovné otvory pro M4. Po tisku očisti dosedací plochy a okraje prstenců od otřepů.
2. Polož kazetu na samostatnou pevnou podpěru a přišroubuj víko. Vlož první prstenec do víka, posaď na něj spodní klín a volně nasaď první dvojici půlek objímky.
3. Vlož druhý prstenec mezi klíny a volně nasaď druhou objímku. Pro snazší přístup natoč její šrouby přibližně o 90° vůči šroubům spodní objímky.
4. Natoč spodní klín na víku do potřebného směru. Otočením horního klínu nastav náklon. Seřiď celek s vodorovnou kazetou a bez tahu hadice. Dotahuj půlky objímek rovnoměrně a ponech viditelné spáry mezi nimi. Nasuň hadici či příslušný protikus a zajisti horní koncovku sponou.

[Zdroj OpenSCAD](polohovatelne-viko-64.scad) používá díly ze složek `primy-pohon` a `otocna-redukce`. Parametry `azimuth` a `twist` mění polohu v náhledu. Přímý průchod do kazety má Ø58 mm. V CAD prošla zkušební koule Ø54 mm ve 13 polohách mezi krajními náklony. Fyzické lícování a průchod skutečné dávky zatím čekají na studenou stolní zkoušku.
