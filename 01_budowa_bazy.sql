USE diagnoza

select * from [dbo].[2005_gosp]
--not null na nr gospodarstwa w 2005_gosp
alter table [dbo].[2005_gosp] alter column numer_gd varchar(50) not null
--not null na nr gospodarstwa w 2009_gosp
alter table [dbo].[2009_gosp] alter column numer_gd varchar(50) not null
--not null na nr gospodarstwa w 2015_gosp
alter table [dbo].[2015_gosp] alter column numer_gd varchar(50) not null

select * from [dbo].[2005_indw]
--not null na nr gospodarstwa i osoby w 2005_indw
alter table [dbo].[2005_indw] alter column NUMER_GD varchar(50) not null
alter table [dbo].[2005_indw] alter column NUMER_OSOBY varchar(50) not null
--not null na nr gospodarstwa i osoby w 2009_indw
alter table [dbo].[2009_indw] alter column NUMER_GD varchar(50) not null
alter table [dbo].[2009_indw] alter column NUMER_OSOBY varchar(50) not null
--not null na nr gospodarstwa i osoby w 2015_indw
alter table [dbo].[2015_indw] alter column NUMER_GD varchar(50) not null
alter table [dbo].[2015_indw] alter column NUMER_OSOBY varchar(50) not null

--pk w 2005_gosp
alter table [dbo].[2005_gosp] add constraint PK_2005_gosp_nr_gosp PRIMARY KEY CLUSTERED (numer_gd)
--pk w 2009_gosp
alter table [dbo].[2009_gosp] add constraint PK_2009_gosp_nr_gosp PRIMARY KEY CLUSTERED (numer_gd)
--pk w 2015_gosp
alter table [dbo].[2015_gosp] add constraint PK_2015_gosp_nr_gosp PRIMARY KEY CLUSTERED (numer_gd)
