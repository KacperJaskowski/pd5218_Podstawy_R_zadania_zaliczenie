# ---- PROGRAMOWANIE OBIEKTOWE W R Z WYKORZYSTANIEM GenomicRanges ----

# BiocManager::install("GenomicRanges")

# Wczytanie biblioteki
library(GenomicRanges)

# ---- ĆWICZENIE 1: TWORZENIE I PRZEGLĄDANIE OBIEKTÓW GRanges ----

# 1. Stworzenie prostego obiektu GRanges
gr <- GRanges(
  seqnames = c("chr1", "chr2", "chr1", "chr3"),
  ranges = IRanges(start = c(1000, 2000, 3000, 4000), width = c(100, 200, 300, 400)),
  strand = c("+", "-", "*", "+"),
  score = c(5, 10, 3, 8),
  gene_id = c("gen1", "gen2", "gen3", "gen4")
)

# 2. Wyświetlenie obiektu
print(gr)

# 3. Badanie struktury obiektu
class(gr)  # Sprawdzenie klasy obiektu
is(gr)     # Sprawdzenie dziedziczenia klas

# 4. Dostęp do różnych części obiektu
seqnames(gr)  # Nazwy chromosomów
start(gr)     # Pozycje startowe
end(gr)       # Pozycje końcowe
width(gr)     # Szerokości regionów
strand(gr)    # Nici DNA
gr$score      # Dostęp do metadanych
mcols(gr)     # Wszystkie metadane

# ---- ĆWICZENIE 2: FILTROWANIE I MODYFIKACJA OBIEKTÓW GRanges ----

# 1. Filtrowanie regionów na podstawie chromosomu
gr_chr1 <- gr[seqnames(gr) == "chr1"]
print(gr_chr1)

# 2. Filtrowanie na podstawie metadanych
gr_high_score <- gr[gr$score > 5]
print(gr_high_score)

# 3. Modyfikacja pozycji
start(gr) <- start(gr) - 10  # Przesunięcie o 10 bp w lewo
print(gr)

# 4. Dodawanie nowych metadanych
gr$is_important <- c(TRUE, FALSE, TRUE, FALSE)
print(gr)

# ---- ĆWICZENIE 3: OPERACJE NA ZBIORACH REGIONÓW ----

# 1. Tworzenie drugiego zbioru regionów
gr2 <- GRanges(
  seqnames = c("chr1", "chr1", "chr2"),
  ranges = IRanges(start = c(900, 3100, 1900), width = c(200, 100, 300)),
  strand = c("+", "+", "-"),
  type = c("promoter", "enhancer", "silencer")
)
print(gr2)

# 2. Znajdowanie nakładających się regionów
overlaps <- findOverlaps(gr, gr2)
print(overlaps)

# 3. Wyświetlenie przecięć
hits <- findOverlaps(gr, gr2)
print(hits)
if (length(hits) > 0) {
  cat("Znaleziono", length(hits), "nakładających się regionów\n")
  
  # Dla każdego trafienia wyświetl informacje
  for (i in 1:length(hits)) {
    cat("Region", queryHits(hits)[i], "z gr nakłada się z regionem", subjectHits(hits)[i], "z gr2\n")
  }
}

# 4. Operacje zbiorowe
union_gr <- union(gr, gr2)  # Suma regionów
print(union_gr)
intersect_gr <- intersect(gr, gr2)  # Przecięcie regionów
print(intersect_gr)
setdiff_gr <- setdiff(gr, gr2)  # Różnica zbiorów
print(setdiff_gr)

# ---- ĆWICZENIE 4: OPERACJE STATYSTYCZNE NA REGIONACH ----

# 1. Całkowita długość regionów na każdym chromosomie
total_width <- tapply(width(gr), seqnames(gr), sum)
print(total_width)

# 2. Średni wynik (score) dla każdego chromosomu
mean_score <- tapply(gr$score, seqnames(gr), mean)
print(mean_score)

# 3. Liczba regionów na każdym chromosomie
region_count <- table(seqnames(gr))
print(region_count)