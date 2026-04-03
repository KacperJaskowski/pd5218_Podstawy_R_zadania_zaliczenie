library(mice)
library(dplyr)
library(ggplot2)

#Wczytaj dane wykorzystując odpowiednie funkcje importu
dane_serce <- read.csv("heart.csv", stringsAsFactors = FALSE)

#Sprawdź i pokaż strukturę danych
View(dane_serce)

#Zmieniam nazwy kolumn na bardziej czytelne
colnames(dane_serce) <- c(
  "Wiek", "Plec", "Typ_bolu_klatki", "Cisnienie_spoczynkowe", "Cholesterol", 
  "Cukier_nadczczo", "Wynik_EKG", "Max_tetno", "Bol_wysilkowy", 
  "Obnizenie_ST", "Nachylenie_ST", "Liczba_naczyn", "Wada_Thal", "Diagnoza"
)
#Określ wymiar danych (liczba wierszy, kolumn)
wymiary_danych <- dim(dane_serce)
cat("Wymiary danych: ", wymiary_danych[1], " wierszy oraz ", wymiary_danych[2], " kolumn.\n\n")

str(dane_serce)

#Wyświetl pierwsze 10 wierszy
print(head(dane_serce, 10))

#Wyświetl ostatnie 5 wierszy
print(tail(dane_serce, 5))

#Zmień nazwę kolumn lub wierszy na zapis dużymi literami
colnames(dane_serce) <- toupper(colnames(dane_serce))
print(colnames(dane_serce))

#Przekształć chodź jeden typ danych w inny np. w faktory, daty, zmienne numeryczne itp.
dane_serce$PLEC <- factor(dane_serce$PLEC, 
                          levels = c(0, 1), 
                          labels = c("Kobieta", "Mężczyzna"))

dane_serce$DIAGNOZA <- factor(dane_serce$DIAGNOZA, 
                              levels = c(0, 1), 
                              labels = c("Zdrowy", "Chory"))

str(dane_serce[, c("PLEC", "DIAGNOZA")])

#Zidentyfikuj brakujące wartości (NA) - nawet jeśli w wybranym zbiorze danych nie ma brakujących wartości, 
#to usuń przynajmniej 3 wartości z dowolnie wybranych przez siebie pozycji.
dane_serce$CHOLESTEROL[sample(1:nrow(dane_serce), 5)] <- NA
dane_serce$WIEK[sample(1:nrow(dane_serce), 5)] <- NA
dane_serce$MAX_TETNO[sample(1:nrow(dane_serce), 5)] <- NA
print(colSums(is.na(dane_serce)))

#Posortuj dane według wybranej kolumny malejąco - wiek
dane_serce <- dane_serce[order(dane_serce$WIEK, decreasing = TRUE), ]
print(head(dane_serce, 5))

#Wyfiltruj i zapisz do nowej zmiennej obserwacje według określonego kryterium np. numerycznego > 20 itp.
pacjenci_ryzyka <- subset(dane_serce, CHOLESTEROL > 240)
cat("Liczba pacjentów z wysokim cholesterolem: ", nrow(pacjenci_ryzyka), "\n")

#Zastąp wartość NA wartością średnią dla danej kolumny
print(colSums(is.na(dane_serce)))
dane_imputowane <- mice(dane_serce, m = 5, method = "pmm", printFlag = FALSE)
dane_serce <- complete(dane_imputowane)
print(colSums(is.na(dane_serce)))

#Na ramce danych wykorzystaj przynajmniej 4 różne funkcje z pakietu dplyr służące np. do: 
#filtrowania, wybierania kolumn i ich modyfikowania, agregowania, sortowania, grupowania itp.

