# Tworzenie przykładowej macierzy
gene_expression <- matrix(
  rnorm(20, mean=10, sd=2),
  nrow = 4,  # 4 geny
  ncol = 5,  # 5 próbek
  dimnames = list(
	c("Gen_A", "Gen_B", "Gen_C", "Gen_D"),
	c("Próbka_1", "Próbka_2", "Próbka_3", "Próbka_4", "Próbka_5")
  )
)
print(gene_expression)

#Oblicz średnią ekspresję dla każdego genu (wiersze)
srednia_ekspresja <- apply(gene_expression, 1, mean)
print(srednia_ekspresja)

#Oblicz odchylenie standardowe dla każdej próbki (kolumny)
odchylenie_standardowe <- apply(gene_expression, 2, sd)
print(odchylenie_standardowe)

#Znajdź wartość maksymalną w każdym wierszu
max_wiersze <- apply(gene_expression, 1, max)
print(max_wiersze)

#Oblicz ile wartości w każdej próbce przekracza 10
wartosci_powyzej_10 <- apply(gene_expression, 2, function(x) sum(x > 10))
print(wartosci_powyzej_10)
