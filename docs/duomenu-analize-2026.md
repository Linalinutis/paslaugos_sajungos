# Projekto duomenų analizė (2026-12-17)

Analizuoti 6 projekto „PASLAUGOS SAJUNGOS“ failai: 3 rugsėjo pažymos (skenai), 2 tuščios savivaldybės formos ir laikino atokvėpio kontrolės šablonas. Gavėjai pakeisti kodais (LA – laikinas atokvėpis, PN – pagalba į namus, AP – asmeninė pagalba).

## 1. Failų inventorius

| Originalus failas | Turinys | Asmens duomenys | Saugykloje |
|---|---|---|---|
| 202610010905.pdf | Pagalbos į namus kompensavimo pažyma, 2026-09 | Taip (vardai, gimimo datos, sąskaita) | Ne – tik anonimizuoti skaičiai CSV |
| 202610010905-1.pdf | Laikino atokvėpio kompensavimo pažyma, 2026-09 | Taip | Ne – tik anonimizuoti skaičiai CSV |
| 202610010906.pdf | Asmeninės pagalbos išlaidų ataskaita (3 priedas), 2026-09 | Taip | Ne – tik anonimizuoti skaičiai CSV |
| 202610291403.pdf | Tuščia 3 priedo forma (mėnesio ataskaita) | Ne | `formos/` |
| 202610291404.pdf | Tuščia 4 priedo forma (metinė ataskaita) | Ne | `formos/` |
| Laikino_atokvepio_kontroles_sablonas.xlsx | Kontrolės šablonas su gavėjų registru | Taip (registre) | `sablonai/` – išvalytas registras |

## 2. Rugsėjo (2026-09) pažymų suvestinė

| Paslauga | Gavėjai | Valandos | Iš viso, Eur | Valstybė, Eur | Savivaldybė, Eur | Asmens, Eur |
|---|---|---|---|---|---|---|
| Asmeninė pagalba | 11 | 996 | 11 952,00 | 11 223,33 | 0,00 | 728,67 |
| Laikinas atokvėpis | 3 | 171 | 2 052,00 | 0,00 | 2 009,19 | 42,81 |
| Pagalba į namus | 2 | 80 | 960,00 | 0,00 | 674,80 | 285,20 |
| **Iš viso** | **16** | **1 247** | **14 964,00** | **11 223,33** | **2 683,99** | **1 056,68** |

Aritmetika patikrinta skriptu `scripts/tikrinti_pazymas.py`: visose 22 eilutėse 0 klaidų (Iš viso = val. × 12,00; dalys sumuojasi į „Iš viso“).

## 3. Radiniai, kuriuos reikia patikrinti

| # | Radinys | Rizika | Veiksmas |
|---|---|---|---|
| 1 | **Rugsėjo atokvėpio pažyma yra projekte**, nors šablone pažymėta „nerasta, nepatikrinta“ | Metinėje suvestinėje gali trūkti 171 val. / 2 052,00 Eur | Įtraukti į III ketv. ir metinę suvestinę (jau įtraukta CSV) |
| 2 | LA-2: rugsėjį 51 val., o sprendimas galiojo iki 2026-09-25 | Jei dalis valandų po 09-25 – savivaldybė gali neapmokėti (kaip spalį) | Patikrinti darbo apskaitą: valandos iki 09-25 |
| 3 | AP-04: rugsėjį gavo 120 val. asmeninės pagalbos, o vėlesnė informacija – asmeninės pagalbos negauna | Neatitikimas tarp registrų | Patikslinti, nuo kada pasikeitė paslaugų rinkinys |
| 4 | Tie patys asmenys tą patį mėnesį gauna asmeninę pagalbą ir yra prižiūrimi pagal atokvėpį (AP-03 ↔ LA-2; AP-09 ↔ LA-3) | Savivaldybė gali klausti dėl paslaugų dubliavimo | Įsitikinti, kad valandos nesutampa laike, ir tai leidžia sprendimai |
| 5 | 3 priedo apačioje parašyta „2026 m. **rugpjūčio** mėn. … asistentų skaičius 10“, nors ataskaita už rugsėjį | Formali klaida | Šablone pakeisti mėnesio pavadinimą kas mėnesį |
| 6 | Visose rugsėjo pažymose rengėja – buvusi finansininkė | Ji nebedirba | Atnaujinti rengėjo kontaktus šablonuose |
| 7 | III ketv. atokvėpis finansuotas iš savivaldybės, IV ketv. – iš valstybės | Šaltinio taisyklė neaiški, kai gavėjas jau naudojosi paslauga | Gauti savivaldybės patvirtinimą (atviras klausimas instrukcijoje) |

## 4. Trūkstami duomenys metinei suvestinei

- Sausio–birželio pažymos (visos trys paslaugos).
- Rugpjūčio pažymos; liepos ir spalio–gruodžio pagalbos į namus ir asmeninės pagalbos pažymos.
- J2-672 sprendimo galiojimo datos ir nustatytos valandos.

## 5. Pasiūlymai procesui

1. **Viena duomenų eilutė – viena pažymos eilutė.** Kas mėnesį pildyti CSV / Supabase lentelę tuo pačiu formatu kaip `duomenys/pazymos_2026_anonimizuota.csv`; ketvirčio ir metų suvestinės tada skaičiuojamos automatiškai.
2. **Patikra prieš ZebraSign** – paleisti `tikrinti_pazymas.py` (arba Excel šabloną); 0 įspėjimų = galima pasirašyti.
3. **Asmens duomenys – ne GitHub.** Saugykla vieša, todėl vardai, gimimo datos ir pasirašytos pažymos laikomi SharePoint „Paslaugų dokumentai“ arba Supabase su prieigos kontrole; GitHub – tik šablonai, instrukcijos, skriptai ir anonimizuoti skaičiai.
