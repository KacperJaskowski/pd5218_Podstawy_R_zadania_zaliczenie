# ----- WSTĘP DO ANALIZY DANYCH W R -----

# ----- 1. IMPORTOWANIE DANYCH Z RÓŻNYCH ŹRÓDEŁ -----

# Utworzenie przykładowych danych do zapisu
dane_przykladowe <- data.frame(
  ID = 1:5,
  Imie = c("Anna", "Jan", "Maria", "Piotr", "Ewa"),
  Wiek = c(28, 35, 42, 23, 31),
  Wyniki = c(78.5, 92.3, 85.7, 68.9, 76.2)
)
print(dane_przykladowe)

# Zapisanie danych do różnych formatów
write.csv(dane_przykladowe, "dane_przykladowe.csv", row.names = FALSE)
write.table(dane_przykladowe, "dane_przykladowe.txt", sep = "\t", row.names = FALSE)
saveRDS(dane_przykladowe, "dane_przykladowe.rds")

# Wczytywanie danych z pliku CSV (format amerykański/brytyjski)
dane_csv <- read.csv("dane_przykladowe.csv", 
                     header = TRUE,
                     sep = ",",
                     dec = ".",
                     stringsAsFactors = FALSE)
print(dane_csv)

# Utworzenie przykładowych danych do zapisu w formacie europejskim
dane_europejskie <- data.frame(
  ID = 1:5,
  Imie = c("Anna", "Jan", "Maria", "Piotr", "Ewa"),
  Wiek = c(28, 35, 42, 23, 31),
  Wyniki = c(78.5, 92.3, 85.7, 68.9, 76.2)
)
print(dane_europejskie)

# Zapisanie danych w formacie europejskim (średnik jako separator, przecinek jako separator dziesiętny)
write.csv2(dane_europejskie, "dane_europejskie.csv", row.names = FALSE)
print("Dane zapisane w formacie europejskim (średnik jako separator, przecinek jako separator dziesiętny)")

# Wczytywanie danych z pliku CSV (format europejski)
dane_csv_eu <- read.csv2("dane_europejskie.csv", header = TRUE, sep = ";", dec = ",")

# Wczytywanie danych z pliku TXT z separatorem tab
dane_txt <- read.delim("dane_przykladowe.txt", 
                       header = TRUE,
                       sep = "\t")
print(dane_txt)

# Wczytywanie danych w formacie RDS (natywny format R)
dane_rds <- readRDS("dane_przykladowe.rds")
print(dane_rds)

# Przykład wczytywania danych z Excela (wymagany pakiet)
library(readxl)
dane_excel <- read_excel("dane.xlsx", sheet = 1, col_names = FALSE)
print(dane_excel)

# Przykład wczytywania danych z internetu
url1<-'https://github.com/prasertcbs/basic-dataset/blob/master/spotify_top_charts/spotify_th_daily.csv'
url2<-'https://raw.githubusercontent.com/prasertcbs/basic-dataset/refs/heads/master/spotify_top_charts/spotify_th_daily.csv'

dane_url1<-read.csv(url1)
head(dane_url1)
dane_url2<-read.csv(url2)
head(dane_url2)

# ----- 2. CZYSZCZENIE I PRZEKSZTAŁCANIE TYPÓW DANYCH -----

# Tworzenie przykładowych danych z różnymi typami
dane_rozne_typy <- data.frame(
  ID = c(1, 2, 3, 4, 5),
  Wiek = c(25, 42, 18, 65, 37),
  Wzrost = c(175.5, 182.3, 168.7, 179.0, 171.2),
  Data_urodzenia = c("1998-05-12", "1981-11-23", "2005-02-08", "1958-07-30", "1986-09-15"),
  Grupa_krwi = c("A+", "O-", "B+", "AB+", "A-"),
  Aktywny = c(TRUE, FALSE, TRUE, FALSE, TRUE),
  stringsAsFactors = FALSE
)
print(dane_rozne_typy)

# Sprawdzanie typów danych
print("Sprawdzanie typów danych:")
str(dane_rozne_typy)

# Konwersja daty z tekstu na format Date
dane_rozne_typy$Data_urodzenia <- as.Date(dane_rozne_typy$Data_urodzenia)
print(dane_rozne_typy$Data_urodzenia)
print(class(dane_rozne_typy$Data_urodzenia))

# Tworzenie grupy wiekowej na podstawie wieku (konwersja liczby na faktor)
dane_rozne_typy$Grupa_wiekowa <- cut(dane_rozne_typy$Wiek,
                                     breaks = c(0, 18, 30, 50, 100),
                                     labels = c("Niepełnoletni", "Młody dorosły", "Dorosły", "Senior"))
