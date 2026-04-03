data(npk)
View(npk)

# Testy statystyczne:

# Przeprowadź jednoczynnikową ANOVA dla:

# Plonu w zależności od rodzaju nawozu (N, P, K)
anova_N <- aov(yield ~ N, data = npk)
summary(anova_N)

anova_P <- aov(yield ~ P, data = npk)
summary(anova_P)

anova_K <- aov(yield ~ K, data = npk)
summary(anova_K)

# Plonu w zależności od bloku
anova_blok <- aov(yield ~ block, data = npk)
summary(anova_blok)

# Wykonaj test post-hoc Tukeya dla nawozów
model_nawozy_lacznie <- aov(yield ~ N + P + K, data = npk)
print(TukeyHSD(model_nawozy_lacznie))

# Przeprowadź test Kruskala-Wallisa
kw_test_N <- kruskal.test(yield ~ N, data = npk)
kw_test_N

# Regresja liniowa:
# Zbuduj model regresji liniowej, gdzie zmienną zależną jest plon
# Zmienne niezależne:
# Rodzaj nawozu (N, P, K)
# Blok
model_regresji <- lm(yield ~ N + P + K + block, data = npk)
summary(model_regresji)
