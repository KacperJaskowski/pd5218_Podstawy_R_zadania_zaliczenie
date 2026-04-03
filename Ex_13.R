# Napisz skrypt, który symuluje wzrost populacji bakterii z następującymi założeniami:
# Początkowa liczba bakterii wynosi 100
# Każda bakteria rozdziela się co godzinę, podwajając populację
# Symulacja trwa maksymalnie 10 godzin
# Zatrzymaj symulację, jeśli populacja przekroczy 100 000 bakterii
# Dla każdej godziny wypisz:
# Aktualną godzinę (np. “Godzina:1”)
# Liczbę bakterii (np. “Liczba bakterii:200”)
# Informację o podwojeniu populacji (np. “Wzrost o 100 bakterii od poprzedniej godziny”)
# Na koniec symulacji wyświetl podsumowanie:
# Całkowity czas trwania symulacji (w godzinach)
# Końcową liczbę bakterii
# Średni wzrost populacji na godzinę
# Skrypt powinien wykorzystywać pętlę i instrukcje warunkowe do kontroli wzrostu populacji.



populacja_poczatkowa <- 100
populacja <- populacja_poczatkowa
limit_godzin <- 10
limit_bakterii <- 100000

for (godzina in 1:limit_godzin) {
  
  poprzednia_populacja <- populacja
  populacja <- populacja * 2
  wzrost <- populacja - poprzednia_populacja
  

  print(paste("Godzina:", godzina))
  print(paste("Liczba bakterii:", populacja))
  print(paste("Wzrost o", wzrost, "bakterii od poprzedniej godziny"))
  print("- - - - -")

  if (populacja > limit_bakterii) {
    print("Populacja przekroczyła 100 000!")
    break 
  }
}


calkowity_czas <- godzina 
koncowa_populacja <- populacja

sredni_wzrost <- (koncowa_populacja - populacja_poczatkowa) / calkowity_czas


print(paste("Całkowity czas trwania symulacji:", calkowity_czas, "godzin"))
print(paste("Końcowa liczba bakterii:", koncowa_populacja))
print(paste("Średni wzrost populacji na godzinę:", sredni_wzrost, "bakterii"))