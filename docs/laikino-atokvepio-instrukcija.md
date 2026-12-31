# Laikino atokvėpio ataskaitų instrukcija

Atnaujinta 2026-12-31 pagal laikino atokvėpio paslaugos teikimo ir lėšų kompensavimo sutartį (savivaldybės forma), sprendimą dėl socialinių paslaugų skyrimo ir pažymą apie mokėjimo dydį. Asmens duomenys šioje viešoje versijoje praleisti. Originalai – SharePoint „Paslaugų dokumentai“.

## Santrauka

Savivaldybei teikiamos **trys ataskaitos**:

| Laikotarpis | Ataskaita | Terminas | Sutarties p. |
|---|---|---|---|
| Mėnuo | Lėšų kompensavimo pažyma (1 priedas), pasirašyta ZebraSign | Per pirmas **5 darbo dienas** kito mėnesio | 3.2 |
| Ketvirtis ir metai | Biudžeto išlaidų sąmatos vykdymo ataskaita, **forma Nr. 2** (sutrumpinta, 2 priedas) | Per **10 kalendorinių dienų** po ketvirčio / metų | 3.4 |
| Ketvirtis ir metai | Buhalterinės apskaitos dokumentų, pagrindžiančių lėšų panaudojimą, **suvestinė** (3 priedas) | Per **10 kalendorinių dienų** | 3.4 |

Savivaldybė lėšas kompensuoja per 20 darbo dienų nuo pažymos gavimo (3.3 p.).

Ketvirčio ataskaitos pildomos taip pat, kaip aprašyta [biudzeto-ketvirtines-ataskaitos.md](biudzeto-ketvirtines-ataskaitos.md). Laikino atokvėpio sutartyje forma Nr. 2 yra **2 priedas**, o dokumentų suvestinė – **3 priedas** (kitose sutartyse – 3 ir 4 priedai).

## Kitos teikėjo prievolės

| Prievolė | Terminas | Sutarties p. |
|---|---|---|
| Raštu pranešti apie paslaugos teikimo pradžią | Per 5 darbo dienas | 5.1 |
| Parengti individualų paslaugų teikimo planą (IPTP) | Per mėnesį nuo pasirašymo | 5.3 |
| Teikti informaciją apie lėšų panaudojimą | Pagal 3.4 p. | 5.4 |
| Gavėjui atsisakius ar asmeniui mirus – pranešti | Nedelsiant | 5.5 |
| Pasikeitus kainai – pranešti raštu | Per 5 darbo dienas | 2.3 |
| Užtikrinti konfidencialumą | Visada | 5.8 |

## Dydžiai ir ribos

| Dydis | Taisyklė | Šaltinis |
|---|---|---|
| Paslaugos kaina | 12,00 Eur/val. | Sąjungos 2026-01-14 raštas S-01-14 |
| Asmens mokėjimo dydis | Individualus, Eur/val.; imti tik iš savivaldybės mokėjimo pažymos | Pažyma apie mokėjimo dydį |
| Asmens mokėjimo riba per mėnesį | Nurodyta mokėjimo pažymoje (40 % arba 60 % ind. pagalbos kompensacijos) | Sprendimas B-TS-570, 22 p. |
| Valandų riba | **Sprendime nustatyta** (pvz., 166 val. per metus); sutarties 5.2 p. bendra riba – 720 val. | Sprendimas dėl paslaugų skyrimo |
| Sprendimo galiojimas | Valandos po galiojimo pabaigos neapmokamos | Sprendimas |

**Metinės valandų ribos kontrolė:** kas mėnesį sekti sukauptas valandas nuo sprendimo datos ir nuo metų pradžios. Kai likutis mažesnis nei mėnesio grafikas, suderinti su savivaldybe prieš teikiant paslaugą.

## Formulės

- Iš viso = valandos × 12,00
- Asmens mokama suma = valandos × asmens mokėjimo dydis (iki centų, ne daugiau kaip mėnesio riba)
- Valstybės **arba** savivaldybės dalis = Iš viso − asmens suma; kitas šaltinis = 0,00