profil_pacjentow <- dane_serce %>%
  group_by(DIAGNOZA, PLEC) %>%
  summarise(
    Liczba_Pacjentow = n(),
    Sredni_Wiek = round(mean(WIEK, na.rm = TRUE), 1),
    Sredni_Chol = round(mean(CHOLESTEROL, na.rm = TRUE), 1),
    Srednie_Tetno = round(mean(MAX_TETNO, na.rm = TRUE), 1),
  ) %>%
  arrange(desc(Sredni_Wiek)) 

print(profil_pacjentow)

mlodzi_chorzy <- dane_serce %>%
  filter(DIAGNOZA == "Chory" & WIEK < 50) %>%
  select(WIEK, PLEC, CHOLESTEROL, MAX_TETNO, CISNIENIE_SPOCZYNKOWE) %>%
  mutate(
    Wskaznik_Obciazenia = round((CISNIENIE_SPOCZYNKOWE + CHOLESTEROL) / MAX_TETNO, 2)
  ) %>%
  arrange(desc(Wskaznik_Obciazenia))

cat("Liczba młodych pacjentów z podejrzeniem choroby wieńcowej", nrow(mlodzi_chorzy))
cat("Pierwsze 5 najbardziej obciążonych przypadków:\n")
print(head(mlodzi_chorzy, 5))

#Oblicz podstawowe statystyki opisowe dla zmiennych numerycznych:
#minimum, maksimum, średnia, mediana, moda, odchylenie standardowe

oblicz_mode <- function(x) {
  unikalne <- unique(na.omit(x))
  unikalne[which.max(tabulate(match(x, unikalne)))]
}

zmienne_num <- c("WIEK", "CHOLESTEROL", "MAX_TETNO", "CISNIENIE_SPOCZYNKOWE")

statystyki_numeryczne <- data.frame(
  Zmienna = zmienne_num,
  Minimum = sapply(dane_serce[zmienne_num], min, na.rm = TRUE),
  Maksimum = sapply(dane_serce[zmienne_num], max, na.rm = TRUE),
  Srednia = round(sapply(dane_serce[zmienne_num], mean, na.rm = TRUE), 2),
  Mediana = sapply(dane_serce[zmienne_num], median, na.rm = TRUE),
  Moda = sapply(dane_serce[zmienne_num], oblicz_mode),
  Odchylenie_Std = round(sapply(dane_serce[zmienne_num], sd, na.rm = TRUE), 2)
)
print(statystyki_numeryczne)

#kwartyle
cat("\n--- Kwartyle dla zmiennych numerycznych ---\n")
print(apply(dane_serce[zmienne_num], 2, quantile, na.rm = TRUE))

#Przygotuj tabele częstości dla zmiennych kategorycznych, jeżeli ich nie masz to utwórz takie dane
cat("Rozkład płci:\n")
print(table(dane_serce$PLEC))
cat("\n2. Częstość występowania diagnozy:\n")
print(table(dane_serce$DIAGNOZA))

tabela_krzyzowa <- table(dane_serce$DIAGNOZA, dane_serce$PLEC)
print(tabela_krzyzowa)

#Wykonaj dowolny test parametryczny lub nieparametryczny na wybranych danych i zinterpretuj jego wynik
cat("Hipoteza: Maksymalne tętno (MAX_TETNO) różni się w zależności od DIAGNOZY.\n\n")
wynik_ttest <- t.test(MAX_TETNO ~ DIAGNOZA, data = dane_serce)
print(wynik_ttest)

if(wynik_ttest$p.value < 0.05) {
  cat("Wartość p-value (", format(wynik_ttest$p.value, digits=3), ") jest mniejsza niż 0.05.\n")
  cat("Wniosek: ODRZUCAMY hipotezę zerową. Istnieje statystycznie istotna różnica w maksymalnym tętnie między pacjentami zdrowymi a chorymi.\n")
} else {
  cat("Wartość p-value (", format(wynik_ttest$p.value, digits=3), ") jest większa niż 0.05.\n")
  cat("Wniosek: Brak podstaw do odrzucenia hipotezy zerowej. Różnica nie jest istotna.\n")
}

