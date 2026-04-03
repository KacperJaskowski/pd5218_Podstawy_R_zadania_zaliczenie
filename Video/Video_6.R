# ----- PRAKTYCZNE ZASTOSOWANIE PAKIETU DPLYR -----

# Instalacja i ładowanie pakietu dplyr
# install.packages("dplyr")  # Odkomentuj, jeśli pakiet nie jest zainstalowany
library(dplyr)

# ----- 1. PRZYGOTOWANIE PRZYKŁADOWYCH DANYCH -----

# Tworzenie przykładowej ramki danych z wynikami ekspresji genów
ekspresja_genow <- data.frame(
  Gene_ID = paste0("GENE", 1:20),
  Gene_Symbol = c("TP53", "BRCA1", "EGFR", "TNF", "IL6", "KRAS", "PTEN", "MYC", 
                  "HIF1A", "VEGFA", "STAT3", "GAPDH", "ACTB", "CDK4", "MDM2", 
                  "BCL2", "BAX", "CASP3", "NF1", "APC"),
  Expression_Level = c(245, 187, 432, 321, 198, 267, 145, 543, 376, 289, 
                       214, 678, 532, 156, 298, 187, 243, 175, 312, 265),
  Log2FC = c(2.4, -1.8, 3.2, 1.5, -0.8, 2.9, -2.1, 4.2, 1.7, 0.9, 
             -0.3, 0.1, 0.2, -1.5, 2.2, -1.1, 1.3, -0.7, 1.8, -2.5),
  P_value = c(0.001, 0.023, 0.005, 0.018, 0.042, 0.003, 0.039, 0.001, 0.027, 0.036,
              0.067, 0.134, 0.089, 0.022, 0.008, 0.055, 0.029, 0.071, 0.015, 0.047),
  Adjusted_P_value = c(0.005, 0.048, 0.015, 0.039, 0.078, 0.012, 0.076, 0.005, 0.054, 0.072,
                       0.115, 0.213, 0.148, 0.044, 0.024, 0.097, 0.058, 0.124, 0.034, 0.086),
  Gene_Type = c("protein_coding", "protein_coding", "protein_coding", "protein_coding", "protein_coding",
                "oncogene", "tumor_suppressor", "oncogene", "transcription_factor", "growth_factor",
                "transcription_factor", "housekeeping", "housekeeping", "protein_coding", "protein_coding",
                "apoptosis", "apoptosis", "apoptosis", "tumor_suppressor", "tumor_suppressor"),
  Chromosome = c("17p13.1", "17q21.31", "7p11.2", "6p21.33", "7p15.3", "12p12.1", "10q23.31", "8q24.21",
                 "14q23.2", "6p21.1", "17q21.2", "12p13.31", "7p22.1", "12q14.1", "12q15",
                 "18q21.33", "19q13.33", "4q35.1", "17q11.2", "5q22.2"),
  Sample_Group = c(rep("Treatment", 10), rep("Control", 10)),
  Experiment_Date = c(rep("2023-05-15", 5), rep("2023-05-16", 5), rep("2023-05-17", 5), rep("2023-05-18", 5))
)

# Zapisanie danych do pliku CSV dla późniejszego użycia
write.csv(ekspresja_genow, "ekspresja_genow.csv", row.names = FALSE)

# Załadowanie danych z pliku CSV (symulacja wczytywania danych z zewnętrznego źródła)
dane <- read.csv("ekspresja_genow.csv")

# Przykładowe dane ekspresji genów:
head(dane)

# ----- 2. OPERATOR POTOKU %>% (PIPE OPERATOR) -----

# Tradycyjne podejście (zagnieżdżone funkcje):
wynik <- summarise(group_by(filter(dane, Log2FC > 0), Gene_Type), srednia_ekspresja = mean(Expression_Level))

# Podejście z operatorem potoku:
wynik2 <- dane %>%
  filter(Log2FC > 0) %>%
  group_by(Gene_Type) %>%
  summarise(srednia_ekspresja = mean(Expression_Level))

# ----- 3. FUNKCJA filter() -----

# Filtrowanie wierszy spełniających określone warunki

# Przykład 1: Proste filtrowanie według jednego warunku
# Geny z dodatnim Log2FC (zwiększona ekspresja):
geny_up <- dane %>% filter(Log2FC > 0)
head(geny_up)

# Przykład 2: Filtrowanie z wieloma warunkami za pomocą operatorów logicznych
# Geny z dodatnim Log2FC i statystycznie istotną zmianą (p < 0.05):
geny_up_significant <- dane %>% filter(Log2FC > 0 & Adjusted_P_value < 0.05)
geny_up_significant

# Przykład 3: Filtrowanie z warunkiem "lub"
# Geny typu 'protein_coding' lub 'oncogene':
geny_select_types <- dane %>% filter(Gene_Type == "protein_coding" | Gene_Type == "oncogene")
geny_select_types

