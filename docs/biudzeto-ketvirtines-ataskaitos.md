# Ketvirtinės biudžeto ataskaitos pagal savivaldybės finansavimo sutartį

Taikoma sutartims su Vilkaviškio r. savivaldybės administracija (pvz., J2-528, priemonė „Bendruomeninės veiklos stiprinimas“). Kas ketvirtį teikiami du priedai:

| Priedas | Turinys |
|---|---|
| 3 priedas | Biudžeto išlaidų sąmatos vykdymo ketvirtinė ataskaita (planas, gauta, kasinės išlaidos, grąžinta) |
| 4 priedas | Buhalterinės apskaitos dokumentų, pagrindžiančių lėšų panaudojimą, ketvirčio suvestinė |

## Kaip nedubliuoti

1. **4 priede – tik to ketvirčio apmokėjimai.** Data imama iš banko išrašo (mokėjimo data), ne iš sąskaitos datos.
2. Jei sąskaita ankstesniame ketvirtyje apmokėta dalimis, naujame ketvirtyje rašoma tik ta dalis, kuri tikrai sumokėta šį ketvirtį iš skirtų lėšų.
3. „Nuo metų pradžios“ stulpelius skaičiuoja Supabase rodinys `ataskaitos.v_biudzeto_3_priedas` – rankomis nesumuojama.
4. Supabase lentelėje `biudzeto_islaidu_dokumentai` tas pats apmokėjimas (tiekėjas + dokumento Nr. + mokėjimo data) negali būti įrašytas du kartus.
5. Prieš teikiant: `select * from ataskaitos.v_biudzeto_patikra;` turi grąžinti 0 eilučių (nėra viršijimų nei permokų).

## Kai sąskaitos viršija metų planą

Iš skirtų lėšų rodoma tiek, kiek leidžia planas; skirtumas ir banko mokesčiai – nuosavos lėšos, nurodoma pastaboje.

## Kur kas laikoma

| Kas | Kur |
|---|---|
| Lentelių struktūra (migracija) | GitHub `supabase/migrations/` |
| Sumos, sąskaitų numeriai | Supabase projektas „1111“, schema `ataskaitos` |
| Pasirašyti priedai, sąskaitų kopijos, išrašai | SharePoint „Paslaugų dokumentai“ |