print(dane_rozne_typy$Grupa_wiekowa)
print(class(dane_rozne_typy$Grupa_wiekowa))

# Konwersja wartości logicznych na typ numeryczny
dane_rozne_typy$Aktywny_num <- as.numeric(dane_rozne_typy$Aktywny)
print(cbind(dane_rozne_typy$Aktywny, dane_rozne_typy$Aktywny_num))

# Konwersja kolumny z grupą krwi na faktor
dane_rozne_typy$Grupa_krwi <- factor(dane_rozne_typy$Grupa_krwi)
print(levels(dane_rozne_typy$Grupa_krwi))

# Dodanie brakujących wartości do danych dla demonstracji
dane_z_brakami <- dane_rozne_typy
dane_z_brakami$Wiek[2] <- NA
dane_z_brakami$Wzrost[4] <- NA
dane_z_brakami$Grupa_krwi[1] <- NA
dane_z_brakami$Data_urodzenia[3] <- NA
print(dane_z_brakami)

# ----- 3. ZARZĄDZANIE BRAKUJĄCYMI DANYMI -----

# Identyfikacja brakujących danych
print(is.na(dane_z_brakami$Wiek))

# Zliczanie brakujących wartości w kolumnie
na_counts <- sum(is.na(dane_z_brakami$Wiek))
print(na_counts)

# ZLiczanie konkretnych wierszy
complete_rows <- sum(complete.cases(dane_z_brakami))
print(complete_rows)

# Usuwanie wierszy z brakującymi wartościami
dane_bez_na <- na.omit(dane_z_brakami)
print(dane_bez_na)

# Usuwanie wierszy z brakującymi wartościami tylko w konkretnej kolumnie
dane_bez_na_wiek <- dane_z_brakami[!is.na(dane_z_brakami$Wiek), ]
print(dane_bez_na_wiek)

# Imputacja brakujących wartości - zastępowanie średnią
dane_imputowane <- dane_z_brakami
dane_imputowane$Wzrost[is.na(dane_imputowane$Wzrost)] <- mean(dane_imputowane$Wzrost, na.rm = TRUE)
print(dane_imputowane$Wzrost)

# Imputacja brakujących wartości - zastępowanie medianą
dane_imputowane$Wiek[is.na(dane_imputowane$Wiek)] <- median(dane_imputowane$Wiek, na.rm = TRUE)
print(dane_imputowane$Wiek)

# Imputacja brakujących wartości w zmiennych kategorycznych najczęstszą wartością
najczestsza_grupa_krwi <- names(sort(table(dane_z_brakami$Grupa_krwi), decreasing = TRUE))[1]
dane_imputowane$Grupa_krwi[is.na(dane_imputowane$Grupa_krwi)] <- najczestsza_grupa_krwi
print(dane_imputowane$Grupa_krwi)

# ----- 4. WPROWADZENIE DO PAKIETÓW TIDYVERSE -----

# Instalacja i ładowanie pakietów
#Załadowanie pakietów tidyverse (wykonaj te linie jeśli potrzebujesz je zainstalować)
# install.packages("tidyverse")  # Odkomentuj przy pierwszej instalacji
library(tidyverse)  # Załaduj cały ekosystem tidyverse
# Alternatywnie można ładować pojedyncze pakiety:
# library(readr)    # do wczytywania danych
# library(tidyr)    # do przekształcania danych
# library(stringr)  # do operacji na tekście
# library(tibble)   # nowoczesne ramki danych
# library(forcats)  # praca z faktorami

# ----- 4.1 READR - SZYBSZE WCZYTYWANIE DUŻYCH DANYCH ----

# Załadowanie pakietu readr
library(readr)

# URL do bezpośredniego dostępu do surowych danych (raw)
url <- 'https://raw.githubusercontent.com/prasertcbs/basic-dataset/master/spotify_top_charts/spotify_th_daily.csv'

# Wczytanie danych za pomocą readr
dane_spotify <- read_csv(url)

# Wyświetlenie pierwszych kilku wierszy danych
head(dane_spotify)

# ----- 4.2 TIBBLE - ULEPSZONA RAMKA DANYCH -----

# Tworzenie przykładowych danych
dane_przykladowe_tibble <- data.frame(
  ID = 1:8,
  Imie = c("Anna", "Jan", "Maria", "Piotr", "Ewa", "Tomasz", "Kasia", "Michał"),
  Wiek = c(28, 35, 42, 23, 31, 45, 29, 38),
  Grupa = c("A", "B", "A", "B", "A", "B", "A", "B"),
  Wynik = c(78, 92, 85, 67, 76, 89, 81, 94)
)
print(dane_przykladowe_tibble)

