# Who gives up on healthcare for financial reasons? – SQL analysis of Social Diagnosis data (2005–2015)

A relational database built in **Microsoft SQL Server** from the Polish panel survey *Diagnoza Społeczna* (Social Diagnosis), waves **2005, 2009 and 2015**, with analytical views answering one question:

> **Which households had to give up doctor visits or medicines because they could not afford them, and how did this change over 10 years?**

The project started as a university assignment (Analityka Gospodarcza, Uniwersytet Ekonomiczny we Wrocławiu), done in a team of two.

**Contributions:**
- *Teammate:* selected the survey waves and variables from the original data files, wrote the course report.
- *Together:* chose the research question, cleaned the data in SQL.
- *Me:* imported the data into SQL Server, set up constraints and primary/foreign keys, wrote the analytical views.
- *Me, after the course:* analysis by place of residence, fixing the counting method (per household), checking missing-value codes, variable dictionary in Python, this documentation.

## Tools
- Microsoft SQL Server 2022, SSMS (SQL: joins, `UNION ALL`, CTEs, `CASE`, `COUNT(DISTINCT ...)`, self-join, views, primary/foreign keys)
- Python (`pandas`, `pyreadstat`) – extracting the variable dictionary from the original SPSS files

## Database structure
Six tables: one **household** table (`_gosp`) and one **individual** table (`_indw`) per survey wave.

- `numer_gd` – household ID, primary key in `_gosp`, foreign key in `_indw` (one household → many people)
- the 2005 household table is linked to 2009 and 2015 by `numer_gd`, so the same households can be followed over time (panel data)

![Database diagram](screenshots/diagram.png)

## Building the database
The raw survey data was imported into SQL Server and turned into a proper relational model:
1. **Data types and constraints** (`01_budowa_bazy.sql`) – ID columns (`numer_gd`, `NUMER_OSOBY`) changed to `NOT NULL`; primary keys on `numer_gd` in the household tables.
2. **Data cleaning** (`02_czyszczenie_danych.sql`) – referential integrity check found **174 household IDs** in the individual tables with no matching household; the invalid rows were removed, and duplicates were checked before adding keys.
3. **Keys** (`02_czyszczenie_danych.sql`) – composite primary keys (`NUMER_GD`, `NUMER_OSOBY`) in the individual tables; foreign keys from each `_indw` table to its `_gosp` table, and from the 2009/2015 household tables to 2005, so households can be tracked across waves.
4. **Analytical views** (`03_analiza.sql`) – three views instead of one view per year and question:
   - `v_dane_panel` – a base view that combines all three waves with `UNION ALL` and renames each wave's columns to common names (`rok`, `numer_gd`, `kod_wyksztalcenia`, `kod_klasy`, `lekarz`, `leki`),
   - `v_rezygnacje_wg_wyksztalcenia` and `v_rezygnacje_wg_miejscowosci` – built on the base view with a CTE; each returns all years and both questions in one table (% of households, with a separate base for each question).
   - A comparison query joins the education view to itself to show the change between 2005 and 2015 in percentage points.
5. **First exploratory views** (`04_tabele_pomocnicze.sql`) – simple counts of people in households that gave up treatment, by education (the first step of the analysis, later replaced by the percentage views).

## Variables used
| Variable (2005 / 2009 / 2015) | Meaning |
|---|---|
| `ck13_4` / `ek5_4` / `HK5_4` | Household had to give up doctor visits due to lack of money |
| `ck13_1` / `ek5_1` / `HK5_1` | Household could not afford prescribed medicines |
| `eduk4_YYYY` | Education level (4 categories) |
| `KLASA_MIEJSCOWOSCI` | Size of place of residence (1 = city 500k+ … 6 = village) |

Answer codes: 1 = yes, 2 = no, 3 = no such need, -8 = no data, -9 = not applicable.

