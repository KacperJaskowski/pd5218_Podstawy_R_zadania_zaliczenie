
library(dplyr)
library(ggplot2)
sciezka <- "C:/Users/kacpe/Downloads/rna_seq_data.csv"
 

#Wczytaj dane z pliku "rna_seq_data.csv".
# Wykonaj analizę statystyczną poziomu ekspresji genów:
# Użyj funkcji summary() do ogólnego przeglądu danych
data <- read.csv(sciezka, 
                 header = TRUE, 
                 sep = ",", 
                 dec = ".", 
                 na.strings = c("", "NA"),
                 stringsAsFactors = FALSE)

print(summary(data))


# Oblicz szczegółowe statystyki opisowe dla kolumny "Expression_Level":
# Średnia (mean())
# Mediana (median())
# Minimum (min())
# Maksimum (max())
# Odchylenie standardowe (sd())
# Kwartyle (quantile())
cat("Średnia: ", mean(data$Expression_Level, na.rm = TRUE), "\n")
cat("Mediana: ", median(data$Expression_Level, na.rm = TRUE), "\n")
cat("Minimum: ", min(data$Expression_Level, na.rm = TRUE), "\n")
cat("Maksimum: ", max(data$Expression_Level, na.rm = TRUE), "\n")
cat("Odchylenie standardowe: ", sd(data$Expression_Level, na.rm = TRUE), "\n")
cat("Kwartyle:\n")
print(quantile(data$Expression_Level, na.rm = TRUE))


# Wyświetl te same statystyki w podziale na różne warunki eksperymentalne (Condition), używając funkcji aggregate()
statystyki_warunki <- aggregate(Expression_Level ~ Condition, data = data, FUN = summary)
print(statystyki_warunki)

sd_warunki <- aggregate(Expression_Level ~ Condition, data = data, FUN = sd)
colnames(sd_warunki)[2] <- "Odchylenie_Standardowe"
print(sd_warunki)

# Przeprowadź analizę rozkładu danych:
# Zainstaluj i załaduj pakiet moments, jeśli to konieczne
library(moments)

# Oblicz skośność (skewness()) i kurtozę (kurtosis()) dla poziomu ekspresji genów (Expression_Level)
cat("Skośność (skewness): ", skewness(data$Expression_Level, na.rm = TRUE), "\n")
cat("Kurtoza (kurtosis): ", kurtosis(data$Expression_Level, na.rm = TRUE), "\n")

# Stwórz histogramy dla rozkładu wartości P_value oraz Log2FC
par(mfrow = c(1, 2)) 

hist(data$P_value, 
     main = "Rozkład wartości P-value", 
     xlab = "P-value", 
     col = "lightblue", 
     border = "white")

hist(data$Log2FC, 
     main = "Rozkład zmian ekspresji (Log2FC)", 
     xlab = "Log2FC", 
     col = "lightgreen", 
     border = "white")

# Zidentyfikuj 10 genów o najbardziej ekstremalnych zmianach ekspresji (zarówno w górę, jak i w dół)
par(mfrow = c(1, 1))

ekstremalne_geny <- data[order(-abs(data$Log2FC)), ]
top_10_ekstremalnych <- head(ekstremalne_geny, 10)
print(top_10_ekstremalnych[, c("Gene_Symbol", "Log2FC")])


# Wykonaj analizę częstości:


# Stwórz tabelę częstości dla typów genów (kolumna "Gene_Type") za pomocą funkcji table()
tabela_typow <- table(data$Gene_Type)
print(tabela_typow)

# Utwórz tabelę kontyngencji dla chromosomów (Chromosome) i warunków eksperymentalnych (Condition)
tabela_kontyngencji <- table(data$Chromosome, data$Condition)
print(tabela_kontyngencji)

# Dla genów istotnych statystycznie (P_value < 0.05):
istotne_geny <- subset(data, P_value < 0.05)

# Utwórz podzbiór danych zawierający tylko istotne geny
srednia_zmiana_istotnych <- mean(abs(istotne_geny$Log2FC), na.rm = TRUE)

# Oblicz średnią zmianę ekspresji (średnia wartość bezwzględna Log2FC)
# Znajdź i wyświetl 5 genów o największej i 5 o najmniejszej zmianie ekspresji
istotne_posortowane <- istotne_geny[order(-abs(istotne_geny$Log2FC)), ]
top_5_najwieksze <- head(istotne_posortowane, 5)
istotne_posortowane_odwrotnie <- istotne_geny[order(abs(istotne_geny$Log2FC)), ]
top_5_najmniejsze <- head(istotne_posortowane_odwrotnie, 5)

# Zapisz te wyniki do pliku "significant_genes_stats.txt"
sink("significant_genes_stats.txt")


cat(srednia_zmiana_istotnych, "\n\n")

print(top_5_najwieksze[, c("Gene_Symbol", "Log2FC", "P_value", "Condition")])
cat("\n")

print(top_5_najmniejsze[, c("Gene_Symbol", "Log2FC", "P_value", "Condition")])

sink() 
