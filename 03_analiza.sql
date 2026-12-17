use diagnoza
go
create or alter view [proc_rezyg_lekarz_05] as
select
  case i.eduk4_2005
    when 1 then 'Podstawowe i niższe'
    when 2 then 'Zasadnicze zawodowe / gimnazjalne'
    when 3 then 'Średnie'
    when 4 then 'Wyższe i policealne'
  end as wyksztalcenie, 
  i.eduk4_2005 as kod_wyksztalcenia, count(distinct g.numer_gd) as liczba_gospodarstw, count(distinct case when g.ck13_4 = 1 then g.numer_gd end) as nie_poszli_do_lekarza,
round(100.0 * count(distinct case when g.ck13_4 = 1 then g.numer_gd end) / count(distinct g.numer_gd), 2) as procent_rezygnacji
from [2005_indw] i
join [2005_gosp] g on g.numer_gd = i.NUMER_GD
where i.eduk4_2005 > 0 and g.ck13_4 > 0
group by i.eduk4_2005
go

create or alter view [proc_rezyg_lekarz_09] as
select
  case i.eduk4_2009
    when 1 then 'Podstawowe i niższe'
    when 2 then 'Zasadnicze zawodowe / gimnazjalne'
    when 3 then 'Średnie'
    when 4 then 'Wyższe i policealne'
  end as wyksztalcenie, 
  i.eduk4_2009 as kod_wyksztalcenia, count(distinct g.numer_gd) as liczba_gospodarstw, count(distinct case when g.ek5_4 = 1 then g.numer_gd end) as nie_poszli_do_lekarza,
round(100.0 * count(distinct case when g.ek5_4 = 1 then g.numer_gd end) / count(distinct g.numer_gd), 2) as procent_rezygnacji
from [2009_indw] i
join [2009_gosp] g on g.numer_gd = i.NUMER_GD
where i.eduk4_2009 > 0 and g.ek5_4 > 0
group by i.eduk4_2009
go

create or alter view [proc_rezyg_lekarz_15] as
select
  case i.eduk4_2015
    when 1 then 'Podstawowe i niższe'
    when 2 then 'Zasadnicze zawodowe / gimnazjalne'
    when 3 then 'Średnie'
    when 4 then 'Wyższe i policealne'
  end as wyksztalcenie, 
  i.eduk4_2015 as kod_wyksztalcenia, count(distinct g.numer_gd) as liczba_gospodarstw, count(distinct case when g.HK5_4 = 1 then g.numer_gd end) as nie_poszli_do_lekarza,
round(100.0 * count(distinct case when g.HK5_4 = 1 then g.numer_gd end) / count(distinct g.numer_gd), 2) as procent_rezygnacji
from [2015_indw] i
join [2015_gosp] g on g.numer_gd = i.NUMER_GD
where i.eduk4_2015 > 0 and g.HK5_4 > 0
group by i.eduk4_2015
go

create or alter view [proc_rezyg_leki_05] as
select
  case i.eduk4_2005
    when 1 then 'Podstawowe i niższe'
    when 2 then 'Zasadnicze zawodowe / gimnazjalne'
    when 3 then 'Średnie'
    when 4 then 'Wyższe i policealne'
  end as wyksztalcenie, 
  i.eduk4_2005 as kod_wyksztalcenia, count(distinct g.numer_gd) as liczba_gospodarstw, count(distinct case when g.ck13_1 = 1 then g.numer_gd end) as nie_kupili_lekow,
round(100.0 * count(distinct case when g.ck13_1 = 1 then g.numer_gd end) / count(distinct g.numer_gd), 2) as procent_rezygnacji
from [2005_indw] i
join [2005_gosp] g on g.numer_gd = i.NUMER_GD
where i.eduk4_2005 > 0 and g.ck13_1 > 0
group by i.eduk4_2005
go

create or alter view [proc_rezyg_leki_09] as
select
  case i.eduk4_2009
    when 1 then 'Podstawowe i niższe'
    when 2 then 'Zasadnicze zawodowe / gimnazjalne'
    when 3 then 'Średnie'
    when 4 then 'Wyższe i policealne'
  end as wyksztalcenie, 
  i.eduk4_2009 as kod_wyksztalcenia, count(distinct g.numer_gd) as liczba_gospodarstw, count(distinct case when g.ek5_1 = 1 then g.numer_gd end) as nie_kupili_lekow,
round(100.0 * count(distinct case when g.ek5_1 = 1 then g.numer_gd end) / count(distinct g.numer_gd), 2) as procent_rezygnacji
from [2009_indw] i
join [2009_gosp] g on g.numer_gd = i.NUMER_GD
where i.eduk4_2009 > 0 and g.ek5_1 > 0
group by i.eduk4_2009
go

