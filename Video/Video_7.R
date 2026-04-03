# ----- FUNKCJE ORAZ ICH KOLEKCJE W R -----

# ----- 1. FUNKCJE WBUDOWANE -----

# Tworzenie przykładowych danych
liczby <- c(4, 9, 16, 25, 36, 49, 64, 81, 100)
print(liczby)

print("Przykłady funkcji matematycznych:")
print(paste("Pierwiastek kwadratowy z 25:", sqrt(25)))
print(paste("Logarytm naturalny z 10:", log(10)))
print(paste("Logarytm o podstawie 10 z 100:", log10(100)))
print(paste("e podniesione do potęgi 2:", exp(2)))
print(paste("Sinus 90 stopni (π/2 radianów):", sin(pi/2)))

print("Przykłady funkcji statystycznych:")
print(paste("Średnia wektora liczb:", mean(liczby)))
print(paste("Mediana wektora liczb:", median(liczby)))
print(paste("Odchylenie standardowe wektora liczb:", sd(liczby)))
print(paste("Wariancja wektora liczb:", var(liczby)))

# Tworzenie przykładowej ramki danych
print("Tworzenie przykładowej ramki danych...")
dane_pacjentow <- data.frame(
  ID = 1:5,
  Wiek = c(25, 42, 18, 67, 30),
  Wzrost = c(175, 182, 168, 170, 178),
  Waga = c(70, 85, 58, 72, 75),
  Plec = c("K", "M", "K", "M", "K")
)
print(dane_pacjentow)

print("Funkcje do pracy ze strukturami danych:")
print(paste("Liczba elementów w wektorze liczby:", length(liczby)))
print(paste("Wymiary ramki danych (wiersze x kolumny):", paste(dim(dane_pacjentow), collapse = " x ")))
print("Nazwy kolumn ramki danych:")
print(names(dane_pacjentow))

print("Funkcje pomocnicze dla ramki danych:")
print("Podsumowanie statystyczne ramki danych:")
print(summary(dane_pacjentow))
print("Struktura ramki danych:")
print(str(dane_pacjentow))
print("Pierwsze 3 wiersze ramki danych:")
print(head(dane_pacjentow, 3))
print("Ostatnie 2 wiersze ramki danych:")
print(tail(dane_pacjentow, 2))

# ----- 2. RODZINA FUNKCJI APPLY -----

# Tworzenie przykładowej macierzy
print("Tworzenie przykładowej macierzy 4x5:")
macierz <- matrix(1:20, nrow = 4, ncol = 5)
print(macierz)

print("Funkcja apply() - obliczanie statystyk dla wierszy i kolumn macierzy:")
print("Suma dla każdego wiersza:")
print(apply(macierz, 1, sum))  # 1 oznacza wiersze
print("Średnia dla każdej kolumny:")
print(apply(macierz, 2, mean))  # 2 oznacza kolumny
print("Maksimum dla każdego wiersza:")
print(apply(macierz, 1, max))

# Funkcja z własnymi argumentami w apply
print("Funkcja apply() z użyciem własnej funkcji:")
funkcja_kwantyle <- function(x, kwantyl) {
  return(quantile(x, probs = kwantyl))
}
print("Kwantyl 0.75 dla każdego wiersza:")
print(apply(macierz, 1, funkcja_kwantyle, kwantyl = 0.75))

# Tworzenie przykładowej listy
print("Tworzenie przykładowej listy sekwencji DNA:")
sekwencje_dna <- list(
  seq1 = "ATGCTAGCTAGCTAGCTAGC",
  seq2 = "GCTAGCTAGCTTTTTAGCTA",
  seq3 = "ATGGGCTAGCTAGCTAGCTA",
  seq4 = "GCTAGCGCGCGCTAGCTAGC",
  seq5 = "ATGCTAGCTAGCATGCTAGC"
)
print(sekwencje_dna)

print("Funkcja lapply() - zastosowanie funkcji do każdego elementu listy:")
print("Długość każdej sekwencji:")
dlugosci <- lapply(sekwencje_dna, nchar)
print(dlugosci)

print("Funkcja sapply() - uproszczona wersja lapply():")
print("Długość każdej sekwencji (wynik jako wektor):")
dlugosci_wektor <- sapply(sekwencje_dna, nchar)
print(dlugosci_wektor)

# Własna funkcja zliczająca nukleotydy
print("Zliczanie nukleotydów w każdej sekwencji:")
zlicz_nukleotydy <- function(sekwencja) {
  sekwencja_chars <- strsplit(sekwencja, "")[[1]]
  return(table(sekwencja_chars))
}

# Zastosowanie własnej funkcji z lapply
print("Użycie lapply() z własną funkcją:")
nukleotydy_lista <- lapply(sekwencje_dna, zlicz_nukleotydy)
print("Liczba nukleotydów w pierwszej sekwencji:")
print(nukleotydy_lista[[1]])

# Przykład użycia mapply()
print("Funkcja mapply() - zastosowanie funkcji do wielu argumentów jednocześnie:")
print("Tworzenie dwóch list z danymi pacjentów:")
wzrost <- list(pacjent1 = 175, pacjent2 = 182, pacjent3 = 168)
waga <- list(pacjent1 = 70, pacjent2 = 85, pacjent3 = 58)

