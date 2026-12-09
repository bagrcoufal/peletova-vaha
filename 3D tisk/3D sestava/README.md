# Peletová váha ve 3D

- [Upravitelná sestava OpenSCAD](peletova-vaha-sestava.scad). Po otevření stiskni F5 a v panelu **Customizer** nastav otevření kotouče, natočení nátrubku nebo viditelnost pláště, víka, boxu a kabelů. Pro změnu tvaru tištěných dílů uprav příslušný soubor v [adresáři Zdroje](../Zdroje).
- [Barevný model GLB](peletova-vaha-sestava.glb) obsahuje 34 pojmenovaných skupin. V Blenderu vyber **Soubor → Import → glTF 2.0**. Chceš-li vidět vnitřek, schovej objekty Horní plášť, Spodní plášť a případně Rozpracovaný box. GLB je síťový model v metrech. Zdroj OpenSCAD používá milimetry a parametrickou geometrii.

Sestava používá naměřenou délku tenzometru 75 mm, rozteč otvorů 10/54 mm, změřené tělo MG90S a polohovatelné víko. Obsahuje i čtyři tyče M4, čtyři tyče M5, montážní spoje, hřídel, dvě ložiska 688-2RS, dva Hallovy snímače, magnet, svazky a součásti bočního boxu. Orientační délky tyčí jsou 110 a 205 mm. Závit je zobrazen jmenovitým průměrem.

Výška nenaměřené části pouzdra serva, průřez tenzometru, tvar vodičů, rozměry elektronických modulů a boční box jsou orientační. Boční otvor lze zapnout parametrem `servisni_vyrez` v náhledu. Konečné výřezy a úchyty boxu vyžadují rozměry skutečných součástek. Vůli sestavené mechaniky ověř na stole. Pro tisk použij samostatné STL díly z nadřazené složky.

GLB po změně sestavy obnovíš příkazem `python3 export-modelu.py` v této složce. Skript potřebuje OpenSCAD dostupný jako příkaz `openscad`.
