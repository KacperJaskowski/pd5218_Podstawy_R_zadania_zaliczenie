library(dplyr)
library(readxl)
excel_sheets("C:/Users/kacpe/Downloads/geny.xlsx")

sciezka <- "C:/Users/kacpe/Downloads/geny.xlsx"

metadane <- read_excel(sciezka, sheet = "Metadane")
ekspresja <- read_excel(sciezka, sheet = "Ekspresja_genow")

#Policz i utwórz nową kolumnę Dlugosc_genu - różnica między wartościami w kolumnach End i Start
metadane <- metadane %>%
  mutate(Dlugosc_genu = End - Start)

#Zamień wartości liczbowe wyliczone w kolumnie Dlugosc_genu na typ factor definiująć przedziały charakteryzując 
#dany gen jako: (Krótki: < 100 000 ; Średni: 100 001 - 300 000; Długi: > 300 001) 
# i wyniki zapisz do nowej kolumny Kategoria_genu
metadane <- metadane %>%
  mutate(
    Kategoria_genu = cut(Dlugosc_genu,
                         breaks = c(0, 100000, 300000, Inf),
                         labels = c("Krótki", "Średni", "Długi")))
print(metadane$Kategoria_genu)


#Przekształć kolumnę Strand: Zamień wartości "+" i "-" na liczby 1 i -1. Stwórz nową kolumnę Strand_binarny
metadane <- metadane %>%
  mutate(Strand_binarny = case_when(
    Strand == "+" ~ 1,
    Strand == "-" ~ -1
  ))


#Dodaj nową kolumnę Data_odkrycia jako typ datowy, korzystając z wektora opisującego 
# datę opublikowania po raz pierwszy doniesienia o tym genie: 
# c("1990.12.15", "1979.04.22", "1983.06.10", "1986.09.05", "2002.03.18", "1997.11.30", "1995.08.12", "1988.07.25)"
daty_tekst <- c("1990.12.15", "1979.04.22", "1983.06.10", "1986.09.05", 
                "2002.03.18", "1997.11.30", "1995.08.12", "1988.07.25")

metadane <- metadane %>%
  mutate(Data_odkrycia = as.Date(daty_tekst, format = "%Y.%m.%d"))

View(metadane)
