-- Supabase projektas „1111“, schema ataskaitos. Tik struktūra – duomenys laikomi Supabase, ne GitHub.
alter table ataskaitos.men_ataskaitos drop constraint men_ataskaitos_busena_check;
alter table ataskaitos.men_ataskaitos add constraint men_ataskaitos_busena_check
  check (busena = any (array['juodrastis','pasirasyta','pateikta','planuota','neapmoketa']));
-- Suvestinių rodiniai (v_menesis, v_ketvirtis, v_metai, v_sutikrinimas) papildyti sąlyga:
--   where a.busena <> 'neapmoketa'
-- Naujas rodinys ataskaitos.v_neapmoketa – neapmokėtos ataskaitos metinei suvestinei.
