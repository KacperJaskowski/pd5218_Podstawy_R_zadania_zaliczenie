pacjenci_csv <- read.csv("C:/Users/kacpe/Downloads/pacjenci.csv",
   header = TRUE,       	
   sep = ",",          	
   dec = ".",          
   stringsAsFactors = FALSE,
   na.strings = c("NA", ""),
   encoding = "UTF-8"   	
)
pacjenci_csv
library(readxl)
geny_xlsx <- read_excel("C:/Users/kacpe/Downloads/geny.xlsx", sheet = 1)
geny_xlsx

sekwencje_txt <- read.table("C:/Users/kacpe/Downloads/sekwencje.txt",
               	header = TRUE,
               	sep = "\t")
sekwencje_txt

library(XML)
bialka_xml <- xmlParse("C:/Users/kacpe/Downloads/bialka.xml")
bialka_xml

url <- "https://raw.githubusercontent.com/jamovi/r-datasets/master/data/DNase.csv"
dane_GIT <- read.csv(url)

head(dane_GIT)


library(biomaRt)

library(biomaRt)
ensembl <- useMart("ensembl", dataset = "hsapiens_gene_ensembl")
geny <- c("MT-CO1")
MT_CO1 <- getBM(
  attributes = c(
    'ensembl_gene_id',    
    'hgnc_symbol',        
    'chromosome_name',     
    'start_position',      
    'end_position',        
    'gene_biotype'         
  ), 
  filters = 'hgnc_symbol', 
  values = geny, 
  mart = ensembl
)

print(MT_CO1)

#Dla danych z punktu A,B,C: (Sprawdź strukturę; Pokaż pierwsze 6 wierszy; Określ wymiary ramki danych)


str(pacjenci_csv)                     
print(head(pacjenci_csv, 6))          
cat("Wymiary: ", dim(pacjenci_csv), "\n") 


str(geny_xlsx)
print(head(geny_xlsx, 6))
cat("Wymiary: ", dim(geny_xlsx), "\n")


str(sekwencje_txt)
print(head(sekwencje_txt, 6))
cat("Wymiary: ", dim(sekwencje_txt), "\n")


#Dodaj nową kolumnę do danych z punktu A, B, C a następnie zapisz zmodyfikowane pliki w trzech formatach: CSV, RDS, oraz TXT (z separatorem tab)

pacjenci_csv$Status_Analizy <- "Zweryfikowano"
geny_xlsx$Identyfikator_Projektu <- paste0("PROJ_", 1:nrow(geny_xlsx))
sekwencje_txt$Dlugosc_Sprawdzona <- TRUE

write.csv(pacjenci_csv, "C:/Users/kacpe/Downloads/pacjenci_zmodyfikowane.csv", row.names = FALSE)
saveRDS(pacjenci_csv, "C:/Users/kacpe/Downloads/pacjenci_zmodyfikowane.rds")
write.table(pacjenci_csv, "C:/Users/kacpe/Downloads/pacjenci_zmodyfikowane.txt", sep = "\t", row.names = FALSE, quote = FALSE)

write.csv(geny_xlsx, "C:/Users/kacpe/Downloads/geny_zmodyfikowane.csv", row.names = FALSE)
saveRDS(geny_xlsx, "C:/Users/kacpe/Downloads/geny_zmodyfikowane.rds")
write.table(geny_xlsx, "C:/Users/kacpe/Downloads/geny_zmodyfikowane.txt", sep = "\t", row.names = FALSE, quote = FALSE)

write.csv(sekwencje_txt, "C:/Users/kacpe/Downloads/sekwencje_zmodyfikowane.csv", row.names = FALSE)
saveRDS(sekwencje_txt, "C:/Users/kacpe/Downloads/sekwencje_zmodyfikowane.rds")
write.table(sekwencje_txt, "C:/Users/kacpe/Downloads/sekwencje_zmodyfikowane.txt", sep = "\t", row.names = FALSE, quote = FALSE)