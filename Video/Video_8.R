# ----- 1. PRZYGOTOWANIE DANYCH DO WIZUALIZACJI -----

# Tworzenie przykładowych danych pacjentów
dane_pacjentow <- data.frame(
  ID = 1:20,
  Wiek = c(45, 52, 37, 65, 48, 31, 56, 42, 67, 39, 51, 29, 63, 47, 35, 
           58, 43, 69, 38, 55),
  BMI = c(22.5, 31.2, 24.8, 28.6, 20.9, 25.3, 29.7, 23.4, 33.1, 21.7, 
          26.4, 19.8, 32.5, 27.1, 22.8, 30.3, 21.6, 34.2, 23.9, 28.5),
  Cisnienie_skurczowe = c(118, 145, 120, 158, 110, 125, 140, 122, 165, 115, 
                          135, 112, 152, 130, 119, 148, 121, 168, 117, 142),
  Cholesterol = c(185, 240, 190, 270, 165, 195, 235, 180, 260, 175, 
                  210, 170, 255, 200, 182, 245, 188, 265, 178, 230),
  Plec = factor(c(rep("M", 10), rep("K", 10))),
  Palenie = factor(c(rep("Tak", 7), rep("Nie", 13))),
  Choroba_serca = factor(c(rep("Tak", 6), rep("Nie", 14)))
)

# ----- 2. PODSTAWOWE WYKRESY W R - FUNKCJE WBUDOWANE -----

# ----- 2.1 Wykres punktowy -----

# Prosty wykres punktowy - zależność BMI od wieku
plot(dane_pacjentow$Wiek, dane_pacjentow$BMI,
     main = "Zależność BMI od wieku pacjentów",
     xlab = "Wiek (lata)",
     ylab = "BMI (kg/m²)",
     pch = 16,          # Pełne kółka jako punkty
     col = "darkblue")  # Kolor punktów

# Dodanie siatki i linii trendu
grid()
abline(lm(BMI ~ Wiek, data = dane_pacjentow), col = "red", lwd = 2)

# Dodanie legendy
legend("topleft", 
       legend = c("Pacjenci", "Linia trendu"), 
       col = c("darkblue", "red"), 
       pch = c(16, NA), 
       lty = c(NA, 1),
       lwd = c(NA, 2))

# ----- 2.2 Histogram -----

# Histogram rozkładu ciśnienia skurczowego
hist(dane_pacjentow$Cisnienie_skurczowe,
     main = "Rozkład ciśnienia skurczowego",
     xlab = "Ciśnienie skurczowe (mmHg)",
     ylab = "Liczba pacjentów",
     col = "lightgreen",
     border = "darkgreen",
     breaks = 10)  # Liczba przedziałów

# ----- 2.3 Wykres słupkowy -----

# Liczba pacjentów w zależności od palenia
palenie_tabela <- table(dane_pacjentow$Palenie)

barplot(palenie_tabela,
        main = "Liczba pacjentów według statusu palenia",
        xlab = "Status palenia",
        ylab = "Liczba pacjentów",
        col = c("firebrick", "forestgreen"),
        border = "black",
        ylim = c(0, 15))  # Zakres osi Y

# Dodanie etykiet wartości na słupkach
text(x = barplot(palenie_tabela, plot = FALSE), 
     y = palenie_tabela + 1, 
     labels = palenie_tabela, 
     cex = 1.2)

# ----- 2.4 Wykres pudełkowy (boxplot) -----

# Wykres pudełkowy BMI w zależności od płci
boxplot(BMI ~ Plec, data = dane_pacjentow,
        main = "Rozkład BMI według płci",
        xlab = "Płeć",
        ylab = "BMI (kg/m²)",
        col = c("lightblue", "lightpink"),
        border = "darkgray")

# Dodanie punktów dla poszczególnych obserwacji
stripchart(BMI ~ Plec, data = dane_pacjentow, 
           vertical = TRUE, 
           method = "jitter", 
           add = TRUE, 
           pch = 16, 
           col = "darkblue")

# ----- 2.5 Wiele wykresów na jednym panelu -----

# Ustawienie panelu 2x2
par(mfrow = c(2, 2))

