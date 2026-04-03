library(tidyverse)

sekwencje <- read.delim("C:/Users/kacpe/Downloads/sekwencje.txt", 
                        header = TRUE, 
                        sep = "\t", 
                        stringsAsFactors = FALSE)
head(sekwencje)

#Policz liczbę wystąpień motywu 'ATG' w każdej sekwencji DNA
sekwencje$Liczba_ATG <- str_count(sekwencje$Sekwencja, "ATG")
print(sekwencje[, c("ID", "Typ", "Liczba_ATG")])

#Zamień wszystkie sekwencje RNA (zawierające U) na DNA (U na T)
sekwencje$Sekwencje_DNA <- str_replace_all(sekwencje$Sekwencja, "U", "T")
print(sekwencje[, c("ID", "Typ", "Sekwencja")])

#Wyodrębnij pierwsze 10 nukleotydów z każdej sekwencji
sekwencje$Pierwsze_10_Nukleotydow <- str_sub(sekwencje$Sekwencja, 1, 10)
print(sekwencje[, c("ID", "Pierwsze_10_Nukleotydow")])

#Wykryj, które sekwencje zawierają motyw 'GAG'
sekwencje$Zawiera_GAG <- str_detect(sekwencje$Sekwencja, "GAG")
print(sekwencje[, c("ID", "Sekwencja", "Zawiera_GAG")])

View(sekwencje)

#Stwórz nową kolumnę Sekwencja_rev, która będzie zawierać:

#Dla sekwencji DNA: zamianę A↔T i G↔C (zwróć uwagę na wielkość liter np. “A”=”t”)
dna_komplementarna <- sekwencje$Sekwencja %>%
  str_replace_all("A", "t") %>%
  str_replace_all("T", "a") %>%
  str_replace_all("C", "g") %>%
  str_replace_all("G", "c") %>%
  str_to_upper() 
#Gdybyśmy użyli instrukcji str_replace_all("A", "T") a chwilę później str_replace_all("T", "A"), 
# R zamieniłby nowo utworzone litery "T" z powrotem w "A".

#Dla sekwencji RNA: zamianę A↔U i G↔C
rna_komplementarna <- sekwencje$Sekwencja %>%
  str_replace_all("A", "u") %>%
  str_replace_all("U", "a") %>%
  str_replace_all("C", "g") %>%
  str_replace_all("G", "c") %>%
  str_to_upper()

sekwencje$Sekwencja_rev <- ifelse(
  sekwencje$Typ == "DNA", 
  dna_komplementarna, 
  rna_komplementarna
)

print(sekwencje[, c("ID", "Typ", "Sekwencja", "Sekwencja_rev")])

#Utwórz tabelę podsumowującą zawierającą:
  #ID sekwencji
  #Pierwsze 10 nukleotydów
  #Ostatnie 5 nukleotydów
  #Informację czy sekwencja zawiera motyw 'GAG' (PRAWDA/FAŁSZ)
tabela_podsumowujaca <- sekwencje %>%
  mutate(Ostatnie_5_Nukleotydow = str_sub(Sekwencja, start = -5, end = -1)) %>%
  select(ID, Pierwsze_10_Nukleotydow, Ostatnie_5_Nukleotydow, Zawiera_GAG)

print(tabela_podsumowujaca)
