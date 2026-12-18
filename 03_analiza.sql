use diagnoza
go

--Wspólny format danych
create or alter view v_dane_panel as
select 2005 as rok, g.numer_gd, i.eduk4_2005 as kod_wyksztalcenia, i.KLASA_MIEJSCOWOSCI as kod_klasy, g.ck13_4 as lekarz, g.ck13_1 as leki
from [2005_indw] i
join [2005_gosp] g on g.numer_gd = i.NUMER_GD

union all

select 2009, g.numer_gd, i.eduk4_2009, i.KLASA_MIEJSCOWOSCI, g.ek5_4, g.ek5_1
from [2009_indw] i
join [2009_gosp] g on g.numer_gd = i.NUMER_GD

union all

select 2015, g.numer_gd, i.eduk4_2015, i.KLASA_MIEJSCOWOSCI, g.HK5_4, g.HK5_1
from [2015_indw] i
join [2015_gosp] g on g.numer_gd = i.NUMER_GD
go

-- Wyniki wg wykształcenia
create or alter view v_rezygnacje_wg_wyksztalcenia as
with dane as (
    select * from v_dane_panel
    where kod_wyksztalcenia between 1 and 4)
select rok,kod_wyksztalcenia,
case kod_wyksztalcenia
    when 1 then 'Podstawowe i niższe'
    when 2 then 'Zasadnicze zawodowe / gimnazjalne'
    when 3 then 'Średnie'
    when 4 then 'Wyższe i policealne'
end as wyksztalcenie,
count(distinct case when lekarz between 1 and 3 then numer_gd end) as gosp_lekarz,
round(100.0 * count(distinct case when lekarz = 1 then numer_gd end) / nullif(count(distinct case when lekarz between 1 and 3 then numer_gd end), 0), 2) as proc_lekarz,
count(distinct case when leki between 1 and 3 then numer_gd end) as gosp_leki,
round(100.0 * count(distinct case when leki = 1 then numer_gd end) / nullif(count(distinct case when leki between 1 and 3 then numer_gd end), 0), 2) as proc_leki
from dane group by rok, kod_wyksztalcenia
go

-- Wyniki wg klasy miejscowości
create or alter view v_rezygnacje_wg_miejscowosci as
with dane as (
    select * from v_dane_panel
    where kod_klasy between 1 and 6)

select rok, kod_klasy,
case kod_klasy
    when 1 then 'Miasto 500 tys.+'
    when 2 then 'Miasto 200-500 tys.'
    when 3 then 'Miasto 100-200 tys.'
    when 4 then 'Miasto 20-100 tys.'
    when 5 then 'Miasto poniżej 20 tys.'
    when 6 then 'Wieś'
end as klasa_miejscowosci,
count(distinct case when lekarz between 1 and 3 then numer_gd end) as gosp_lekarz,
round(100.0 * count(distinct case when lekarz = 1 then numer_gd end) / nullif(count(distinct case when lekarz between 1 and 3 then numer_gd end), 0), 2) as proc_lekarz,
count(distinct case when leki between 1 and 3 then numer_gd end) as gosp_leki,
round(100.0 * count(distinct case when leki = 1 then numer_gd end) / nullif(count(distinct case when leki between 1 and 3 then numer_gd end), 0), 2) as proc_leki
from dane group by rok, kod_klasy
go

--Podgląd wyników
select * from v_rezygnacje_wg_wyksztalcenia order by kod_wyksztalcenia, rok;
select * from v_rezygnacje_wg_miejscowosci  order by kod_klasy, rok;

--2005 vs 2015
select a.wyksztalcenie, a.proc_leki as leki_2005, b.proc_leki as leki_2015, b.proc_leki - a.proc_leki as zmiana_pp
from v_rezygnacje_wg_wyksztalcenia a join v_rezygnacje_wg_wyksztalcenia b on b.kod_wyksztalcenia = a.kod_wyksztalcenia and b.rok = 2015
where a.rok = 2005 order by a.kod_wyksztalcenia;
