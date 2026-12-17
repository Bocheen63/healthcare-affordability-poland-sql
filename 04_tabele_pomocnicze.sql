USE diagnoza
/*
numery zmiennych:
ck13_1 - leki , ck13_4 - wizyta
 
ek5_1 - leki , ek5_4 - wizyta
 
HK5_1 - leki, HK5_4 - wizyta
*/

go
create view [Lekarze_05] as

select i.eduk4_2005, count(*) as liczba_osob from [2005_indw] i join [2005_gosp] g on g.numer_gd = i.NUMER_GD
where g.ck13_4 = 1 and i.eduk4_2005 > 0 group by i.eduk4_2005 
go

create view [Leki_05] as

select i.eduk4_2005, count(*) as liczba_osob from [2005_indw] i join [2005_gosp] g on g.numer_gd = i.NUMER_GD
where g.ck13_1 = 1 and i.eduk4_2005 > 0 group by i.eduk4_2005 
go

create view [Lekarze_09] as

select i.eduk4_2009, count(*) as liczba_osob from [2009_indw] i join [2009_gosp] g on g.numer_gd = i.NUMER_GD
where g.ek5_4 = 1 and i.eduk4_2009 > 0 group by i.eduk4_2009 
go

create view [Leki_09] as

select i.eduk4_2009, count(*) as liczba_osob from [2009_indw] i join [2009_gosp] g on g.numer_gd = i.NUMER_GD
where g.ek5_1 = 1 and i.eduk4_2009 > 0 group by i.eduk4_2009 
go

create view [Lekarze_15] as

select i.eduk4_2015, count(*) as liczba_osob from [2015_indw] i join [2015_gosp] g on g.numer_gd = i.NUMER_GD
where g.HK5_4 = 1 and i.eduk4_2015 > 0 group by i.eduk4_2015  
go

create view [Leki_15] as

select i.eduk4_2015, count(*) as liczba_osob from [2015_indw] i join [2015_gosp] g on g.numer_gd = i.NUMER_GD
where g.HK5_1 = 1 and i.eduk4_2015 > 0 group by i.eduk4_2015  
go

select * from Lekarze_05
select * from Lekarze_09
select * from Lekarze_15

select * from Leki_05
select * from Leki_09
select * from Leki_15