#W tidyverse używalibyśmy struktury tibble zamiast data.frame
dane_tibble <- tibble(
  ID = 1:8,
  Imie = c("Anna", "Jan", "Maria", "Piotr", "Ewa", "Tomasz", "Kasia", "Michał"),
  Wiek = c(28, 35, 42, 23, 31, 45, 29, 38),
  Grupa = c("A", "B", "A", "B", "A", "B", "A", "B"),
  Wynik = c(78, 92, 85, 67, 76, 89, 81, 94)
)
print(dane_tibble)

#Przetworzenie istniejącej ramki danych na tibble
dane_tibble <- as_tibble(dane_przykladowe)
print(dane_tibble)

#Zalety tibble nad klasyczną ramką danych:
#- Lepszy wydruk w konsoli - pokazuje tylko tyle wierszy, ile zmieści się na ekranie
#- Pokazuje typ danych dla każdej kolumny
#- Nie zmienia automatycznie stringów na faktory
#- Pozwala na użycie niestandardowych nazw kolumn
#- Lepiej zachowuje się w pipelinie (operatorze %>%)

# ----- 4.3 TIDYR - PORZĄDKOWANIE DANYCH -----

# Tworzenie przykładowych danych w formacie szerokim
dane_szerokie <- data.frame(
  ID = 1:4,
  Pacjent = c("Adam", "Barbara", "Celina", "Dariusz"),
  Pomiar_2021 = c(125, 112, 141, 135),
  Pomiar_2022 = c(130, 118, 137, 132),
  Pomiar_2023 = c(128, 115, 133, 129)
)
print(dane_szerokie)

# Przekształcenie danych z formatu szerokiego na długi (pivot_longer)
dane_dlugie <- dane_szerokie %>%
  pivot_longer(
    cols = starts_with("Pomiar"),  # kolumny do przekształcenia
    names_to = "Rok",              # nazwa nowej kolumny dla nazw
    values_to = "Wartosc",         # nazwa nowej kolumny dla wartości
    names_prefix = "Pomiar_"       # prefiks do usunięcia z nazw
  )
print(dane_dlugie)

# Przekształcenie danych z formatu długiego na szeroki (pivot_wider)
dane_szerokie_nowe <- dane_dlugie %>%
  pivot_wider(
    names_from = Rok,         # kolumna z której weźmiemy nazwy nowych kolumn
    values_from = Wartosc,    # kolumna z której weźmiemy wartości
    names_prefix = "Wynik_"   # prefiks do dodania do nazw kolumn
  )
print(dane_szerokie_nowe)

# Inne przydatne funkcje tidyr:

# 1. separate() - rozdzielanie kolumny na wiele kolumn:
# Przykład danych z datą w jednej kolumnie
dane_daty <- data.frame(
  ID = 1:3,
  Data = c("2023-01-15", "2023-02-20", "2023-03-25")
)
print(dane_daty)

# Rozdzielenie kolumny Data na Rok, Miesiac, Dzien
dane_rozdzielone <- dane_daty %>%
  separate(Data, into = c("Rok", "Miesiac", "Dzien"), sep = "-")
print(dane_rozdzielone)

# 2. unite() - łączenie wielu kolumn w jedną:
# Przykład danych z oddzielnymi kolumnami
dane_rozdzielone_przyklad <- data.frame(
  ID = 1:3,
  Rok = c("2023", "2023", "2023"),
  Miesiac = c("01", "02", "03"),
  Dzien = c("15", "20", "25")
)
print(dane_rozdzielone_przyklad)

# Połączenie kolumn Rok, Miesiac, Dzien w Data
dane_polaczone <- dane_rozdzielone_przyklad %>%
  unite("Data", Rok, Miesiac, Dzien, sep = "-")
print(dane_polaczone)

# 3. fill() - wypełnianie brakujących wartości:
dane_z_brakami_fill <- data.frame(
  Grupa = c("A", NA, NA, "B", NA, "C"),
  Wartosc = c(10, 12, 15, 20, 22, 30)
)
print(dane_z_brakami_fill)

# Wypełnienie brakujących wartości w kolumnie Grupa
dane_wypelnione <- dane_z_brakami_fill %>%
  fill(Grupa, .direction = "down")
print(dane_wypelnione)

# ----- 4.4 STRINGR - OPERACJE NA TEKŚCIE -----

