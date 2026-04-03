library(dplyr)

pre_data <- read.csv("C:/Users/kacpe/Downloads/rna_seq_data.csv", 
                 header = TRUE, 
                 sep = ",", 
                 dec = ".", 
                 na.strings = c("", "NA"),
                 stringsAsFactors = FALSE)

head(pre_data)


data <- pre_data %>%
  #Wybierz geny, które mają P_value mniejsze niż 0.05
  #Z tych genów wybierz te, które mają Sample_Quality przypisany jako "high"
  filter(P_value < 0.05, Sample_Quality == "high") %>%
  #Z przefiltrowanych danych wybierz kolumny: Gene_Symbol, Expression_Level, Log2FC i Gene_Type
  select(Gene_Symbol, Expression_Level, Log2FC, Gene_Type) %>%
  #Pogrupuj dane wyjściowe według Gene_Type
  group_by(Gene_Type) %>%
  #Oblicz średnią wartość Expression_Level dla każdego typu genów
  #Dodaj kolumnę zliczającą liczbę genów w każdej grupie
  summarise(
    mean_ekspression = mean(Expression_Level, na.rm = TRUE), 
    num_of_genes = n() 
  ) %>%
  #Posortuj otrzymane wyniki malejąco według średniej ekspresji
  arrange(desc(mean_ekspression))

View(data)

full_data <- pre_data %>% #razem z Gene_Symbol, Expression_Level, Log2FC, Gene_Type
  filter(P_value < 0.05, Sample_Quality == "high") %>%
  select(Gene_Symbol, Expression_Level, Log2FC, Gene_Type) %>%
  group_by(Gene_Type) %>%
  mutate(
    mean_ekspression = mean(Expression_Level, na.rm = TRUE),
    num_of_genes = n()
  ) %>%
  arrange(desc(mean_ekspression))

View(full_data)