#Wykres pudełkowy - zestawienie diagnozy z poziomem cholesterolu
wykres_box <- ggplot(dane_serce, aes(x = DIAGNOZA, y = CHOLESTEROL, fill = DIAGNOZA)) +
  geom_boxplot(alpha = 0.7, outlier.color = "red", outlier.size = 2) +
  theme_minimal() + 
  labs(
    title = "Rozkład poziomu cholesterolu w zależności od diagnozy",
    subtitle = "Wykres pudełkowy (Boxplot)",
    x = "Stan pacjenta",
    y = "Cholesterol (mg/dL)",
    fill = "Diagnoza"
  ) +

  scale_fill_manual(values = c("Zdrowy" = "#2ca02c", "Chory" = "#d62728"))

print(wykres_box)

#Wykres punktowy - zostawienie maksymalnego tętna z wiekiem pacjenta
wykres_scatter <- ggplot(dane_serce, aes(x = WIEK, y = MAX_TETNO, color = DIAGNOZA)) +
  geom_point(size = 3, alpha = 0.6) +
  geom_smooth(method = "lm", se = FALSE, size = 1.2, linetype = "dashed") +
  theme_light() +
  labs(
    title = "Zależność maksymalnego tętna od wieku pacjenta",
    subtitle = "Z podziałem na osoby zdrowe i chore",
    x = "Wiek (lata)",
    y = "Maksymalne tętno (bpm)",
    color = "Diagnoza"
  ) +
  scale_color_manual(values = c("Zdrowy" = "#2ca02c", "Chory" = "#d62728"))

print(wykres_scatter)

#Wykres słupkowy - zestaienie liczby pacjentów z podziałem na płeć i diagnozę
wykres_bar <- ggplot(dane_serce, aes(x = PLEC, fill = DIAGNOZA)) +
  geom_bar(position = "dodge", color = "black", alpha = 0.8) +
  theme_classic() + 
  labs(
    title = "Liczba pacjentów z podziałem na płeć i diagnozę",
    x = "Płeć pacjenta",
    y = "Liczba osób",
    fill = "Stan zdrowia"
  ) +
  scale_fill_brewer(palette = "Set1") 

print(wykres_bar)

#Stwórz własną funkcję na danych z ramki danych, która pozwoli na automatyzację danych analiz np. filtrację danych na podstawie określonych wartości.
# Tworzymy uniwersalną funkcję do automatycznej filtracji i raportowania
znajdz_grupe_ryzyka <- function(dane, wiek_min = 50, chol_min = 200, cisnienie_min = 130) {

  wyfiltrowani <- subset(dane, WIEK >= wiek_min & 
                               CHOLESTEROL >= chol_min & 
                               CISNIENIE_SPOCZYNKOWE >= cisnienie_min)

  liczba_osob <- nrow(wyfiltrowani)
  procent_calosci <- round((liczba_osob / nrow(dane)) * 100, 1)

  cat("--- Grupa podwyższonego ryzyka ---\n")
  cat("Kryteria: Wiek >=", wiek_min, "lat | Cholesterol >=", chol_min, "mg/dL | Ciśnienie >=", cisnienie_min, "mmHg\n")
  cat("Znaleziono:", liczba_osob, "pacjentów (co stanowi", procent_calosci, "% badanej populacji).\n")
  
  if(liczba_osob > 0) {
    cat("Rozkład diagnozy w wyfiltrowanej grupie:\n")
    print(table(wyfiltrowani$DIAGNOZA))
  } else {
    cat("Brak pacjentów spełniających powyższe kryteria.\n")
  }
  
  return(invisible(wyfiltrowani))
}


grupa_standardowa <- znajdz_grupe_ryzyka(dane_serce)

grupa_ekstremalna <- znajdz_grupe_ryzyka(dane_serce, wiek_min = 65, chol_min = 280, cisnienie_min = 150)