# Wykres 1 - punktowy
plot(dane_pacjentow$Wiek, dane_pacjentow$Cisnienie_skurczowe,
     main = "Ciśnienie vs Wiek",
     xlab = "Wiek (lata)",
     ylab = "Ciśnienie skurczowe (mmHg)",
     pch = 16,
     col = "darkblue")

# Wykres 2 - histogram
hist(dane_pacjentow$Cholesterol,
     main = "Rozkład cholesterolu",
     xlab = "Cholesterol (mg/dL)",
     col = "lightgreen",
     border = "darkgreen")

# Wykres 3 - boxplot
boxplot(BMI ~ Choroba_serca, data = dane_pacjentow,
        main = "BMI vs Choroba serca",
        xlab = "Choroba serca",
        ylab = "BMI (kg/m²)",
        col = c("lightblue", "lightpink"))

# Wykres 4 - barplot
barplot(table(dane_pacjentow$Choroba_serca),
        main = "Obecność choroby serca",
        xlab = "Choroba serca",
        ylab = "Liczba pacjentów",
        col = c("lightblue", "firebrick"))

# Przywrócenie standardowych ustawień
par(mfrow = c(1, 1))

# ----- 2.6 Zapisywanie wykresów do plików -----

# Zapisywanie do JPEG
jpeg("wykres_punktowy.jpg", width = 800, height = 600, quality = 100)
plot(dane_pacjentow$Wiek, dane_pacjentow$BMI,
     main = "Zależność BMI od wieku pacjentów",
     xlab = "Wiek (lata)",
     ylab = "BMI (kg/m²)",
     pch = 16,
     col = "darkblue")
abline(lm(BMI ~ Wiek, data = dane_pacjentow), col = "red", lwd = 2)
dev.off()

# Zapisywanie do PDF
pdf("wykresy_zbiorcze.pdf", width = 10, height = 8)
# Pierwszy wykres
plot(dane_pacjentow$Wiek, dane_pacjentow$Cisnienie_skurczowe,
     main = "Zależność ciśnienia skurczowego od wieku",
     xlab = "Wiek (lata)",
     ylab = "Ciśnienie skurczowe (mmHg)",
     pch = 16,
     col = "darkblue")
abline(lm(Cisnienie_skurczowe ~ Wiek, data = dane_pacjentow), col = "red", lwd = 2)

# Drugi wykres (na nowej stronie PDF)
hist(dane_pacjentow$Cholesterol,
     main = "Rozkład poziomów cholesterolu",
     xlab = "Cholesterol (mg/dL)",
     ylab = "Liczba pacjentów",
     col = "lightgreen",
     border = "darkgreen")
dev.off()

# Użycie cairo_pdf, które lepiej obsługuje znaki Unicode
install.packages("Cairo")
library(Cairo)
cairo_pdf("wykresy_zbiorcze.pdf", width = 10, height = 8)

# Pierwszy wykres
plot(dane_pacjentow$Wiek, dane_pacjentow$Cisnienie_skurczowe,
     main = "Zależność ciśnienia skurczowego od wieku",
     xlab = "Wiek (lata)",
     ylab = "Ciśnienie skurczowe (mmHg)",
     pch = 16,
     col = "darkblue")
abline(lm(Cisnienie_skurczowe ~ Wiek, data = dane_pacjentow), col = "red", lwd = 2)

# Drugi wykres
hist(dane_pacjentow$Cholesterol,
     main = "Rozkład poziomów cholesterolu",
     xlab = "Cholesterol (mg/dL)",
     ylab = "Liczba pacjentów",
     col = "lightgreen",
     border = "darkgreen")
dev.off()

# ----- 3. WIZUALIZACJA Z PAKIETEM GGPLOT2 -----

install.packages("ggplot2")
library(ggplot2)

# ----- 3.1 Podstawowy wykres punktowy w ggplot2 -----
library(ggplot2)
# Wykres punktowy zależności BMI od wieku
ggplot(dane_pacjentow, aes(x = Wiek, y = BMI)) +
  geom_point(size = 3, color = "darkblue") +
  geom_smooth(method = "lm", se = TRUE, color = "red") +
  labs(title = "Zależność BMI od wieku pacjentów",
       subtitle = "Z linią trendu i przedziałem ufności",
       x = "Wiek (lata)",
       y = "BMI (kg/m²)",
       caption = "Dane: Przykładowa baza pacjentów") +
  theme_minimal()

