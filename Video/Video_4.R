# ----- STRUKTURY DANYCH W R: PRAKTYCZNE PRZYKŁADY -----

# ----- 1. WEKTORY - PODSTAWOWA STRUKTURA DANYCH -----

# Tworzenie wektorów różnych typów
wektor_numeryczny <- c(15, 23, 8, 42, 16)
wektor_tekstowy <- c("Adenina", "Cytozyna", "Guanina", "Tymina")
wektor_logiczny <- c(TRUE, FALSE, TRUE, FALSE, TRUE)

# Operacje arytmetyczne na wektorach
wektor_a <- c(10, 20, 30, 40, 50)
wektor_b <- c(1, 2, 3, 4, 5)

suma_wektorow <- wektor_a + wektor_b
print("Suma wektorów (element po elemencie):")
print(suma_wektorow)

iloczyn_wektorow <- wektor_a * wektor_b
print("Iloczyn wektorów (element po elemencie):")
print(iloczyn_wektorow)

# Dostęp do elementów wektora
print("Drugi element wektora numerycznego:")
print(wektor_numeryczny[2])

# Wybieranie zakresu elementów
print("Elementy od drugiego do czwartego:")
print(wektor_numeryczny[2:4])

# Wybieranie elementów według warunku
print("Elementy większe niż 20:")
print(wektor_numeryczny[wektor_numeryczny > 20])

# Sortowanie wektora
print("Wektor numeryczny posortowany rosnąco:")
print(sort(wektor_numeryczny))
print("Wektor numeryczny posortowany malejąco:")
print(sort(wektor_numeryczny, decreasing = TRUE))

# Odwracanie kolejności elementów
print("Wektor tekstowy w odwrotnej kolejności:")
print(rev(wektor_tekstowy))

# Zliczanie liczby znaków w elementach wektora tekstowego
print("Liczba znaków w każdym elemencie wektora tekstowego:")
print(nchar(wektor_tekstowy))

# Negacja wektora logicznego
print("Oryginalna wartość wektora logicznego:")
print(wektor_logiczny)
print("Wektor logiczny po negacji:")
print(!wektor_logiczny)

# Sprawdzanie typu wektora
print("Typ wektora numerycznego:")
print(typeof(wektor_numeryczny))
print("Klasa wektora numerycznego:")
print(class(wektor_numeryczny))

# ----- 2. FAKTORY - DANE KATEGORYCZNE -----

# Tworzenie prostego faktora
grupy_badawcze <- factor(c("Kontrola", "Lek A", "Lek B", "Kontrola", "Lek A", "Lek B", "Lek A"))
print("Prosty faktor grup badawczych:")
print(grupy_badawcze)

# Sprawdzanie struktury faktora
print("Struktura faktora:")
print(str(grupy_badawcze))

# Określanie poziomów faktora w konkretnej kolejności
stopnie_zaawansowania <- factor(
  c("Początkujący", "Zaawansowany", "Średni", "Początkujący", "Ekspert"),
  levels = c("Początkujący", "Średni", "Zaawansowany", "Ekspert")
)
print("Faktor z uporządkowanymi poziomami:")
print(stopnie_zaawansowania)

# Sprawdzanie poziomów faktora
print("Poziomy faktora stopni zaawansowania:")
print(levels(stopnie_zaawansowania))

# Tworzenie faktora uporządkowanego
oceny_egzaminu <- factor(
  c("Dobry", "Dostateczny", "Bardzo dobry", "Dobry", "Niedostateczny"),
  levels = c("Niedostateczny", "Dostateczny", "Dobry", "Bardzo dobry", "Celujący"),
  ordered = TRUE
)
print("Faktor uporządkowany ocen:")
print(oceny_egzaminu)

# Porównywanie wartości faktora uporządkowanego
print("Czy pierwsza ocena jest wyższa od drugiej?")
print(oceny_egzaminu[1] > oceny_egzaminu[2])  # Dobry > Dostateczny

# Zmiana poziomów faktora
obecne_poziomy <- levels(grupy_badawcze)
print("Obecne poziomy faktora grup badawczych:")
print(obecne_poziomy)

levels(grupy_badawcze) <- c("K", "A", "B")
print("Faktor grup badawczych po zmianie poziomów:")
print(grupy_badawcze)

# ----- 3. MACIERZE - DANE DWUWYMIAROWE -----

# Tworzenie macierzy
macierz_danych <- matrix(1:12, nrow = 4, ncol = 3)
print("Macierz 4x3:")
print(macierz_danych)

# Dostęp do elementów macierzy
print("Element w drugim wierszu, trzeciej kolumnie:")
print(macierz_danych[2, 3])

# Wybieranie całych wierszy i kolumn
print("Drugi wiersz macierzy:")
print(macierz_danych[2, ])
print("Pierwsza kolumna macierzy:")
print(macierz_danych[, 1])

