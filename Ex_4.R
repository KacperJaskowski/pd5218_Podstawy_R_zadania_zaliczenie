df <- data.frame(
  ID = 1:5,
  Wiek = c(25, 34, 28, 52, 40),
  Płeć = c("Kobieta", "Mężczyzna", "Kobieta", "Mężczyzna", "Kobieta"),
  Wzrost = c(165, 180, 170, 175, 168),
  Waga = c(60, 80, 65, 75, 58),
  Status_zdrowia = c("Dobry", "Średni", "Dobry", "Zły", "Dobry")
)
#Wyświetl podstawowe informacje o ramce danych oraz pierwsze trzy rekordy.
df
print(str(df))
print(head(df, 3))
#Oblicz średni wiek pacjentów.
sredni_wiek <- mean(df$Wiek)
sredni_wiek
#Wyfiltruj pacjentów, którzy mają status zdrowia "Dobry" i są kobietami.
zdrowe_kobiety <- df[df$Płeć == "Kobieta" & df$Status_zdrowia == "Dobry", ]
zdrowe_kobiety
#Posortuj ramkę danych według wieku pacjentów w porządku malejącym.
pacjenci_po_wieku <- df[rev(order(df$Wiek)), ]
pacjenci_po_wieku

pacjenci_po_wieku_malejaco <- df[order(df$Wiek, decreasing = TRUE), ]
pacjenci_po_wieku_malejaco
#Znajdź maksymalny i minimalny wzrost wśród pacjentów.
najwyzszy_pacjent <- df[df$Wzrost == max(df$Wzrost), ]
najwyzszy_pacjent
najnizszy_pacjent <- df[df$Wzrost == min(df$Wzrost), ]
najnizszy_pacjent