# ----- 3.2 Wykres punktowy z kolorem według kategorii -----

# Wykres z podziałem według płci i statusu palenia
ggplot(dane_pacjentow, aes(x = Wiek, y = Cisnienie_skurczowe, 
                           color = Plec, shape = Palenie)) +
  geom_point(size = 3, alpha = 0.7) +
  scale_color_manual(values = c("darkblue", "darkred")) +
  labs(title = "Ciśnienie skurczowe vs Wiek",
       subtitle = "Z podziałem na płeć i status palenia",
       x = "Wiek (lata)",
       y = "Ciśnienie skurczowe (mmHg)") +
  theme_light()

# ----- 3.3 Histogram z ggplot2 -----

# Histogram poziomów cholesterolu
ggplot(dane_pacjentow, aes(x = Cholesterol)) +
  geom_histogram(bins = 10, fill = "lightgreen", color = "darkgreen") +
  geom_density(aes(y = after_stat(count * 10)), color = "red", size = 1) +
  labs(title = "Rozkład poziomów cholesterolu",
       subtitle = "Histogram z krzywą gęstości",
       x = "Cholesterol (mg/dL)",
       y = "Liczba pacjentów") +
  theme_classic()

# ----- 3.4 Wykresy pudełkowe w ggplot2 -----

# Wykres pudełkowy BMI według płci i statusu palenia
ggplot(dane_pacjentow, aes(x = Plec, y = BMI, fill = Palenie)) +
  geom_boxplot() +
  scale_fill_manual(values = c("firebrick", "forestgreen")) +
  labs(title = "Rozkład BMI według płci i statusu palenia",
       x = "Płeć",
       y = "BMI (kg/m²)") +
  theme_minimal()

# ----- 3.5 Wykres słupkowy w ggplot2 -----

# Przygotowanie danych do wykresu słupkowego
dane_liczebnosc <- as.data.frame(table(dane_pacjentow$Plec, dane_pacjentow$Choroba_serca))
names(dane_liczebnosc) <- c("Plec", "Choroba_serca", "Liczba")

# Wykres słupkowy
ggplot(dane_liczebnosc, aes(x = Plec, y = Liczba, fill = Choroba_serca)) +
  geom_bar(stat = "identity", position = "dodge") +
  scale_fill_manual(values = c("lightblue", "firebrick")) +
  geom_text(aes(label = Liczba), position = position_dodge(width = 0.9), vjust = -0.5) +
  labs(title = "Liczba pacjentów według płci i występowania choroby serca",
       x = "Płeć",
       y = "Liczba pacjentów") +
  theme_minimal()

# ----- 3.6 Wiele wykresów z podziałem na kategorie -----

# Wizualizacja zależności między zmiennymi z podziałem na płeć i status palenia
ggplot(dane_pacjentow, aes(x = Wiek, y = BMI, color = Choroba_serca)) +
  geom_point(size = 2) +
  geom_smooth(method = "lm", se = FALSE) +
  facet_grid(Plec ~ Palenie) +
  scale_color_manual(values = c("darkblue", "firebrick")) +
  labs(title = "Zależność BMI od wieku",
       subtitle = "Z podziałem na płeć i status palenia",
       x = "Wiek (lata)",
       y = "BMI (kg/m²)") +
  theme_light()

# ----- 3.7 Zapisywanie wykresów ggplot2 -----

# Zapisanie wykresu do pliku JPEG
p <- ggplot(dane_pacjentow, aes(x = Wiek, y = Cisnienie_skurczowe)) +
  facet_grid(Choroba_serca ~ Plec) +
  geom_point(size = 3, color = "darkblue", alpha = 0.7) +
  geom_smooth(method = "lm", color = "red", se = TRUE, fill = "pink", alpha = 0.2) +
  labs(title = "Zależność ciśnienia skurczowego od wieku",
       subtitle = "Z podziałem na płeć i występowanie choroby serca",
       x = "Wiek (lata)",
       y = "Ciśnienie skurczowe (mmHg)",
       caption = "Dane: Przykładowa baza pacjentów") +
  theme_minimal()

# Zapisanie wykresu
ggsave("ggplot_cisnienie_wiek_panele.jpeg", plot = p, width = 10, height = 8, dpi = 300)
