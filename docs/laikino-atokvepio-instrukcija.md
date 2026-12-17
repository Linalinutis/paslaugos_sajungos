# Laikino atokvėpio kompensavimo pažymų pildymo instrukcija

Parengta 2026-12-15, atnaujinta 2026-12-17. Gavėjų vardai ir gimimo datos šioje viešoje versijoje praleisti.

## Santrauka

| Laikotarpis | Kas pateikiama | Kam | Kada |
|---|---|---|---|
| Mėnuo | Laikino atokvėpio paslaugos lėšų kompensavimo pažyma (PDF, ZebraSign) | Savivaldybės Socialinės paramos skyriui | Mėnesio pradžioje už praėjusį mėnesį (2026 m. – 3–6 d.) |
| Ketvirtis | 3 mėnesių pažymų suma | Vidinei kontrolei; savivaldybei – jei prašo | Po ketvirčio paskutinės pažymos |
| Metai | 12 mėnesių pažymų suma | Vidinei kontrolei, metinei veiklos ataskaitai | Terminas nerastas – patikslinti su savivaldybe |

## Pagrindinės taisyklės

| Dydis | Taisyklė | Šaltinis |
|---|---|---|
| Paslaugos kaina | 12,00 Eur/val. | Sąjungos 2026-01-14 raštas Nr. S-01-14 |
| Asmens mokėjimo dydis | Individualus kiekvienam gavėjui, Eur/val.; **neperkelti iš ankstesnės pažymos** | Savivaldybės mokėjimo pažyma (sprendimas B-TS-570, 5 p.) |
| Finansavimo šaltinis | Valstybė, jei gavėjas tais metais paslauga dar nesinaudojo; kitaip – pagal savivaldybės nurodymą | Savivaldybės pastaba 2026-12-04 |
| Sprendimo galiojimas | Valandos po sprendimo pabaigos neapmokamos | Savivaldybės pastaba 2026-11-09 |
| Asmens mokėjimo riba | ≤ 40 % (I–II lygis) arba ≤ 60 % (III–IV lygis) individualios pagalbos kompensacijos | B-TS-570, 22 p. |

**Formulės**
- Iš viso = valandos × 12,00
- Asmens mokama suma = valandos × asmens mokėjimo dydis (iki centų)
- Valstybės **arba** savivaldybės dalis = Iš viso − asmens suma; kitas šaltinis = 0,00

Savivaldybės laiške parašyta „0,20 ct./val.“, bet dydis yra **eurais** (0,20 Eur/val.).

## Mėnesio pažyma – žingsniai

1. Atnaujinti gavėjų registrą (šablono lapas „Gavejai“) pagal naujus savivaldybės sprendimus / mokėjimo pažymas.
2. Surinkti faktines valandas; valandų po sprendimo pabaigos neįrašyti.
3. Lape „Menesio_kontrole“ įrašyti mėnesio 1 d., sutarties Nr. ir valandas.
4. Perrašyti apskaičiuotus skaičius į pažymą.
5. Pažymos skaičius įrašyti į geltonus stulpelius – būsena „Tvarkinga“, 0 įspėjimų.
6. Pasirašyti ZebraSign ir siųsti savivaldybei.
7. Kontrolės lapo kopiją ir PDF laikyti „Ataskaitos/<metai>/Laikinas atokvėpis“ (SharePoint, **ne GitHub**).

Jei pažyma rengiama prieš mėnesio pabaigą, valandos planuojamos – pasikeitus pateikti patikslintą pažymą.

## Ketvirčio ir metinė suvestinė

| Ketvirtis | Mėnesiai |
|---|---|
| I | sausis–kovas |
| II | balandis–birželis |
| III | liepa–rugsėjis |
| IV | spalis–gruodis |

- Imti tik galutines (savivaldybės priimtas) versijas.
- Mėnesį be paslaugos žymėti 0, ne palikti tuščią.
- Neapmokėtas valandas rodyti atskirai.
- Tikrinti: valstybė + savivaldybė + asmens = Iš viso; Iš viso = val. × 12,00.
- Metinę sulyginti su apskaita (pervestos ir gavėjų sumokėtos sumos).

Automatinė patikra: `python scripts/tikrinti_pazymas.py <failas.csv>`.

## Patikra prieš pasirašant

- [ ] Asmens mokėjimo dydis iš registro, ne iš ankstesnės pažymos
- [ ] Dydis eurais (0,20), ne centais (20)
- [ ] Finansavimo šaltinis pagal savivaldybės nurodymą; kitas = 0,00
- [ ] Sprendimas galioja visą mėnesį
- [ ] Iš viso = valandos × 12,00
- [ ] Valstybė + savivaldybė + asmens = Iš viso (eilutėse ir „Viso“)
- [ ] Excel būsena „Tvarkinga“ visose eilutėse
- [ ] Pažymos data – mėnesio paskutinė diena; rengėjo kontaktai teisingi

## 2026 m. klaidos

| Mėnuo | Klaida | Priežastis | Kaip išvengti |
|---|---|---|---|
| 2026-12 | Asmens mokėjimas 0,15 vietoj 0,20 Eur/val. | Dydis perkeltas iš ankstesnės pažymos | Imti tik iš registro |
| 2026-11 | Tas pats (skirtumas 2,00 Eur) | Tas pats | Tas pats |
| 2026-11 | Savivaldybės lėšos vietoj valstybės | Gavėjas tais metais nesinaudojo – taikoma valstybė | Šaltinį imti iš registro |
| 2026-10 | Valandos po sprendimo pabaigos (sprendimas iki 2026-09-25) | Netikrintas galiojimas | Tikrinti galiojimą prieš įrašant |

## Atviri klausimai savivaldybei

- [ ] Ar reikia atskirų ketvirčio / metinių atokvėpio ataskaitų, kokia forma ir terminu?
- [ ] J2-672 sprendimo galiojimo datos ir nustatytos valandos per mėnesį.
- [ ] Nuo kada J2-672 taikomas 0,20 Eur/val.
- [ ] Finansavimo šaltinis gavėjui, kuris tais metais paslauga jau naudojosi.
- [ ] Ar laikinas atokvėpis įeina į SOC-07.

## Šaltiniai

- Vilkaviškio r. sav. tarybos 2024-09-27 sprendimas Nr. B-TS-570 (5, 22 p.)
- Sąjungos 2026-01-14 raštas Nr. S-01-14
- Savivaldybės Socialinės paramos skyriaus pastabos 2026-11-09, 2026-11-11, 2026-12-04, 2026-12-15
