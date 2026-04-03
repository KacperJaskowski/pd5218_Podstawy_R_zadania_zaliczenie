# ========================================
# PODSTAWY R: PRAKTYCZNE PRZYKŁADY
# ========================================

# ----------------------------------------
# 1. R JAKO KALKULATOR
# ----------------------------------------
# Ctrl + Enter - wykonanie jednej lini kodu
# Ctrl + Shift + Enter - Wykonuje cały bieżący plik
# Przykłady operacji arytmetycznych
42 + 18     # Dodawanie
100 - 37    # Odejmowanie
12 * 5      # Mnożenie
144 / 12    # Dzielenie
3^4         # Potęgowanie (3 do potęgi 4)
sqrt(121)   # Pierwiastek kwadratowy ze 121
abs(-25)    # Wartość bezwzględna z -25

# Funkcje matematyczne
log(20)     # Logarytm naturalny z 20
-log10(0.01)  # Ujemny logarytm dziesiętny (często używany w statystyce i bioinformatyce)
exp(2)      # e podniesione do potęgi 2
cos(0)      # Cosinus kąta 0 radianów

# ----------------------------------------
# 2. ZMIENNE I PRZYPISYWANIE WARTOŚCI
# ----------------------------------------

# Tworzenie zmiennych liczbowych
temperatura <- 23.5
liczba_studentow <- 45

# Wykonywanie operacji na zmiennych
srednia_na_studenta <- temperatura / liczba_studentow
print(srednia_na_studenta)

# Zmiana wartości zmiennej
temperatura <- 25.0
print(temperatura)  # Pokaże nową wartość

# Różne sposoby przypisania
wynik1 <- 100       # Preferowany w R sposób przypisania
wynik2 = 200        # Alternatywny sposób
300 -> wynik3       # Przypisanie w drugą stronę (rzadziej używane)

# Wyświetlenie wszystkich zmiennych
wynik1
wynik2
wynik3

# ----------------------------------------
# 3. TYPY DANYCH W PRAKTYCE
# ----------------------------------------

# Tekst (character)
imie <- 'Aleksandra'
kod_genetyczny <- "ATGGCTAGCTTA"
print(paste("Imię:", imie))

# Liczby całkowite vs zmiennoprzecinkowe
wiek <- 30L          # L oznacza liczbę całkowitą (integer)
wzrost <- 175.5      # Liczba zmiennoprzecinkowa (numeric)
print(class(wiek))   # Sprawdzenie typu danych
print(class(wzrost))

# Wartości logiczne
jest_studentem <- TRUE
ma_zaliczenie <- FALSE
print(paste("Czy jest studentem?", jest_studentem))

# Liczby zespolone
z <- 3 + 4i
print(z)
print(paste("Moduł liczby zespolonej:", Mod(z)))  # √(3² + 4²) = 5

# ----------------------------------------
# 4. OPERACJE PORÓWNANIA I LOGICZNE
# ----------------------------------------

# Operatory porównania
x <- 15
y <- 10

x > y       # Czy x jest większe od y?
x < y       # Czy x jest mniejsze od y?
x == y      # Czy x jest równe y?
x != y      # Czy x jest różne od y?
x >= 15     # Czy x jest większe lub równe 15?
x <= y      # Czy x jest mniejsze lub równe y?

# Operatory logiczne
a <- TRUE
b <- FALSE

a & b       # Koniunkcja (AND) - oba warunki muszą być spełnione
a | b       # Alternatywa (OR) - przynajmniej jeden warunek musi być spełniony
!a          # Negacja (NOT) - odwraca wartość logiczną

# Operacje na wektorach logicznych
wektor_logiczny <- c(TRUE, FALSE, TRUE, TRUE)
all(wektor_logiczny)  # Czy wszystkie elementy są TRUE?
any(wektor_logiczny)  # Czy jakikolwiek element jest TRUE?

# ----------------------------------------
# 5. PRAKTYCZNE ZASTOSOWANIA
# ----------------------------------------

# Tworzenie wektora danych
oceny <- c(3, 5, 4, 2, 5, 3, 4, 5, 2)

# Operacje na wektorach
srednia_ocen <- mean(oceny)
najlepsza_ocena <- max(oceny)
najgorsza_ocena <- min(oceny)

# Wyświetlenie wyników
print(paste("Średnia ocen:", srednia_ocen))
print(paste("Najlepsza ocena:", najlepsza_ocena))
print(paste("Najgorsza ocena:", najgorsza_ocena))

# Filtrowanie danych z użyciem operatorów
oceny_pozytywne <- oceny[oceny >= 3]
print(paste("Liczba ocen pozytywnych:", length(oceny_pozytywne)))

# Sprawdzanie przynależności do zbioru
5 %in% oceny  # Czy ocena 5 występuje w wektorze ocen?

# Znajdowanie indeksów spełniających warunek
indeksy_piatek <- which(oceny == 5)
print(paste("Indeksy ocen celujących:", paste(indeksy_piatek, collapse=", ")))