create or alter view [proc_rezyg_leki_15] as
select
  case i.eduk4_2015
    when 1 then 'Podstawowe i niższe'
    when 2 then 'Zasadnicze zawodowe / gimnazjalne'
    when 3 then 'Średnie'
    when 4 then 'Wyższe i policealne'
  end as wyksztalcenie, 
  i.eduk4_2015 as kod_wyksztalcenia, count(distinct g.numer_gd) as liczba_gospodarstw, count(distinct case when g.HK5_1 = 1 then g.numer_gd end) as nie_kupili_lekow,
round(100.0 * count(distinct case when g.HK5_1 = 1 then g.numer_gd end) / count(distinct g.numer_gd), 2) as procent_rezygnacji
from [2015_indw] i
join [2015_gosp] g on g.numer_gd = i.NUMER_GD
where i.eduk4_2015 > 0 and g.HK5_1 > 0
group by i.eduk4_2015
go

select * from proc_rezyg_lekarz_05 order by kod_wyksztalcenia
select * from proc_rezyg_lekarz_09 order by kod_wyksztalcenia
select * from proc_rezyg_lekarz_15 order by kod_wyksztalcenia

select * from proc_rezyg_leki_05 order by kod_wyksztalcenia
select * from proc_rezyg_leki_09 order by kod_wyksztalcenia
select * from proc_rezyg_leki_15 order by kod_wyksztalcenia

go
--rezygnacje z wizyty u lekarza wg klasy miejscowości 2005
create or alter view [proc_rezyg_wizyta_wg_miejsc_05] as
select 
case  i.KLASA_MIEJSCOWOSCI
	when 1 then 'Miasta o liczbie mieszkańców 500 tys. i więcej'
	when 2 then 'Miasta o liczbie mieszkańców 200-500tys.' 
	when 3 then 'Miasta o liczbie mieszkańców 100-200tys.' 
	when 4 then 'Miasta o liczbie mieszkańców 20-100tys.' 
	when 5 then 'Miasta o liczbie mieszkańców poniżej 20tys.'
	when 6 then 'Wieś' 
end as klasa_miejscowosci,
count(distinct(g.numer_gd)) as liczba_badanych,
count(distinct case when g.ck13_4 = 1 then g.numer_gd end) as liczba_rezygnujacych,
round(100.0 * count(distinct case when g.ck13_4 = 1 then g.numer_gd end) / count(distinct g.numer_gd), 2) as procent,
i.KLASA_MIEJSCOWOSCI as kod_klasy
from [2005_indw] i join [2005_gosp] g on i.NUMER_GD = g.numer_gd
where g.ck13_4 > 0 and i.KLASA_MIEJSCOWOSCI between 1 and 6
group by i.KLASA_MIEJSCOWOSCI 


--rezygnacje z wizyty u lekarza wg klasy miejscowości 2009
go
create or alter view [proc_rezyg_wizyta_wg_miejsc_09] as
select 
case  i.KLASA_MIEJSCOWOSCI
	when 1 then 'Miasta o liczbie mieszkańców 500 tys. i więcej'
	when 2 then 'Miasta o liczbie mieszkańców 200-500tys.' 
	when 3 then 'Miasta o liczbie mieszkańców 100-200tys.' 
	when 4 then 'Miasta o liczbie mieszkańców 20-100tys.' 
	when 5 then 'Miasta o liczbie mieszkańców poniżej 20tys.'
	when 6 then 'Wieś' 
end as klasa_miejscowosci,
count(distinct(g.numer_gd)) as liczba_badanych,
count(distinct case when g.ek5_4 = 1 then g.numer_gd end) as liczba_rezygnujacych,
round(100.0 * count(distinct case when g.ek5_4 = 1 then g.numer_gd end) / count(distinct g.numer_gd), 2) as procent,
i.KLASA_MIEJSCOWOSCI as kod_klasy
from [2009_indw] i join [2009_gosp] g on i.NUMER_GD = g.numer_gd
where g.ek5_4 > 0 and i.KLASA_MIEJSCOWOSCI between 1 and 6
group by i.KLASA_MIEJSCOWOSCI 
go

--rezygnacje z wizyty u lekarza wg klasy miejscowości 2015
create or alter view [proc_rezyg_wizyta_wg_miejsc_15] as
select 
case  i.KLASA_MIEJSCOWOSCI
	when 1 then 'Miasta o liczbie mieszkańców 500 tys. i więcej'
	when 2 then 'Miasta o liczbie mieszkańców 200-500tys.' 
	when 3 then 'Miasta o liczbie mieszkańców 100-200tys.' 
	when 4 then 'Miasta o liczbie mieszkańców 20-100tys.' 
	when 5 then 'Miasta o liczbie mieszkańców poniżej 20tys.'
	when 6 then 'Wieś' 
