#Stwórz funkcję klasyfikuj_probe(), która przyjmuje dwa parametry:
#stezenie_dna (ilość DNA w ng/µL)
#jakosc_dna (ocena integralności DNA w skali 1-10)
#Funkcja powinna zwracać klasyfikację próbki zgodnie z następującymi kryteriami:
#Jeśli stezenie_dna > 50 ng/µL i jakosc_dna > 7:
#Wypisz "Próbka wysokiej jakości - nadaje się do sekwencjonowania"
#Jeśli stezenie_dna między 20 a 50 ng/µL i jakosc_dna między 5 a 7:
#Wypisz "Próbka średniej jakości - wymaga optymalizacji"
#Jeśli stezenie_dna < 20 ng/µL i jakosc_dna < 5:
#Wypisz "Próbka niskiej jakości - nie nadaje się do dalszych badań"
#We wszystkich pozostałych przypadkach:
#Wypisz "Próbka wymaga ponownej weryfikacji"

klasyfikuj_probe <- function(stezenie_dna, jakosc_dna = 1:10){
  if (stezenie_dna > 50 & jakosc_dna > 7){
    return("Próbka wysokiej jakości - nadaje się do sekwencjonowania")
  }
  else if (stezenie_dna >= 20 & stezenie_dna <= 50 & jakosc_dna >= 5 & jakosc_dna <= 7) {
    return("Próbka średniej jakości - wymaga optymalizacji")
  }
  else if (stezenie_dna < 20 & jakosc_dna < 5){
    return("Próbka niskiej jakości - nie nadaje się do dalszych badań")
  }
  else{
    return("Próbka wymaga ponownej weryfikacji")
  }
}
#Test
print(klasyfikuj_probe(60, 8)) 
print(klasyfikuj_probe(35, 6)) 
print(klasyfikuj_probe(15, 4)) 
print(klasyfikuj_probe(80, 3)) 