## Method and data quality
- Percentages are calculated **per household** (`COUNT(DISTINCT numer_gd)`), because the questions are asked about the whole household. An earlier version counted people instead of households, which inflated the results – fixing it was an important lesson.
- Missing values (-8, -9, `NULL`) were excluded. One invalid code (`KLASA_MIEJSCOWOSCI = 18`) was found and excluded.
- The base is **all households that answered**, including those with no need for treatment (code 3), so the results show the scale of the problem in the whole population.
- Limitation: education is a feature of a person, while the answer concerns the household. A household whose members have different education levels is counted in each of those groups.

## Results

### By education – % of households
| Education | Doctor 2005 | Doctor 2009 | Doctor 2015 | Medicines 2005 | Medicines 2009 | Medicines 2015 |
|---|---|---|---|---|---|---|
| Primary or lower | 19.7 | 17.7 | 15.7 | 39.6 | 28.3 | 19.6 |
| Vocational / lower secondary | 18.8 | 15.0 | 13.0 | 36.5 | 23.6 | 15.8 |
| Secondary | 15.7 | 11.5 | 9.9 | 27.0 | 16.3 | 11.2 |
| Higher | 12.9 | 7.3 | 6.7 | 19.0 | 9.0 | 6.5 |

### By place of residence – % of households
| Place | Doctor 2005 | Doctor 2009 | Doctor 2015 | Medicines 2005 | Medicines 2009 | Medicines 2015 |
|---|---|---|---|---|---|---|
| City 500k+ | 20.2 | 12.0 | 11.1 | 32.0 | 18.0 | 11.6 |
| City 200–500k | 16.4 | 13.0 | 11.7 | 30.8 | 19.4 | 12.7 |
| City 100–200k | 14.8 | 9.6 | 9.9 | 28.2 | 17.6 | 11.3 |
| City 20–100k | 17.8 | 13.3 | 11.8 | 29.5 | 20.2 | 13.5 |
| City below 20k | 17.3 | 14.2 | 12.0 | 31.9 | 20.3 | 14.3 |
| Village | 17.4 | 14.9 | 12.2 | 35.8 | 23.2 | 15.4 |

Screenshots of the query results: [by education](screenshots/wyniki_wyksztalcenie.png), [by place of residence](screenshots/wyniki_miejscowosc.png), [change 2005 vs 2015](screenshots/zmiana_2005_2015.png).

![Change 2005 vs 2015](screenshots/zmiana_2005_2015.png)

## Key findings
1. **Education matters most.** In every wave, households with primary education gave up medicines 2–3 times more often than those with higher education (2015: 19.6% vs 6.5%).
2. **The problem shrank a lot over 10 years.** Giving up medicines fell by about half in every group between 2005 and 2015.
3. **The gap is closing more slowly for the less educated.** The rate dropped fastest among households with higher education, so the relative difference between groups grew.
4. **Place of residence matters less.** Villages had the highest rate for medicines in every wave, but differences between villages and cities were only 3–7 percentage points. For doctor visits there was no clear pattern.

## Repository contents
| File | Description |
|---|---|
| `01_budowa_bazy.sql` | NOT NULL constraints and primary keys in household tables |
| `02_czyszczenie_danych.sql` | Data cleaning, primary and foreign keys |
| `03_analiza.sql` | Base view combining all waves, analytical views (education, place of residence), 2005 vs 2015 comparison |
| `04_tabele_pomocnicze.sql` | First exploratory views (counts) |
| `slownik_zmiennych.py` | Python script exporting variable names and labels from the SPSS files to Excel |
| `slownik_gd.xlsx`, `slownik_ind.xlsx` | Variable dictionaries (household / individual): column codes with question descriptions |
| `screenshots/` | Database diagram and query results |

## Data availability
The raw survey data is not included in this repository (file size and data licence). The *Diagnoza Społeczna* datasets are distributed for research purposes by the Social Monitoring Council. With the data imported into SQL Server, the scripts can be run in order `01` → `04`.

---
Data source: *Diagnoza Społeczna* – Rada Monitoringu Społecznego, panel survey of Polish households.

## Author
Szymon Bochenek – [LinkedIn](https://www.linkedin.com/in/szymon-bochenek-48b16641a) · [GitHub](https://github.com/Bocheen63)