# Tworzenie przykładowych danych sekwencji DNA/RNA
sekwencje <- data.frame(
  ID = c("SEQ1", "SEQ2", "SEQ3", "SEQ4", "SEQ5"),
  Typ = c("DNA", "RNA", "DNA", "RNA", "DNA"),
  Sekwencja = c(
    "ATGCGATCGATCGATCGTAGCTAGC",
    "AUGGCUAGCUAGCUACGUACGUACG",
    "ATGCGCATGCGTAGCGCTAGCTAGATCG",
    "AUGGCAUGCAUGCGCUGCUGCUGCGU",
    "ATGCGTAGCTAGCTAGCATCGATCGTAGC"
  ),
  stringsAsFactors = FALSE
)
print(sekwencje)

# Podstawowe operacje stringr:

# 1. str_count() - zliczanie wystąpień wzorca:
# Zliczanie wystąpień motywu 'ATG' w każdej sekwencji
str_count(sekwencje$Sekwencja, "ATG")

# 2. str_replace_all() - zastępowanie wszystkich wystąpień wzorca:
# Zamiana U na T (konwersja RNA na DNA)
str_replace_all(sekwencje$Sekwencja, "U", "T")
sekwencje_dna <- sekwencje$Sekwencja
sekwencje_dna[sekwencje$Typ == "RNA"] <- gsub("U", "T", sekwencje$Sekwencja[sekwencje$Typ == "RNA"])
print(sekwencje_dna)

# 3. str_sub() - wyodrębnianie podciągów:
# Wyodrębnianie pierwszych 10 nukleotydów z każdej sekwencji
str_sub(sekwencje$Sekwencja, 1, 10)
pierwsze_10 <- substring(sekwencje$Sekwencja, 1, 10)
print(pierwsze_10)

# Wyodrębnianie ostatnich 5 nukleotydów z każdej sekwencji
str_sub(sekwencje$Sekwencja, -5, -1)  # Indeksy ujemne licząc od końca
ostatnie_5 <- substring(sekwencje$Sekwencja, 
                        nchar(sekwencje$Sekwencja) - 4, 
                        nchar(sekwencje$Sekwencja))
print(ostatnie_5)

# 4. str_detect() - wykrywanie wzorca:
# Sprawdzenie które sekwencje zawierają motyw 'GAG'
str_detect(sekwencje$Sekwencja, "GAG")

# 5. str_length() - długość ciągu:
# Obliczenie długości każdej sekwencji
str_length(sekwencje$Sekwencja)
dlugosci <- nchar(sekwencje$Sekwencja)
print(dlugosci)

# 6. str_to_upper() i str_to_lower() - zmiana wielkości liter:
# Konwersja sekwencji na wielkie litery
str_to_upper(sekwencje$Sekwencja[1:2])
print(toupper(sekwencje$Sekwencja[1:2]))

# ----- 4.5 FORCATS - PRACA Z FAKTORAMI -----
# Pakiet forcats ułatwia pracę z faktorami (zmiennymi kategorycznymi).

# Tworzenie przykładowych danych z faktorami
dane_diagnozy <- data.frame(
  Pacjent = paste0("P", 1:12),
  Diagnoza = factor(c("Grypa", "Przeziębienie", "COVID-19", "Grypa", 
                      "Przeziębienie", "Grypa", "COVID-19", "Angina", 
                      "Przeziębienie", "Angina", "COVID-19", "Grypa")),
  Oddział = factor(c("Pediatria", "Interna", "Zakaźny", "Interna", 
                     "Pediatria", "Interna", "Zakaźny", "Pediatria", 
                     "Interna", "Pediatria", "Zakaźny", "Interna"))
)
print(dane_diagnozy)

# Zastosowanie funkcji forcats:

# 1. fct_infreq() - sortowanie faktorów według częstości:
# Diagnoza posortowana według częstości
dane_diagnozy$Diagnoza_freq <- fct_infreq(dane_diagnozy$Diagnoza)
levels(dane_diagnozy$Diagnoza_freq)

# 2. fct_relevel() - ręczne ustalanie kolejności poziomów:
# Ustalanie Grypy jako pierwszego poziomu
dane_diagnozy$Diagnoza_rel <- fct_relevel(dane_diagnozy$Diagnoza, "Grypa")
levels(dane_diagnozy$Diagnoza_rel)

# 3. fct_recode() - zmiana nazw poziomów:
# Zmiana nazw poziomów
dane_diagnozy$Diagnoza_renamed <- fct_recode(dane_diagnozy$Diagnoza,
                                             "Influenza" = "Grypa",
                                             "CommonCold" = "Przeziębienie",
                                             "COVID" = "COVID-19",
                                             "Tonsillitis" = "Angina"
)
levels(dane_diagnozy$Diagnoza_renamed)