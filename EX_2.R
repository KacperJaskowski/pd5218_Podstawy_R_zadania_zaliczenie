# Masz 3 geny (Gen1, Gen2, Gen3) 
# i dane z 4 różnych próbek (Próbka1, Próbka2, Próbka3, Próbka4).
# Stwórz macierz o nazwie „Ekspresja”, która zawiera
# losowe wartości reprezentujące poziom ekspresji genów. 
# W tym celu użyj funkcji runif(12, 1, 10) do wygenerowania 
# wartości losowych w zakresie od 1 do 10. 
# Macierz powinna zawierać 3 wiersze (reprezentujące geny) 
# i 4 kolumny (reprezentujące próbki).

wartosci <- runif(12, min = 1, max = 10)
Ekspresja <- matrix(wartosci, nrow = 3, ncol = 4)
rownames(Ekspresja) <- c("Gen1", "Gen2", "Gen3")
colnames(Ekspresja) <- c("Próbka1", "Próbka2", "Próbka3", "Próbka4")

#Wyświetl zawartość macierzy „Ekspresja”
Ekspresja

#Wyświetl wartość ekspresji dla ‘Genu1’ w ‘Próbce4’
Ekspresja["Gen1", "Próbka4"]

#Zapisz osobno do nowych zmiennych wszystkie wartości z trzeciego wiersza i kolumny drugiej
wartosci_gen3 <- Ekspresja[3, ]    
wartosci_probka2 <- Ekspresja[, 2] 

#Oblicz średnią ekspresję dla każdego genu
srednie_genow <- rowMeans(Ekspresja)
srednie_genow

#Oblicz średnią ekspresję dla każdej próbki
srednie_probek <- colMeans(Ekspresja)
srednie_probek

#Utwórz transpozycję macierzy „Ekspresja” i nazwij ją „EkspresjaT”. 
#Wyświetl zawartość transponowanej macierzy.
EkspresjaT <- t(Ekspresja)
EkspresjaT

#Utwórz nową macierz zawierającą dane tylko dla Próbki1 i Próbki3.
Ekspresja_probki_1_3 <- Ekspresja[, c("Próbka1", "Próbka3")]
Ekspresja_probki_1_3