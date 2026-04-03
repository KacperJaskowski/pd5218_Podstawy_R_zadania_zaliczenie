A <- c(1, 4, 6, 8, 10)
B <- c(-1.7, 2.5, -3.5, 4.5, -5.5)
C <- c('ssDNA', 'dsDNA', 'RNA', 'Proteins', 'Lipids')
D <- c(TRUE, FALSE, FALSE, FALSE, TRUE)
# A i B (sumowanie; odejmowanie; mnożenie; dzielenie)
suma_wektorów <- A + B 
print(suma_wektorów)
roznica_wektorów <- A - B  
print(roznica_wektorów)     
iloczyn_wektorów <- A * B
print(iloczyn_wektorów)
iloraz_wektorów <- A / B    
print(iloraz_wektorów)

# C (policz znaki; 
# wyświetl trzeci element z wektora; 
# wyświetl pierwszy oraz czwarty element z wektora; 
# posortuj wektor; 
# odwróć kolejność elementów w wektorze)
nchar(C)
print(C[3])
print(C[c(1, 4)])
print(sort(C))
print(sort(C, decreasing = TRUE))
#C (przekształć wektor w typ ‘factor’, a następnie: 
# wyświetl poziomy faktora; 
# sprawdź liczbę poziomów; 
# zmień kolejność poziomów tak, aby ‘RNA’ był pierwszy)
C_factor <- factor(C)
print(C_factor)
print(levels(C_factor))
print(str(C_factor))
C_factor_upo <- factor(C_factor, levels = c("RNA", "ssDNA", "dsDNA", "Proteins", "Lipids,"))
print(C_factor_upo)

#D (policz sumę wszystkich elementów; 
# wyświetl numery indeksów dla wartości TRUE; 
# przeprowadź negacje wszystkich wartości wektora)

print(sum(D))
print(which(D))
print(!D)