print("Obliczanie BMI dla każdego pacjenta:")
oblicz_bmi <- function(wzrost_cm, waga_kg) {
  wzrost_m <- wzrost_cm / 100
  return(waga_kg / (wzrost_m^2))
}
bmi_pacjentow <- mapply(oblicz_bmi, wzrost, waga)
print(bmi_pacjentow)

# Przykład użycia tapply()
print("Funkcja tapply() - stosowanie funkcji do grup w wektorze:")
print("Dane pacjentów z grupami wiekowymi:")
wiek <- c(25, 42, 18, 67, 30, 55, 22, 72, 35, 40)
grupa_wiekowa <- cut(wiek, breaks = c(0, 30, 50, 100), labels = c("Młody", "Średni", "Starszy"))
print(data.frame(Wiek = wiek, Grupa = grupa_wiekowa))

print("Średni wiek w każdej grupie wiekowej:")
sredni_wiek_w_grupie <- tapply(wiek, grupa_wiekowa, mean)
print(sredni_wiek_w_grupie)

print("Maksymalny wiek w każdej grupie wiekowej:")
max_wiek_w_grupie <- tapply(wiek, grupa_wiekowa, max)
print(max_wiek_w_grupie)

# Przykład użycia vapply()
print("Funkcja vapply() - stosowanie funkcji z określonym typem wyniku:")
vapply_result <- vapply(sekwencje_dna, nchar, FUN.VALUE = numeric(1))
print("Długość każdej sekwencji (z określonym typem wyniku):")
print(vapply_result)

# ----- 3. TWORZENIE WŁASNYCH FUNKCJI -----

# Prosta funkcja obliczająca kwadrat liczby
print("Prosta funkcja obliczająca kwadrat liczby:")
square_function <- function(x) {
  result <- x^2
  return(result)
}
print(paste("Kwadrat liczby 4:", square_function(4)))
print(paste("Kwadrat liczby 7:", square_function(7)))

# Funkcja zwracająca wiele wartości jako listę
print("Funkcja zwracająca wiele wartości jako listę:")
analiza_sekwencji <- function(sekwencja) {
  # Konwersja sekwencji na wektor znaków
  nukleotydy <- strsplit(sekwencja, "")[[1]]
  
  # Obliczanie podstawowych statystyk
  dlugosc <- length(nukleotydy)
  liczniki <- table(nukleotydy)
  zawiera_start_kodon <- grepl("ATG", sekwencja)
  
  # Obliczanie zawartości GC
  gc_count <- sum(nukleotydy %in% c("G", "C"))
  gc_content <- gc_count / dlugosc * 100
  
  # Zwracanie wszystkich wyników jako lista
  return(list(
    dlugosc = dlugosc,
    liczniki = liczniki,
    zawiera_start_kodon = zawiera_start_kodon,
    gc_content = gc_content
  ))
}

# Przykład użycia funkcji analizy sekwencji
print("Analiza przykładowej sekwencji DNA:")
przykladowa_sekwencja <- "ATGCCGTACGATCGTAGCTAGCTAGCTAG"
wyniki_analizy <- analiza_sekwencji(przykladowa_sekwencja)
print(paste("Długość sekwencji:", wyniki_analizy$dlugosc))
print("Liczniki nukleotydów:")
print(wyniki_analizy$liczniki)
print(paste("Czy zawiera kodon start (ATG):", wyniki_analizy$zawiera_start_kodon))
print(paste("Zawartość GC (%):", wyniki_analizy$gc_content))

# Funkcja operująca na ramce danych
print("Funkcja operująca na ramce danych:")
filtruj_i_analizuj <- function(df, kolumna_filtr, wartosc_filtr, kolumna_analiza) {
  # Sprawdzenie, czy kolumny istnieją
  if(!(kolumna_filtr %in% names(df)) || !(kolumna_analiza %in% names(df))) {
    stop("Podane kolumny nie istnieją w ramce danych")
  }
  
  # Filtrowanie danych
  dane_filtrowane <- df[df[[kolumna_filtr]] > wartosc_filtr, ]
  
  # Analiza kolumny
  srednia <- mean(dane_filtrowane[[kolumna_analiza]], na.rm = TRUE)
  mediana <- median(dane_filtrowane[[kolumna_analiza]], na.rm = TRUE)
  odchylenie <- sd(dane_filtrowane[[kolumna_analiza]], na.rm = TRUE)
  
  # Zwracanie wyników
  return(list(
    liczba_wierszy = nrow(dane_filtrowane),
    srednia = srednia,
    mediana = mediana,
    odchylenie = odchylenie
  ))
}

# Przykład użycia funkcji na ramce danych
print("Analiza pacjentów starszych niż 30 lat:")
wyniki_filtrowania <- filtruj_i_analizuj(dane_pacjentow, "Wiek", 30, "Waga")
print(paste("Liczba pacjentów starszych niż 30 lat:", wyniki_filtrowania$liczba_wierszy))
print(paste("Średnia waga tych pacjentów:", wyniki_filtrowania$srednia))
print(paste("Mediana wagi tych pacjentów:", wyniki_filtrowania$mediana))
print(paste("Odchylenie standardowe wagi:", wyniki_filtrowania$odchylenie))