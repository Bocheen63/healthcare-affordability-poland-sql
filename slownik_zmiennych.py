import pandas   as pd
import pyreadstat

#wczytanie samych metadanych (opisów kolumn) z pliku SPSS
dane_gosp, opis_gosp = pyreadstat.read_sav("ds_gd.sav", metadataonly=True)

# zapis kodów kolumn i ich opisów do Excela
pd.DataFrame({'kolumna': opis_gosp.column_names, 'opis': opis_gosp.column_labels}).to_excel("slownik_gd.xlsx")

# to samo dla danych indywidualnych
dane_ind, opis_ind = pyreadstat.read_sav("ds_ind.sav", metadataonly=True)

pd.DataFrame({'kolumna': opis_ind.column_names, 'opis': opis_ind.column_labels}).to_excel("slownik_ind.xlsx")

print(opis_ind.variable_value_labels["KLASA_MIEJSCOWOSCI"])
#nazwy oraz etykiety zmiennych z 2005
print(opis_gosp.column_names_to_labels["ck13_1"])
print(opis_gosp.variable_value_labels["ck13_1"])
print(opis_gosp.column_names_to_labels["ck13_4"])
print(opis_gosp.variable_value_labels["ck13_4"])

#nazwy oraz etykiety zmiennych z 2009
print(opis_gosp.column_names_to_labels["ek5_1"])
print(opis_gosp.variable_value_labels["ek5_1"])
print(opis_gosp.column_names_to_labels["ek5_4"])
print(opis_gosp.variable_value_labels["ek5_4"])

#nazwy oraz etykiety zmiennych z 2015
print(opis_gosp.column_names_to_labels["HK5_1"])
print(opis_gosp.variable_value_labels["HK5_1"])
print(opis_gosp.column_names_to_labels["HK5_4"])
print(opis_gosp.variable_value_labels["HK5_4"])
