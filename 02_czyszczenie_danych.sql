USE diagnoza 

-- wykyrwamy bledne dane
SELECT NUMER_GD
FROM [dbo].[2005_indw]
WHERE NUMER_GD NOT IN (
    SELECT numer_gd FROM [dbo].[2005_gosp]
);

SELECT NUMER_GD
FROM [dbo].[2009_indw]
WHERE NUMER_GD NOT IN (
    SELECT numer_gd FROM [dbo].[2009_gosp]
);

SELECT NUMER_GD
FROM [dbo].[2015_indw]
WHERE NUMER_GD NOT IN (
    SELECT numer_gd FROM [dbo].[2015_gosp]
);
-- we wszystkich 3 tabelach indwywidualnych jest 174 numery gospodarstw ktorych nie ma w badaniu gospodarstw

-- usuwamy bledne dane
DELETE FROM [dbo].[2005_indw]
WHERE NUMER_GD NOT IN (
    SELECT numer_gd FROM [dbo].[2005_gosp]
);

DELETE FROM [dbo].[2009_indw]
WHERE NUMER_GD NOT IN (
    SELECT numer_gd FROM [dbo].[2009_gosp]
);

DELETE FROM [dbo].[2015_indw]
WHERE NUMER_GD NOT IN (
    SELECT numer_gd FROM [dbo].[2015_gosp]
);

-- ile jest duplikatow
SELECT NUMER_GD, NUMER_OSOBY, COUNT(*) AS ile
FROM [dbo].[2005_indw]
GROUP BY NUMER_GD, NUMER_OSOBY
HAVING COUNT(*) > 1;

SELECT NUMER_GD, NUMER_OSOBY, COUNT(*) AS ile
FROM [dbo].[2009_indw]
GROUP BY NUMER_GD, NUMER_OSOBY
HAVING COUNT(*) > 1;

SELECT NUMER_GD, NUMER_OSOBY, COUNT(*) AS ile
FROM [dbo].[2015_indw]
GROUP BY NUMER_GD, NUMER_OSOBY
HAVING COUNT(*) > 1;

--klucze glowne w indwyidaualnych 

--w 2005_indw
alter table [dbo].[2005_indw] add constraint PK_2005_indw_NRGD_NROS PRIMARY KEY (NUMER_GD, NUMER_OSOBY)
--w 2009_indw
alter table [dbo].[2009_indw] add constraint PK_2009_indw_NRGD_NROS PRIMARY KEY (NUMER_GD, NUMER_OSOBY)
--w 2015_indw
alter table [dbo].[2015_indw] add constraint PK_2015_indw_NRGD_NROS PRIMARY KEY (NUMER_GD, NUMER_OSOBY)

--fk na 2005_indw
alter table [dbo].[2005_indw] add constraint FK_2005_gosp_2005_indw_nr_gosp FOREIGN KEY (NUMER_GD)
							references [dbo].[2005_gosp] (numer_gd)

--fk na 2009_indw
alter table [dbo].[2009_indw] add constraint FK_2009_gosp_2009_indw_nr_gosp FOREIGN KEY (NUMER_GD)
							references [dbo].[2009_gosp] (numer_gd)

--fk na 2015_indw
alter table [dbo].[2015_indw] add constraint FK_2015_gosp_2015_indw_nr_gosp FOREIGN KEY (NUMER_GD)
							references [dbo].[2015_gosp] (numer_gd)

--fk na 2009_gosp
alter table [dbo].[2009_gosp] add constraint FK_2005_gosp2009_gosp_nr_gosp foreign key (numer_gd)
							references [dbo].[2005_gosp] (numer_gd)

--fk na 2015_gosp

alter table [dbo].[2015_gosp] add constraint FK_2005_gosp2015_gosp_nr_gosp foreign key (numer_gd)
							references [dbo].[2005_gosp] (numer_gd)