## Mėnesio pažyma

1. Atnaujinti gavėjų registrą (šablono lapas „Gavejai“).
2. Surinkti faktines valandas; neįrašyti valandų po sprendimo pabaigos ir virš metinės ribos.
3. Užpildyti kontrolės lapą – būsena „Tvarkinga“, 0 įspėjimų (arba `python scripts/tikrinti_pazymas.py`).
4. Perrašyti skaičius į pažymą (data – mėnesio paskutinė diena).
5. Pasirašyti ZebraSign ir išsiųsti per 5 darbo dienas.
6. PDF ir kontrolės lapą laikyti SharePoint, **ne GitHub**.

## Ketvirčio ir metų ataskaitos

### Forma Nr. 2 (2 priedas)

| Laukas | Reikšmė |
|---|---|
| Programa | Socialinės pagalbos paslaugų prieinamumo ir paslaugų kokybės gerinimo programa |
| Savivaldybės kodas | 39 |
| Programos kodas | 5 |
| Valstybės funkcija | 10.1.2.2 |
| Laikotarpis | I ketvirtis, pusmetis, 9 mėnesiai, metinė |

Stulpeliai: asignavimų planas (metams ir ataskaitiniam laikotarpiui), gauti asignavimai, panaudoti asignavimai. Eilutės pagal ekonominę klasifikaciją: 2.1.1.1.1.1 darbo užmokestis; 2.1.2.1.1.1 socialinio draudimo įmokos; 2.2.1.1.1.30 kitos prekės ir paslaugos.

### 3 priedas – dokumentų suvestinė

Kiekvienai eilutei: išlaidų straipsnis, ūkio subjektas, apskaitos dokumentas (pavadinimas, data, Nr.), ūkinės operacijos turinys, apmokėjimo dokumentas (Nr., data, suma).

### Žingsniai

1. Sudėti ketvirčio galutines mėnesio pažymas.
2. Iš banko išrašo – kiek savivaldybė pervedė per ketvirtį.
3. Iš buhalterio – darbo užmokestis ir įmokos už laikino atokvėpio valandas, žiniaraščiai, mokėjimo nurodymai.
4. Užpildyti formą Nr. 2 ir 3 priedą; panaudota ≤ gauta.
5. Pasirašyti ir pateikti per 10 kalendorinių dienų.

## Patikra prieš pasirašant

- [ ] Asmens mokėjimo dydis iš mokėjimo pažymos, ne iš ankstesnės pažymos
- [ ] Dydis eurais (0,20), ne centais
- [ ] Finansavimo šaltinis pagal savivaldybės nurodymą; kitas = 0,00
- [ ] Sprendimas galioja visą mėnesį; metinė valandų riba neviršyta
- [ ] Iš viso = valandos × 12,00; valstybė + savivaldybė + asmuo = iš viso
- [ ] Asmens suma neviršija mėnesio ribos
- [ ] Ketvirčio gale – forma Nr. 2 ir 3 priedas per 10 kalendorinių dienų

## 2026 m. klaidos

| Klaida | Kaip išvengti |
|---|---|
| Asmens mokėjimo dydis perkeltas iš ankstesnės pažymos (0,15 vietoj 0,20) | Imti iš mokėjimo pažymos |
| Savivaldybės lėšos vietoj valstybės | Šaltinį imti iš registro |
| Valandos po sprendimo pabaigos | Tikrinti galiojimą prieš įrašant |
| Ketvirčio ataskaitos (3.4 p.) nebuvo įtrauktos į rutiną | Kalendoriuje: 10 d. po kiekvieno ketvirčio |

## Atviri klausimai savivaldybei

- [ ] Metinė valandų riba – kalendoriniai metai ar nuo sprendimo datos?
- [ ] Finansavimo šaltinis gavėjui, kuris tais metais paslauga jau naudojosi.
- [ ] Ar laikinas atokvėpis įeina į statistinę ataskaitą SOC-07.