# Obliczanie średnich dla wierszy i kolumn
print("Średnia dla każdego wiersza:")
print(rowMeans(macierz_danych))
print("Średnia dla każdej kolumny:")
print(colMeans(macierz_danych))

# Transpozycja macierzy
print("Macierz po transpozycji:")
print(t(macierz_danych))

# Tworzenie nowej macierzy z podzbioru innej macierzy
podmacierz <- macierz_danych[1:2, 2:3]
print("Podmacierz (pierwsze 2 wiersze, kolumny 2-3):")
print(podmacierz)

# Łączenie dwóch macierzy
macierz_a <- matrix(1:6, nrow = 2)
macierz_b <- matrix(7:12, nrow = 2)
print("Łączenie macierzy kolumnami:")
print(cbind(macierz_a, macierz_b))
print("Łączenie macierzy wierszami:")
print(rbind(macierz_a, macierz_b))

# ----- 4. LISTY - HETEROGENICZNE KOLEKCJE -----

# Tworzenie listy z różnymi typami danych
wyniki_eksperymentu <- list(
  Pomiary = c(23.5, 25.1, 22.8, 24.3, 23.9),
  Nazwy_próbek = c("A1", "A2", "B1", "B2", "C1"),
  Macierz_korelacji = matrix(c(1.0, 0.8, 0.7, 0.8, 1.0, 0.6, 0.7, 0.6, 1.0), nrow = 3),
  Sukces_eksperymentu = TRUE
)
print("Lista z różnymi typami danych:")
print(wyniki_eksperymentu)

# Dostęp do elementów listy
print("Element 'Pomiary' z listy:")
print(wyniki_eksperymentu$Pomiary)
print("Ten sam element przez indeks:")
print(wyniki_eksperymentu[[1]])

# Modyfikowanie elementu listy
wyniki_eksperymentu$Pomiary <- c(wyniki_eksperymentu$Pomiary, 24.7)
print("Lista po dodaniu nowego pomiaru:")
print(wyniki_eksperymentu$Pomiary)

# Wyświetlenie nazw zawartych w liście
print("Nazwy elementów listy:")
print(names(wyniki_eksperymentu))

# Dodawanie nowego elementu do listy
wyniki_eksperymentu$Data_eksperymentu <- "2023-11-21"
print("Lista po dodaniu nowego elementu:")
print(names(wyniki_eksperymentu))

# Usuwanie elementu z listy
wyniki_eksperymentu$Sukces_eksperymentu <- NULL
print("Lista po usunięciu elementu 'Sukces_eksperymentu':")
print(names(wyniki_eksperymentu))

# Obliczanie średniej dla elementu liczbowego listy
print("Średnia pomiarów:")
print(mean(wyniki_eksperymentu$Pomiary))

# ----- 5. RAMKI DANYCH - DANE TABELARYCZNE -----

# Tworzenie ramki danych
dane_pacjentow <- data.frame(
  ID = c(101, 102, 103, 104, 105),
  Wiek = c(45, 32, 58, 27, 63),
  Plec = c("M", "K", "M", "K", "M"),
  Grupa_krwi = factor(c("A+", "B-", "O+", "AB+", "A-")),
  BMI = c(24.2, 19.8, 31.5, 22.3, 26.7),
  Palacz = c(FALSE, FALSE, TRUE, FALSE, TRUE)
)
print("Ramka danych pacjentów:")
print(dane_pacjentow)

# Sprawdzanie struktury ramki danych
print("Struktura ramki danych:")
print(str(dane_pacjentow))

# Podstawowe informacje o ramce danych
print("Wymiary ramki danych (wiersze x kolumny):")
print(dim(dane_pacjentow))
print("Liczba wierszy:")
print(nrow(dane_pacjentow))
print("Liczba kolumn:")
print(ncol(dane_pacjentow))
print("Nazwy kolumn:")
print(names(dane_pacjentow))

# Podsumowanie statystyczne
print("Podsumowanie statystyczne danych:")
print(summary(dane_pacjentow))

# Wyświetlanie pierwszych wierszy
print("Pierwsze 3 wiersze danych:")
print(head(dane_pacjentow, 3))

# Dostęp do kolumn
print("Kolumna 'Wiek':")
print(dane_pacjentow$Wiek)
print("Ta sama kolumna przez indeks:")
print(dane_pacjentow[["Wiek"]])
print("Ta sama kolumna przez nawiasy kwadratowe:")
print(dane_pacjentow[, "Wiek"])

# Wybór kilku kolumn
print("Wybrane kolumny (ID, Wiek, BMI):")
print(dane_pacjentow[, c("ID", "Wiek", "BMI")])

# Dostęp do wierszy
print("Drugi wiersz danych:")
print(dane_pacjentow[2, ])
print("Wiersze od 2 do 4:")
print(dane_pacjentow[2:4, ])

