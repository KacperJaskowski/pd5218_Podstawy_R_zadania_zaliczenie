# Zapoznanie się z podstawowymi operacjami na obiektach GenomicRanges. A następnie:
# Zainstaluj i załaduj pakiet GenomicRanges
library(GenomicRanges)

# Stwórz prosty obiekt GRanges z danymi o kilku genach:
# Utwórz zbiór zawierający 5-6 genów z określeniem ich pozycji (start, end)
# Umieść je na różnych chromosomach (seqnames)
# Określ nić DNA dla każdego genu (strand: '+' lub '-')
# Dodaj informacje o nazwie genu (gene_name) i poziomie ekspresji (expression)
geny_gr <- GRanges(
  seqnames = c("chr1", "chr1", "chr2", "chr3", "chrX"),
  ranges = IRanges(
    start = c(1000, 5000, 2000, 8000, 15000), 
    end = c(1500, 6200, 3500, 8800, 15300)
  ),
  strand = c("+", "-", "+", "-", "+"),
  gene_name = c("BRCA1", "TP53", "KRAS", "EGFR", "PTEN"), 
  expression = c(12.5, 8.4, 45.1, 3.2, 102.7)              
)
#Przeprowadź podstawowe operacje na utworzonym obiekcie GRanges:
# Wyświetl utworzony obiekt
print(geny_gr)

# Sprawdź długość regionów używając funkcji width()
dlugosci <- width(geny_gr)
print(dlugosci)

# Wyodrębnij regiony z konkretnego chromosomu za pomocą funkcji subset()
geny_chr1 <- subset(geny_gr, seqnames == "chr1")
print(geny_chr1)

# Policz liczbę regionów dla każdego chromosomu używając funkcji table()
liczba_na_chromosom <- table(seqnames(geny_gr))
print(liczba_na_chromosom)