end as klasa_miejscowosci,
count(distinct(g.numer_gd)) as liczba_badanych,
count(distinct case when g.HK5_4 = 1 then g.numer_gd end) as liczba_rezygnujacych,
round(100.0 * count(distinct case when g.HK5_4 = 1 then g.numer_gd end) / count(distinct g.numer_gd), 2) as procent,
i.KLASA_MIEJSCOWOSCI as kod_klasy
from [2015_indw] i join [2015_gosp] g on i.NUMER_GD = g.numer_gd
where g.HK5_4 > 0 and i.KLASA_MIEJSCOWOSCI between 1 and 6
group by i.KLASA_MIEJSCOWOSCI 
go


select * from proc_rezyg_wizyta_wg_miejsc_05 order by kod_klasy
select * from proc_rezyg_wizyta_wg_miejsc_09 order by kod_klasy
select * from proc_rezyg_wizyta_wg_miejsc_15 order by kod_klasy

--rezygnacje z zakupu leków wg klasy miejscowości 2005
go
create or alter view [proc_rezyg_zakup_wg_miejsc_05] as
select 
case  i.KLASA_MIEJSCOWOSCI
	when 1 then 'Miasta o liczbie mieszkańców 500 tys. i więcej'
	when 2 then 'Miasta o liczbie mieszkańców 200-500tys.' 
	when 3 then 'Miasta o liczbie mieszkańców 100-200tys.' 
	when 4 then 'Miasta o liczbie mieszkańców 20-100tys.' 
	when 5 then 'Miasta o liczbie mieszkańców poniżej 20tys.'
	when 6 then 'Wieś' 
end as klasa_miejscowosci,
count(distinct(g.numer_gd)) as liczba_badanych,
count(distinct case when g.ck13_1 = 1 then g.numer_gd end) as liczba_rezygnujacych,
round(100.0 * count(distinct case when g.ck13_1 = 1 then g.numer_gd end) / count(distinct g.numer_gd), 2) as procent,
i.KLASA_MIEJSCOWOSCI as kod_klasy
from [2005_indw] i join [2005_gosp] g on i.NUMER_GD = g.numer_gd
where g.ck13_1 > 0 and i.KLASA_MIEJSCOWOSCI between 1 and 6
group by i.KLASA_MIEJSCOWOSCI


--rezygnacje z zakupu leków wg klasy miejscowości 2009
go
create or alter view [proc_rezyg_zakup_wg_miejsc_09] as
select 
case  i.KLASA_MIEJSCOWOSCI
	when 1 then 'Miasta o liczbie mieszkańców 500 tys. i więcej'
	when 2 then 'Miasta o liczbie mieszkańców 200-500tys.' 
	when 3 then 'Miasta o liczbie mieszkańców 100-200tys.' 
	when 4 then 'Miasta o liczbie mieszkańców 20-100tys.' 
	when 5 then 'Miasta o liczbie mieszkańców poniżej 20tys.'
	when 6 then 'Wieś' 
end as klasa_miejscowosci,
count(distinct(g.numer_gd)) as liczba_badanych,
count(distinct case when g.ek5_1 = 1 then g.numer_gd end) as liczba_rezygnujacych,
round(100.0 * count(distinct case when g.ek5_1 = 1 then g.numer_gd end) / count(distinct g.numer_gd), 2) as procent,
i.KLASA_MIEJSCOWOSCI as kod_klasy
from [2009_indw] i join [2009_gosp] g on i.NUMER_GD = g.numer_gd
where g.ek5_1 > 0 and i.KLASA_MIEJSCOWOSCI between 1 and 6
group by i.KLASA_MIEJSCOWOSCI
go

--rezygnacje z zakupu leków wg klasy miejscowości 2015
create or alter view [proc_rezyg_zakup_wg_miejsc_15] as
select 
case  i.KLASA_MIEJSCOWOSCI
	when 1 then 'Miasta o liczbie mieszkańców 500 tys. i więcej'
	when 2 then 'Miasta o liczbie mieszkańców 200-500tys.' 
	when 3 then 'Miasta o liczbie mieszkańców 100-200tys.' 
	when 4 then 'Miasta o liczbie mieszkańców 20-100tys.' 
	when 5 then 'Miasta o liczbie mieszkańców poniżej 20tys.'
	when 6 then 'Wieś' 
end as klasa_miejscowosci,
count(distinct(g.numer_gd)) as liczba_badanych,
count(distinct case when g.HK5_1 = 1 then g.numer_gd end) as liczba_rezygnujacych,
round(100.0 * count(distinct case when g.HK5_1 = 1 then g.numer_gd end) / count(distinct g.numer_gd), 2) as procent,
i.KLASA_MIEJSCOWOSCI as kod_klasy
from [2015_indw] i join [2015_gosp] g on i.NUMER_GD = g.numer_gd
where g.HK5_1 > 0 and i.KLASA_MIEJSCOWOSCI between 1 and 6
group by i.KLASA_MIEJSCOWOSCI 
go


select * from proc_rezyg_zakup_wg_miejsc_05 order by kod_klasy
select * from proc_rezyg_zakup_wg_miejsc_09 order by kod_klasy
select * from proc_rezyg_zakup_wg_miejsc_15 order by kod_klasy