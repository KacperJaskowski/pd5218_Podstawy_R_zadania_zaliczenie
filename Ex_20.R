library(shiny)
library(ggplot2)
library(dplyr)

# Temat: Tworzenie raportów z wykorzystaniem Shiny
# Zbuduj aplikację Shiny, która pozwala:
  # Wczytać zestaw danych
  # Wybierać zmienne do analizy
  # Generować wykresy
  # Wyświetlać podstawowe statystyki
# Wymagania:
  # Interfejs użytkownika z:
  # Suwakiem lub polem wyboru
  # Przyciskami
  # Panelem głównym do wyświetlania wyników
  # Co najmniej jeden dynamiczny wykres
  # Możliwość zmiany parametrów analizy

ui <- fluidPage(
  
  # Tytuł aplikacji
  titlePanel("Interaktywny Eksplorator Danych"),
  
  sidebarLayout(
    # Panel boczny z narzędziami sterującymi
    sidebarPanel(
      
      # Wczytywanie pliku
      fileInput("plik_danych", "Wybierz plik CSV",
                accept = c("text/csv", "text/comma-separated-values,text/plain", ".csv")),
      
      tags$hr(), # Pozioma linia oddzielająca
      
      # Dynamiczne pola wyboru (pojawią się dopiero po wczytaniu pliku)
      uiOutput("wybor_zmiennych_ui"),
      
      tags$hr(),
      
      # Suwak do zmiany parametrów analizy (wielkość punktów na wykresie)
      sliderInput("rozmiar_punktu", "Rozmiar punktów na wykresie:",
                  min = 1, max = 10, value = 3),
      
      # Przycisk zatwierdzający
      actionButton("generuj_przycisk", "Generuj Wykres i Statystyki", class = "btn-primary", width = "100%")
    ),
    
    # Panel główny z wynikami
    mainPanel(
      # Wyświetlanie dynamicznego wykresu
      plotOutput("wykres_glowny"),
      
      tags$br(),
      
      # Wyświetlanie statystyk
      h4("Podstawowe statystyki wybranych zmiennych:"),
      verbatimTextOutput("statystyki_tekst")
    )
  )
)


server <- function(input, output, session) {
  
  # A) Wczytywanie danych reaktywnie
  wczytane_dane <- reactive({
    req(input$plik_danych) # Zatrzymuje kod, dopóki plik nie zostanie załadowany
    read.csv(input$plik_danych$datapath, stringsAsFactors = FALSE)
  })
  
  # B) Dynamiczne generowanie list rozwijanych (na podstawie kolumn z pliku)
  output$wybor_zmiennych_ui <- renderUI({
    dane <- wczytane_dane()
    kolumny <- names(dane)
    
    tagList(
      selectInput("zmienna_x", "Wybierz zmienną dla osi X:", choices = kolumny),
      selectInput("zmienna_y", "Wybierz zmienną dla osi Y:", choices = kolumny)
    )
  })
  
  # C) Generowanie wykresu
  output$wykres_glowny <- renderPlot({
    # req() upewnia się, że przycisk został kliknięty chociaż raz
    req(input$generuj_przycisk) 
    
    # isolate() sprawia, że wykres aktualizuje się TYLKO po kliknięciu przycisku,
    # a nie od razu po przesunięciu suwaka czy zmianie zmiennej w menu
    isolate({
      dane <- wczytane_dane()
      zmienna_x <- input$zmienna_x
      zmienna_y <- input$zmienna_y
      rozmiar <- input$rozmiar_punktu
      
      # Rysowanie wykresu z użyciem .data[[]] (nowoczesny standard dla zmiennych znakowych w ggplot)
      ggplot(dane, aes(x = .data[[zmienna_x]], y = .data[[zmienna_y]])) +
        geom_point(size = rozmiar, color = "steelblue", alpha = 0.7) +
        theme_minimal() +
        labs(
          title = paste("Zależność:", zmienna_y, "od", zmienna_x),
          x = zmienna_x,
          y = zmienna_y
        )
    })
  })
  
  # D) Generowanie podsumowania statystycznego
  output$statystyki_tekst <- renderPrint({
    req(input$generuj_przycisk)
    
    isolate({
      dane <- wczytane_dane()
      # Wybieramy tylko dwie kolumny, które interesują użytkownika
      dane_wybrane <- dane[, c(input$zmienna_x, input$zmienna_y)]
      summary(dane_wybrane)
    })
  })
}

shinyApp(ui = ui, server = server)
