-- Supabase projektas „1111“, schema ataskaitos.
-- Savivaldybės finansavimo sutarčių (pvz., J2-528) ketvirtinės biudžeto ataskaitos:
--   3 priedas – sąmatos vykdymas, 4 priedas – apmokėjimo dokumentų suvestinė.
-- Tik struktūra. Sąskaitų numeriai ir sumos įrašomi tiesiai į Supabase, ne į GitHub.

create schema if not exists ataskaitos;

create table if not exists ataskaitos.biudzeto_sutartys (
  id            bigint generated always as identity primary key,
  sutarties_nr  text not null unique,
  sutarties_data date not null,
  programa      text,
  priemone      text,
  metu_planas   numeric(12,2) not null check (metu_planas >= 0),
  metai         int not null
);

-- 3 priedas: viena eilutė = vienas ketvirtis (sumos „per ketvirtį“).
-- „Nuo metų pradžios“ skaičiuojama rodinyje, todėl niekas neįvedama du kartus.
create table if not exists ataskaitos.biudzeto_ketv_ataskaitos (
  id              bigint generated always as identity primary key,
  sutarties_id    bigint not null references ataskaitos.biudzeto_sutartys(id),
  ketvirtis       int not null check (ketvirtis between 1 and 4),
  ataskaitos_nr   int,
  ataskaitos_data date,
  planas_laikotarpiui numeric(12,2) not null,   -- kaupiamasis, su patikslinimais
  gauta_per_ketv  numeric(12,2) not null default 0,
  grazinta_iki_1231 numeric(12,2) not null default 0,
  grazinta_po_0101  numeric(12,2) not null default 0,
  busena          text not null default 'juodrastis'
                  check (busena in ('juodrastis','pasirasyta','pateikta')),
  pastaba         text,
  unique (sutarties_id, ketvirtis)
);

-- 4 priedas: viena eilutė = vienas apmokėjimas iš skirtų lėšų.
create table if not exists ataskaitos.biudzeto_islaidu_dokumentai (
  id              bigint generated always as identity primary key,
  ataskaitos_id   bigint not null references ataskaitos.biudzeto_ketv_ataskaitos(id),
  klasifikacija   text not null default '2.8.1.1.1.2',
  tiekejas        text not null,
  tiekejo_kodas   text not null,
  dok_pavadinimas text not null default 'PVM sąskaita faktūra',
  dok_data        date not null,
  dok_nr          text not null,
  dok_suma        numeric(12,2) not null,       -- visa sąskaitos suma
  turinys         text not null,
  mok_nr          text,
  mok_data        date,
  apmoketa_is_lesu numeric(12,2) not null check (apmoketa_is_lesu > 0),
  pastaba         text,
  -- tas pats apmokėjimas negali būti įtrauktas du kartus
  unique (tiekejo_kodas, dok_nr, mok_data)
);

-- Ketvirčio rodinys su kaupiamosiomis sumomis (3 priedo stulpeliai).
create or replace view ataskaitos.v_biudzeto_3_priedas as
select s.sutarties_nr, k.ketvirtis, s.metu_planas, k.planas_laikotarpiui,
       k.gauta_per_ketv,
       sum(k.gauta_per_ketv) over w as gauta_nuo_pradzios,
       coalesce(d.kasines, 0) as kasines_per_ketv,
       sum(coalesce(d.kasines, 0)) over w as kasines_nuo_pradzios,
       k.grazinta_iki_1231, k.grazinta_po_0101, k.busena
from ataskaitos.biudzeto_ketv_ataskaitos k
join ataskaitos.biudzeto_sutartys s on s.id = k.sutarties_id
left join (select ataskaitos_id, sum(apmoketa_is_lesu) kasines
           from ataskaitos.biudzeto_islaidu_dokumentai group by ataskaitos_id) d
       on d.ataskaitos_id = k.id
window w as (partition by s.id order by k.ketvirtis);

-- Patikra: dubliavimas ir viršijimai.
create or replace view ataskaitos.v_biudzeto_patikra as
select 'sąskaita apmokėta daugiau nei jos suma' as problema,
       tiekejo_kodas || ' ' || dok_nr as objektas,
       sum(apmoketa_is_lesu) - max(dok_suma) as skirtumas
from ataskaitos.biudzeto_islaidu_dokumentai
group by tiekejo_kodas, dok_nr
having sum(apmoketa_is_lesu) > max(dok_suma)
union all
select 'metų išlaidos viršija planą', s.sutarties_nr,
       sum(d.apmoketa_is_lesu) - s.metu_planas
from ataskaitos.biudzeto_islaidu_dokumentai d
join ataskaitos.biudzeto_ketv_ataskaitos k on k.id = d.ataskaitos_id
join ataskaitos.biudzeto_sutartys s on s.id = k.sutarties_id
group by s.id, s.sutarties_nr, s.metu_planas
having sum(d.apmoketa_is_lesu) > s.metu_planas;

alter table ataskaitos.biudzeto_sutartys enable row level security;
alter table ataskaitos.biudzeto_ketv_ataskaitos enable row level security;
alter table ataskaitos.biudzeto_islaidu_dokumentai enable row level security;