# Przykład 4: Filtrowanie na podstawie przynależności do zbioru
# Geny znajdujące się na wybranych chromosomach:
wybrane_chromosomy <- c("17p13.1", "12p12.1", "8q24.21")
geny_wybrane_chr <- dane %>% filter(Chromosome %in% wybrane_chromosomy)
geny_wybrane_chr

# ----- 4. FUNKCJA select() -----

# Wybieranie określonych kolumn

# Przykład 1: Wybór konkretnych kolumn
# Wybór podstawowych informacji o genach:
podstawowe_info <- dane %>% select(Gene_ID, Gene_Symbol, Expression_Level, Gene_Type)
head(podstawowe_info)

# Przykład 2: Wybór kolumn z wykluczeniem
# Wszystkie kolumny oprócz P_value i Adjusted_P_value:
bez_p_wartosci <- dane %>% select(-P_value, -Adjusted_P_value)
head(bez_p_wartosci)

# Przykład 3: Wybór kolumn według wzorca nazwy
# Kolumny zawierające 'Gene' w nazwie:
kolumny_gene <- dane %>% select(contains("Gene"))
head(kolumny_gene)

# Przykład 4: Wybór kolumn według zakresu
# Wybór kolumn od Gene_ID do Log2FC:
zakres_kolumn <- dane %>% select(Gene_ID:Log2FC)
head(zakres_kolumn)

# ----- 5. FUNKCJA mutate() -----

# Dodawanie nowych kolumn lub modyfikowanie istniejących

# Przykład 1: Dodanie nowej kolumny z obliczeniami na istniejących danych
# Dodanie kolumny z klasyfikacją ekspresji:
dane_z_klasyfikacja <- dane %>% 
  mutate(Ekspresja_Kategoria = case_when(
    Log2FC > 2 ~ "Wysoka",
    Log2FC > 0 & Log2FC <= 2 ~ "Umiarkowana",
    Log2FC < 0 & Log2FC >= -2 ~ "Obniżona",
    Log2FC < -2 ~ "Niska",
    TRUE ~ "Niezmieniona"
  ))
head(dane_z_klasyfikacja %>% select(Gene_Symbol, Log2FC, Ekspresja_Kategoria))

# Przykład 2: Przekształcenie istniejącej kolumny
# Zamiana wartości ekspresji na znormalizowaną (Z-score):
dane_znormalizowane <- dane %>%
  mutate(Expression_Z_Score = (Expression_Level - mean(Expression_Level)) / sd(Expression_Level))
head(dane_znormalizowane %>% select(Gene_Symbol, Expression_Level, Expression_Z_Score))

# ----- 6. FUNKCJE group_by() i summarise() -----

# Grupowanie danych i obliczanie statystyk dla grup

# Przykład 1: Grupowanie według jednej zmiennej i obliczanie podstawowych statystyk
# Średnia ekspresja dla każdego typu genu:
ekspresja_wg_typu <- dane %>%
  group_by(Gene_Type) %>%
  summarise(
    Srednia_Ekspresja = mean(Expression_Level),
    SD_Ekspresja = sd(Expression_Level),
    Liczba_Genow = n()
  )
ekspresja_wg_typu

# Przykład 2: Grupowanie według wielu zmiennych
# Analiza ekspresji według typu genu i grupy próbek:
ekspresja_wg_typu_i_grupy <- dane %>%
  group_by(Gene_Type, Sample_Group) %>%
  summarise(
    Srednia_Ekspresja = mean(Expression_Level),
    Sredni_Log2FC = mean(Log2FC),
    Liczba_Genow = n()
  )
ekspresja_wg_typu_i_grupy

# Przykład 3: Grupowanie z filtrowaniem
# Analiza tylko istotnych statystycznie genów (p < 0.05):
istotne_geny_wg_typu <- dane %>%
  filter(Adjusted_P_value < 0.05) %>%
  group_by(Gene_Type) %>%
  summarise(
    Srednia_Ekspresja = mean(Expression_Level),
    Min_Log2FC = min(Log2FC),
    Max_Log2FC = max(Log2FC),
    Liczba_Genow = n()
  )
istotne_geny_wg_typu

# ----- 7. FUNKCJA arrange() -----

# Sortowanie danych

# Przykład 1: Sortowanie rosnąco według jednej kolumny
# Sortowanie genów według poziomu ekspresji (rosnąco):
geny_wg_ekspresji <- dane %>%
  arrange(Expression_Level)
head(geny_wg_ekspresji %>% select(Gene_Symbol, Expression_Level))

# Przykład 2: Sortowanie malejąco
# Sortowanie genów według poziomu ekspresji (malejąco):
geny_wg_ekspresji_malejaco <- dane %>%
  arrange(desc(Expression_Level))
head(geny_wg_ekspresji_malejaco %>% select(Gene_Symbol, Expression_Level))

# Przykład 3: Sortowanie według wielu kolumn
# Sortowanie genów według typu, a następnie według Log2FC:
geny_wg_typu_i_fc <- dane %>%
  arrange(Gene_Type, desc(Log2FC))
head(geny_wg_typu_i_fc %>% select(Gene_Symbol, Gene_Type, Log2FC))