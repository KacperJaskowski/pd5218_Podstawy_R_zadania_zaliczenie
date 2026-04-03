
library(tidyverse)
library(naniar)

pacjenci <- read.csv("C:/Users/kacpe/Downloads/pacjenci.csv", 
                     header = TRUE, 
                     sep = ",", 
                     dec = ".", 
                     na.strings = c("", "NA"),
                     stringsAsFactors = FALSE)
head(pacjenci)

#Oblicz brakujące wartości: policz NA w każdej kolumnie, 
#stwórz wizualizację za pomocą brakujących wyników za pomocą pakietu naniar
braki_w_kolumnach <- colSums(is.na(pacjenci))
print(braki_w_kolumnach)

wizualizacja_brakow <- gg_miss_var(pacjenci) +
  labs(title = "Brakujące dane w zbiorze pacjenci.csv")
print(wizualizacja_brakow)

#Do zmiennej kompletne_badania_krwii zapisz pacjentów z kompletnymi (bez wartości NA) wynikami badań krwi

kompletne_badania_krwii <- pacjenci %>%
  filter(!is.na(Hemoglobina) & !is.na(Leukocyty) & !is.na(Płytki_krwi))
head(kompletne_badania_krwii)

#Uzupełnij brakujące dane:
pacjenci_uzupelnieni <- pacjenci
#Leukocyty → mediana ogólna
pacjenci_uzupelnieni$Leukocyty[is.na(pacjenci_uzupelnieni$Leukocyty)] <- median(pacjenci_uzupelnieni$Leukocyty, na.rm = TRUE)
print(head(pacjenci_uzupelnieni$Leukocyty))

#Stan → wartość najczęstsza
najczestszy_stan <- names(sort(table(pacjenci_uzupelnieni$Stan), decreasing = TRUE))[1]
pacjenci_uzupelnieni$Stan[is.na(pacjenci_uzupelnieni$Stan)] <- najczestszy_stan
print(paste(najczestszy_stan))

#Puste komórki w Palenie → "Brak danych"
pacjenci_uzupelnieni$Palenie[is.na(pacjenci_uzupelnieni$Palenie)] <- "Brak danych"
print("Braki w kolumnie Palenie zostały zastąpione tekstem 'Brak danych'.")

#Hemoglobina → średnia według płci
#Płytki krwi → średnia według płci
pacjenci_uzupelnieni <- pacjenci_uzupelnieni %>%
  group_by(Płeć) %>%
  mutate(
    Hemoglobina = ifelse(is.na(Hemoglobina), 
                         mean(Hemoglobina, na.rm = TRUE), 
                         Hemoglobina),

    Płytki_krwi = ifelse(is.na(Płytki_krwi), 
                         mean(Płytki_krwi, na.rm = TRUE), 
                         Płytki_krwi)
  ) %>%
  ungroup() 

head(pacjenci_uzupelnieni)

print(colSums(is.na(pacjenci_uzupelnieni)))
