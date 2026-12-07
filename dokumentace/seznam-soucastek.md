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
| 1 | Distanční podložka pro Ø8 mm | U horního ložiska dosedá pouze na vnitřní kroužek. Model vychází z tloušťky 0,60 mm. |
| 2 | Zapuštěný šroub M3 × 4 | Jištění dolního ložiska. Ověř tvar a průměr hlavy podle montážního návodu. |
| 2 | Šroub M3 × 12 | Upevnění držáků Hallových snímačů zespodu přes příčku. |
| 2 | Úzký stahovací pásek do 2,5 mm | Uchycení snímačů v horní drážce držáků. |
| 2 | Stavěcí šroub M3 | Pro náboj kotouče a spojku serva. |
| dle snímače | Upevňovací šrouby a distanční podložky pro tenzometr | Závity a délky ověř na zakoupeném kusu. Oba konce nosníku musí být mechanicky nezávislé. |
| 1 sada | STL pro přímý pohon | PLA pro zkoušku mimo hořák. Stojánek `hall_holder` vytiskni dvakrát. |

Pro první test se bez pláště používají `base`, `saddle`, `bowl_deck`, `center_carrier`, `rotor`, `servo_bridge`, `dog`, dva stojánky Hallových snímačů a podle potřeby `chute`. Pro pozdější kompletaci pláště jsou v sadě připravené otvory pro čtyři vnější tyče M5 o délce přibližně 205 mm. [Montáž přímého pohonu](../mechanika/primy-pohon/Montaz-zjednoduseneho-pohonu.txt)
