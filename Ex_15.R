# Wykorzystaj zestaw danych z analizy RNA-seq (rna_seq_data.csv). Twoim zadaniem jest:
# Wczytaj dane z pliku "rna_seq_data.csv" i załaduj pakiet ggplot2.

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

# Stwórz wykres pudełkowy prezentujący poziomy ekspresji genów:
  # Utwórz wykres pudełkowy poziomów ekspresji (Expression_Level) dla różnych warunków eksperymentalnych (kolumna "Condition")
  # Dodaj tytuł: "Poziomy ekspresji genów w różnych warunkach"
  # Opisz osie: "Warunek" (oś X) oraz "Poziom ekspresji" (oś Y)
  # Użyj kolorowania względem chromosomów (kolumna "Chromosome")
  # Zastosuj estetyczny motyw wykresu (np. theme minimal())
  # Zapisz wykres do pliku "ekspresja boxplot.jpeg" z odpowiednią rozdzielczością
wykres_pudelkowy <- ggplot(data, aes(x = Condition, y = Expression_Level, fill = Chromosome)) +
  geom_boxplot() + 
  labs(
    title = "Poziomy ekspresji genów w różnych warunkach",
    x = "Warunek",
    y = "Poziom ekspresji",
    fill = "Chromosom" 
  ) +
  theme_minimal() 

print(wykres_pudelkowy)

ggsave("ekspresja boxplot.jpeg", 
       plot = wykres_pudelkowy, 
       device = "jpeg", 
       width = 10,       
       height = 6, 
       dpi = 300)        

# Stwórz wykres typu do prezentacji różnicowej ekspresji genów:
# Utwórz wykres punktowy zależności zmiany ekspresji (Log2FC) od istotności statystycznej (-log10(P_value))
# Nadaj tytuł: "Analiza różnicowej ekspresji genów"
# Opisz osie: "Log2 fold change" (oś X) oraz "-log10(p-value)" (oś Y)
# Wyróżnij kolorami geny istotne statystycznie (Adjusted_P_value < 0.05) i istotną zmianą ekspresji (|Log2FC| > 1)
# Dodaj pionowe linie na wartościach Log2FC = -1 i Log2FC = 1
# Dodaj poziomą linię na wartości -log10(0.05)
# Zapisz wykres do pliku "volcano plot.jpg"
dane_volcano <- data %>%
  mutate(
    Log_P_value = -log10(P_value),
    Status = ifelse(Adjusted_P_value < 0.05 & abs(Log2FC) > 1, "Istotna zmiana", "Brak istotnej zmiany")
  )

wykres_volcano <- ggplot(dane_volcano, aes(x = Log2FC, y = Log_P_value, color = Status)) +
  geom_point(alpha = 0.6, size = 1.5) +
  scale_color_manual(values = c("Istotna zmiana" = "red", "Brak istotnej zmiany" = "darkgrey")) +
  geom_vline(xintercept = c(-1, 1), linetype = "dashed", color = "blue", alpha = 0.5) +
  geom_hline(yintercept = -log10(0.05), linetype = "dashed", color = "blue", alpha = 0.5) +
  labs(
    title = "Analiza różnicowej ekspresji genów",
    x = "Log2 fold change",
    y = "-log10(p-value)",
    color = "Status genu"
  ) +
  theme_minimal()

print(wykres_volcano)

ggsave("volcano plot.jpg", 
       plot = wykres_volcano, 
       device = "jpeg",  
       width = 8, 
       height = 6, 
       dpi = 300)
