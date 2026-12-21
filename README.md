# Sąjungos paslaugų ataskaitos

Vilkaviškio rajono kaimo bendruomenių sąjungos (VRKBS) teikiamų socialinių paslaugų mėnesinių, ketvirčio ir metinių ataskaitų savivaldybei šablonai, instrukcijos ir patikros įrankiai.

Paslaugos: **laikinas atokvėpis**, **pagalba į namus**, **asmeninė pagalba**. Kaina – 12,00 Eur/val.

> ⚠️ **Saugykla vieša.** Čia nekeliami gavėjų vardai, gimimo datos, sutarčių kopijos, pasirašytos pažymos ar sąskaitų numeriai. Jie laikomi SharePoint „Paslaugų dokumentai“ / Supabase su ribota prieiga. `.gitignore` blokuoja aplanką `privatu/` ir PDF failus už `formos/` ribų.

## Struktūra

| Aplankas | Turinys |
|---|---|
| `docs/laikino-atokvepio-instrukcija.md` | Mėnesio pažymos, ketvirčio ir metinės suvestinės pildymo tvarka |
| `docs/biudzeto-ketvirtines-ataskaitos.md` | Ketvirtinės biudžeto ataskaitos (3 ir 4 priedai) pagal finansavimo sutartį, kaip nedubliuoti |
| `docs/duomenu-analize-2026.md` | 2026 m. duomenų analizė, radiniai ir pasiūlymai |
| `sablonai/Laikino_atokvepio_kontroles_sablonas.xlsx` | Excel kontrolės šablonas (registras tuščias) |
| `formos/` | Tuščios savivaldybės asmeninės pagalbos formos (3 ir 4 priedai) |
| `duomenys/pazymos_2026_anonimizuota.csv` | 2026 m. pažymų skaičiai be asmens duomenų (gavėjų kodai) |
| `scripts/tikrinti_pazymas.py` | Aritmetikos patikra ir ketvirčių suvestinė |

## Kas mėnesį

1. Užpildyti pažymą pagal `docs/laikino-atokvepio-instrukcija.md`.
2. Įrašyti skaičius į CSV (privačią kopiją su vardais laikyti `privatu/`).
3. Paleisti patikrą:
   ```bash
   python scripts/tikrinti_pazymas.py duomenys/pazymos_2026_anonimizuota.csv
   ```
4. 0 įspėjimų → pasirašyti ZebraSign ir siųsti savivaldybei.

## CSV laukai

`menuo, paslauga, kodas, versija (galutine/planuota/neapmoketa/pirmine), valandos, kaina_eur_val, asmens_dydis_eur_val, is_viso, valstybe, savivaldybe, asmens_suma, pastaba`
