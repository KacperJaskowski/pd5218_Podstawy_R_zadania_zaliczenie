
library(dplyr)
library(ggplot2)
sciezka <- "C:/Users/kacpe/Downloads/rna_seq_data.csv"
 
data <- read.csv(sciezka, 
                 header = TRUE, 
                 sep = ",", 
                 dec = ".", 
                 na.strings = c("", "NA"),
                 stringsAsFactors = FALSE)

head(data)

# Stwórz histogram prezentujący rozkład poziomów ekspresji genów:
# Użyj kolumny "Expression_Level"
# Nadaj tytuł: "Rozkład poziomów ekspresji genów"
# Opisz osie: "Poziom ekspresji" (oś X) oraz "Częstość" (oś Y)
# Zapisz wykres do pliku "histogram_ekspresji.jpeg"


histogram <- ggplot(data, aes(x = Expression_Level)) +
  geom_histogram(binwidth = 5, fill = "steelblue", color = "white") +
  ggtitle("Rozkład poziomów ekspresji genów") +
  labs(x = "Poziom ekspresji", y = "Częstość") +
  theme_classic()

print(histogram)

ggsave("histogram_ekspresji.jpeg", 
       plot = histogram, 
       device = "jpeg", 
       width = 8,      
       height = 6,     
       dpi = 300)

#Stwórz wykres punktowy przedstawiający zależność między zmianą ekspresji a istotnością statystyczną:
# Użyj kolumny "Log2FC" dla osi X
# Dla osi Y oblicz i użyj -log10(P_value)
# Nadaj tytuł: "Zmiana ekspresji vs Istotność statystyczna"
# Opisz osie: "Log2 fold change" (oś X) oraz "-log10(p-value)" (oś Y)
# Pokoloruj punkty w zależności od istotności statystycznej:
# Geny istotne statystycznie (Adjusted_P_value < 0.05) - kolor czerwony
# Geny nieistotne statystycznie - kolor niebieski
# Załadowanie niezbędnych bibliotek (jeśli nie zostały załadowane wcześniej)

data <- data %>%
  mutate(
    Log_P_value = -log10(P_value),
    Istotnosc = ifelse(Adjusted_P_value < 0.05, "Istotne", "Nieistotne")
  )

wykres_punktowy <- ggplot(data, aes(x = Log2FC, y = Log_P_value, color = Istotnosc)) +
  geom_point(alpha = 0.7) + 
  scale_color_manual(values = c("Istotne" = "red", "Nieistotne" = "blue")) +
  ggtitle("Zmiana ekspresji vs Istotność statystyczna") +
  labs(
    x = "Log2 fold change", 
    y = "-log10(p-value)",
    color = "Status genu" 
  ) +

  theme_classic()

print(wykres_punktowy)
ggsave("wykres_punktowy.jpeg", plot = wykres_punktowy, width = 8, height = 6, dpi = 300)
