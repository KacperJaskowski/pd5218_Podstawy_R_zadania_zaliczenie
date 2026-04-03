library(readxl)
library(dplyr)

sciezka <- "C:/Users/kacpe/Downloads/geny.xlsx"

#Używając danych z arkusza "Ekspresja_genow" z pliku geny.xlsx, napisz funkcję o nazwie analiza_ekspresji, która:
excel_sheets(sciezka)
ekspresja <- read_excel(sciezka, sheet = "Ekspresja_genow")
View(ekspresja)

analiza_ekspresji <- function(dane, prog_fc = 0.8, prog_p = 0.05) {
  #Oblicza średnią ekspresję dla każdego genu w grupie kontrolnej i próbie
  dane$Srednia_Kontrola <- rowMeans(dane[, c("Kontrola_1", "Kontrola_2", "Kontrola_3")], na.rm = TRUE)
  dane$Srednia_Proba <- rowMeans(dane[, c("Próba_1", "Próba_2", "Próba_3")], na.rm = TRUE)
  #Identyfikuje geny, które wykazują istotnie podwyższony poziom ekspresji (Log2FC > prog_fc i P_value < prog_p)
  geny_up <- dane %>%
    filter(Log2FC > prog_fc, P_value < prog_p) %>%
    select(Symbol, Log2FC, P_value)
  #Identyfikuje geny, które wykazują istotnie obniżony poziom ekspresji (Log2FC < -prog_fc i P_value < prog_p)
  geny_down <- dane %>%
    filter(Log2FC < -prog_fc, P_value < prog_p) %>%
    select(Symbol, Log2FC, P_value)
  #Zwraca listę zawierającą:
  #Liczbę genów nadekspresjonowanych
  #Liczbę genów obniżonych
  #Ramkę danych z genami o istotnie podwyższonym poziomie ekspresji (Symbol, Log2FC, P_value)
  #Ramkę danych z genami o istotnie obniżonym poziomie ekspresji (Symbol, Log2FC, P_value)
  wyniki <- list(
    Liczba_nadekspresjonowanych = nrow(geny_up),
    Liczba_obnizonych = nrow(geny_down),
    Podwyzszone_geny = geny_up,
    Obnizone_geny = geny_down
  )

  return(wyniki)
}

wynik_koncowy <- analiza_ekspresji(ekspresja)
wynik_koncowy

