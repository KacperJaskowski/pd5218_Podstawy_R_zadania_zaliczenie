# STATYSTYKA W R

# Wczytajmy przykładowe zbiory danych
data(iris)  # dane o kwiatach irysów
data(mtcars)  # dane o samochodach

# ---- MIARY TENDENCJI CENTRALNEJ ----

# 1. Średnia arytmetyczna (mean)
mean(iris$Sepal.Length)
# Średnia dla poszczególnych gatunków
mean(iris$Sepal.Length[iris$Species == "setosa"])
mean(iris$Sepal.Length[iris$Species == "versicolor"])
mean(iris$Sepal.Length[iris$Species == "virginica"])

# 2. Mediana (median)
median(iris$Sepal.Length)
# Mediana dla poszczególnych gatunków
median(iris$Sepal.Length[iris$Species == "setosa"])

# 3. Wartość modalna (mode)
moda <- function(x) {
  uniqx <- unique(x)
  uniqx[which.max(tabulate(match(x, uniqx)))]
}
moda(mtcars$cyl)

table(mtcars$cyl)
modal_cyl <- names(sort(-table(mtcars$cyl)))[1]
as.numeric(modal_cyl)

# ---- MIARY ROZPROSZENIA ----

# 1. Wariancja (var)
var(iris$Sepal.Length)

# 2. Odchylenie standardowe (sd)
sd(iris$Sepal.Length)

# 3. Zakres - minimum i maksimum
range(iris$Sepal.Length)
min(iris$Sepal.Length)
max(iris$Sepal.Length)

# 4. Rozstęp międzykwartylowy (IQR)
IQR(iris$Sepal.Length)

# ---- KWANTYLE ----

# 1. Domyślnie kwartyle (0%, 25%, 50%, 75%, 100%)
quantile(iris$Sepal.Length)

# 2. Określone kwantyle (np. 10% i 90%)
quantile(iris$Sepal.Length, probs = c(0.1, 0.9))

# ---- INNE PRZYDATNE STATYSTYKI ----

# 1. Liczba obserwacji
length(iris$Sepal.Length)

# 2. Suma wartości
sum(iris$Sepal.Length)

# ---- PODSUMOWANIE STATYSTYCZNE ----

# 1. Funkcja summary() dla pojedynczego wektora
summary(iris$Sepal.Length)

# 2. Funkcja summary() dla całego zbioru danych (ramki danych)
summary(iris)

# ---- MIARY ROZKŁADU ----

# Skośność i kurtoza (wymagają pakietu moments)
install.packages("moments")  # jeśli pakiet nie jest zainstalowany
library(moments)

# Skośność (asymetria)
skewness(iris$Sepal.Length)
  
# Kurtoza
kurtosis(iris$Sepal.Length)

# ---- TABELE CZĘSTOŚCI ----

# 1. Tabela częstości dla pojedynczej zmiennej
table(mtcars$cyl)

# 2. Tabela częstości względnych
prop.table(table(mtcars$cyl))

# 3. Tabela kontyngencji (dla dwóch zmiennych)
table(mtcars$cyl, mtcars$am)

# ---- TESTY PARAMETRYCZNE ----

# 1. Test t-Studenta dla jednej próby
t.test(mtcars$mpg, mu = 20)

# 2. Test t dla dwóch niezależnych prób
t.test(mtcars$mpg[mtcars$am == 0], mtcars$mpg[mtcars$am == 1])
# lub
t.test(mpg ~ am, data = mtcars)

# 3. Jednoczynnikowa ANOVA
wynik_anova <- aov(Sepal.Length ~ Species, data = iris)
summary(wynik_anova)

# 4. Wieloczynnikowa ANOVA
# Przykład z danymi mtcars - wpływ liczby cylindrów i typu skrzyni biegów na zużycie paliwa
wynik_anova2 <- aov(mpg ~ as.factor(cyl) * as.factor(am), data = mtcars)
summary(wynik_anova2)

# 5. Porównania post-hoc
TukeyHSD(wynik_anova)  # test Tukeya HSD
# Korekta Bonferroniego
pairwise.t.test(iris$Sepal.Length, iris$Species, p.adjust.method = "bonferroni")

# ---- TESTY NIEPARAMETRYCZNE ----

# 1. Test Wilcoxona dla jednej próby
wilcox.test(mtcars$mpg, mu = 20)

# 2. Test Wilcoxona-Manna-Whitneya dla dwóch niezależnych prób
wilcox.test(mtcars$mpg[mtcars$am == 0], mtcars$mpg[mtcars$am == 1])
# lub
wilcox.test(mpg ~ am, data = mtcars)

# 3. Test Kruskala-Wallisa
kruskal.test(Sepal.Length ~ Species, data = iris)

# ---- REGRESJA LINIOWA ----

# 1. Prosta regresja liniowa
model_lm <- lm(Sepal.Length ~ Petal.Length, data = iris)
summary(model_lm)

# 2. Regresja wieloraka
model_multi <- lm(Sepal.Length ~ Petal.Length + Petal.Width + Sepal.Width, data = iris)
summary(model_multi)
