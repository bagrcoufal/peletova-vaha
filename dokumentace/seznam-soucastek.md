# Seznam součástek pro stolní prototyp

## Elektronika

| Počet | Součástka | Poznámka |
|---:|---|---|
| 1 | Arduino Nano V3.0, ATmega328P | Mini-USB. Pro starší Gravitech Nano se při nahrávání použil Old Bootloader. |
| 1 | Nosníkový tenzometr 1 kg | Čtyřvodičový můstek. Před tiskem základny ověř závity a polohu otvorů. |
| 1 | Modul HX711 | Kanál A pro tenzometr. |
| 1 | Polohové servo MG90S 180° | Originální páčka pro přímou spojku. |
| 2 | Digitální Hallův spínač A3144 nebo 44E | Jeden pro zavřeno, druhý pro otevřeno. Před zapojením ověř pořadí pinů konkrétního kusu. |
| 2 | Odpor 4,7 kΩ | Pull-up z výstupu každého samostatného Hallova spínače na 5 V. U modulu ověř, zda už odpor obsahuje. |
| 1 | Magnet Ø10 × 2 mm | Na kotouči. Před upevněním ověř polaritu u obou Hallových spínačů. |
| 1 | LCD Tianma TM162G, 16 × 2 | Pro stolní test byl ověřený paralelní LCD. |
| 1 | Potenciometr 10 kΩ | Kontrast LCD. |
| 3 | Tlačítko NO bez aretace | START/STOP, TARE a SEZÓNA. Pro zkoušku stačí tři mikrospínače. |
| 1 | Stabilizovaný zdroj 5 V / 2 A | Napájí servo. Napájení Nano přes mini-USB. |
| 1 sada | Nepájivé pole, datový mini-USB kabel a propojky | Pro stolní test. |

## Mechanika

| Počet | Součástka | Poznámka |
|---:|---|---|
| 2 | Ložisko 688-2RS, 8 × 16 × 5 mm | Bez příruby. |
| 1 | Hladká ocelová hřídel Ø8 mm | Výchozí délka 44–45 mm. Přizpůsob podle sestavy. |
| 4 | Závitová tyč M4, přibližně 110 mm | Vnitřní vážený rám. Použij odpovídající matice a podložky. |
| 4 | Závitová tyč M5, přibližně 205 mm | Vnější plášť. Použij matice a podložky M5. |
| 2 | Šroub M2 × 12, matice a podložka M2 | Uchycení serva MG90S k 5mm příčce. Na ramínko serva použij jeho původní středový šroubek. |
| 3 | Šroub M3 × 25, matice a podložka M3 | Společný spoj pro výstupní nátrubek, základnu a příchytky vnitřního svodu. |
| 4 | Šroub M4 × 40, samojistná matice a podložky M4 | Dvě dělené objímky polohovatelného víka. |
| 1 | Distanční podložka pro Ø8 mm | U horního ložiska dosedá pouze na vnitřní kroužek. Model vychází z tloušťky 0,60 mm. |
| 2 | Zapuštěný šroub M3 × 4 | Jištění dolního ložiska. Ověř tvar a průměr hlavy podle montážního návodu. |
| 2 | Šroub M3 × 12 | Upevnění držáků Hallových snímačů zespodu přes příčku. |
| 2 | Úzký stahovací pásek do 2,5 mm | Uchycení snímačů v horní drážce držáků. |
| 2 | Stavěcí šroub M3 × 8 bez hlavy | Náboj kotouče a spojka dog při montáži s ploškou na hřídeli. Při bočním závitu přímo v hřídeli se délka šroubu volí podle hloubky závitu. |
| 2 + 2 | Předběžně M5 × 22 a M4 × 12 pro tenzometr | Platí, pokud jsou na pevném konci závity M5 a na měřeném M4. Při distancích 1,5 a 1,8 mm je záběr přibližně 5,5 a 4,2 mm bez podložky pod hlavou. Hloubku závitů ověř na kusu. |
| 1 sada | STL pro přímý pohon | PLA pro zkoušku mimo hořák. Stojánek `hall_holder` vytiskni dvakrát. |

Pro první test se bez pláště používají `base-10mm`, `saddle-10mm`, `bowl_deck`, `center_carrier`, `rotor`, `servo_bridge`, `dog`, dva stojánky Hallových snímačů a podle potřeby `chute`. Pro pozdější kompletaci pláště jsou v sadě připravené otvory pro čtyři vnější tyče M5 o délce přibližně 205 mm. [Montáž přímého pohonu](../3D%20tisk/Montáž%20pohonu.txt)