# Dostęp do konkretnych elementów
print("Element w 3. wierszu, kolumnie 'Wiek':")
print(dane_pacjentow[3, "Wiek"])
print("Ten sam element przez selektor $:")
print(dane_pacjentow$Wiek[3])

# Modyfikacja pojedynczego elementu
dane_pacjentow[1, "BMI"] <- 25.0
print("Ramka danych po modyfikacji BMI pierwszego pacjenta:")
print(dane_pacjentow)

# Filtrowanie danych - pacjenci powyżej 50 lat
pacjenci_starsi <- dane_pacjentow[dane_pacjentow$Wiek > 50, ]
print("Pacjenci powyżej 50 lat:")
print(pacjenci_starsi)

# Filtrowanie z wieloma warunkami - mężczyźni z BMI > 25
pacjenci_m_nadwaga <- dane_pacjentow[dane_pacjentow$Plec == "M" & dane_pacjentow$BMI > 25, ]
print("Mężczyźni z BMI > 25:")
print(pacjenci_m_nadwaga)

# Sortowanie ramki danych według wieku
pacjenci_po_wieku <- dane_pacjentow[order(dane_pacjentow$Wiek), ]
print("Pacjenci posortowani według wieku:")
print(pacjenci_po_wieku)

# Sortowanie malejąco
pacjenci_po_wieku_malejaco <- dane_pacjentow[order(dane_pacjentow$Wiek, decreasing = TRUE), ]
print("Pacjenci posortowani według wieku malejąco:")
print(pacjenci_po_wieku_malejaco)

# Dodawanie nowej kolumny
dane_pacjentow$Kategoria_BMI <- ifelse(dane_pacjentow$BMI < 25, "Prawidłowa", "Nadwaga")
print("Ramka danych z nową kolumną:")
print(dane_pacjentow)

# ----- 6. MANIPULACJA DANYMI TEKSTOWYMI I ŁĄCZENIE DANYCH -----

# Tworzenie ramki danych z identyfikatorami genów
dane_geny <- data.frame(
  ID_genu = c("GENE_ABC1", "GENE_DEF2", "GENE_GHI3", "GENE_JKL4", "GENE_MNO5"),
  Ekspresja = c(235, 186, 421, 317, 198)
)
print("Dane ekspresji genów:")
print(dane_geny)

# Zamiana wzorców w tekście - usunięcie prefiksu "GENE_"
dane_geny$ID_clean <- gsub("GENE_", "", dane_geny$ID_genu)
print("Oczyszczone ID genów:")
print(dane_geny)

# Zmiana wielkości liter
dane_geny$ID_upper <- toupper(dane_geny$ID_clean)
dane_geny$ID_lower <- tolower(dane_geny$ID_clean)
print("ID genów po zmianie wielkości liter:")
print(dane_geny[, c("ID_genu", "ID_clean", "ID_upper", "ID_lower")])

# Wyodrębnianie części tekstu
dane_geny$Prefix_3 <- substr(dane_geny$ID_clean, 1, 3)
print("Pierwsze 3 znaki z oczyszczonych ID:")
print(dane_geny$Prefix_3)

# Tworzenie drugiej ramki danych do połączenia
dane_funkcje <- data.frame(
  ID_genu = c("ABC1", "DEF2", "GHI3", "XYZ9", "MNO5"),
  Funkcja = c("Enzym", "Receptor", "Czynnik transkrypcyjny", "Transport", "Kinaza")
)
print("Dane o funkcjach genów:")
print(dane_funkcje)

# Łączenie ramek danych przez rbind (wiersze)
dane_geny_dodatkowe <- data.frame(
  ID_genu = c("GENE_PQR6", "GENE_STU7"),
  Ekspresja = c(267, 345),
  ID_clean = c("PQR6", "STU7"),
  ID_upper = c("PQR6", "STU7"),
  ID_lower = c("pqr6", "stu7"),
  Prefix_3 = c("PQR", "STU")
)
wszystkie_geny <- rbind(dane_geny, dane_geny_dodatkowe)
print("Połączone dane genów (dodane wiersze):")
print(wszystkie_geny)

# Łączenie przez merge (wewnętrzne - tylko wspólne ID)
dane_polaczone_inner <- merge(dane_geny, dane_funkcje, by.x = "ID_clean", by.y = "ID_genu")
print("Dane połączone wewnętrznie (tylko wspólne ID):")
print(dane_polaczone_inner)

# Łączenie zewnętrzne (wszystkie dane z obu ramek)
dane_polaczone_outer <- merge(dane_geny, dane_funkcje, by.x = "ID_clean", by.y = "ID_genu", all = TRUE)
print("Dane połączone zewnętrznie (wszystkie ID):")
print(dane_polaczone_outer)
