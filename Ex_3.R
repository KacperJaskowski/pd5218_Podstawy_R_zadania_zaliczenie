bio_lista <- list(
  sekwencje_DNA = c("ATGCCTGAC", "GTCAGTCAG", "CTGATCGATGCTA"),
  gatunki = c("Homo sapiens", "Mus musculus", "Drosophila melanogaster"),
  ekspresja_genow = matrix(runif(9, 0, 100), nrow = 3),
  cechy_morfologiczne = data.frame(
	Gatunek = c("Homo sapiens", "Mus musculus", "Drosophila melanogaster"),
	Wysokość = c(170, 10, 0.1),
	Waga = c(70, 0.02, 0.0002)
  ),
  mutacje = list(Homo_sapiens = c("BRCA1", "BRCA2"), Mus_musculus = "p53")
)

#Wyświetl podstawowe informacje o liście
bio_lista
#Wyświetl nazwy gatunków zawarte w liście
bio_lista$gatunki
#Dodaj nową sekwencję DNA ("CGATGTAGCTA") do listy sekwencji.
bio_lista$sekwencje_DNA <- c(bio_lista$sekwencje_DNA, "CGATGTAGCTA")
bio_lista$sekwencje_DNA
#Zmień wartość ekspresji genu w pierwszym wierszu i pierwszej kolumnie macierzy na wartość 99.9
bio_lista$ekspresja_genow[1, 1] <- 99.9
bio_lista$ekspresja_genow
#Wylicz średnią ekspresję genów z macierzy ekspresji
srednia_ekspresja <- rowMeans(bio_lista$ekspresja_genow)
srednia_ekspresja
#Dodaj nowy gatunek do ramki danych cechy_morfologiczne (np. "Arabidopsis thaliana" z wysokością 0.3 i wagą 0.001)
nowy_organizm <- list("Arabidopsis thaliana", 0.3, 0.001)
bio_lista$cechy_morfologiczne <- rbind(bio_lista$cechy_morfologiczne, nowy_organizm)
bio_lista$cechy_morfologiczne
#Wyświetl informacje o mutacjach dla "Homo sapiens"
bio_lista$mutacje["Homo_sapiens"]
#Dodaj nową mutację dla "Mus musculus" (np. "Lmna")
bio_lista$mutacje[["Mus_musculus"]] <- c(bio_lista$mutacje[["Mus_musculus"]], "Lmna")
bio_lista$mutacje["Mus_musculus"]
