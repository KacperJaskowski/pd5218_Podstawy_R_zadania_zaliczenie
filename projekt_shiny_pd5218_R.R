library(shiny)
library(ggplot2)
library(dplyr)

dane <- read.csv("heart.csv", stringsAsFactors = FALSE)
colnames(dane) <- c(
  "Wiek", "Plec", "Typ_bolu_klatki", "Cisnienie_spoczynkowe", "Cholesterol", 
  "Cukier_nadczczo", "Wynik_EKG", "Max_tetno", "Bol_wysilkowy", 
  "Obnizenie_ST", "Nachylenie_ST", "Liczba_naczyn", "Wada_Thal", "Diagnoza"
)

dane$PLEC <- factor(dane$Plec, levels = c(0, 1), labels = c("Kobieta", "Mężczyzna"))
dane$DIAGNOZA <- factor(dane$Diagnoza, levels = c(0, 1), labels = c("Zdrowy", "Chory"))


zmienne_numeryczne <- c("Wiek", "Cholesterol", "Max_tetno", "Cisnienie_spoczynkowe")
zmienne_kategoryczne <- c("DIAGNOZA", "PLEC")


ui <- fluidPage(
  titlePanel("Eksplorator Danych Kardiologicznych (Projekt Zaliczeniowy)"),
  sidebarLayout(
    
    sidebarPanel(
      h4("Ustawienia Analizy"),
      
      # Pola wyboru zmiennych
      selectInput("zmienna_x", "Wybierz zmienną dla osi X:", choices = zmienne_numeryczne, selected = "Wiek"),
      selectInput("zmienna_y", "Wybierz zmienną dla osi Y:", choices = zmienne_numeryczne, selected = "Max_tetno"),
      selectInput("zmienna_kolor", "Grupuj pacjentów wg (kolor):", choices = zmienne_kategoryczne, selected = "DIAGNOZA"),
      
      tags$hr(), 
      
      sliderInput("zakres_wieku", "Filtruj pacjentów według wieku:",
                  min = min(dane$Wiek, na.rm = TRUE), 
                  max = max(dane$Wiek, na.rm = TRUE), 
                  value = c(30, 60)), # Domyślny zakres na start
      
      checkboxInput("pokaz_trend", "Dodaj matematyczną linię trendu (regresję)", value = FALSE),
      
      tags$hr(),
      
      actionButton("aktualizuj", "Generuj Wyniki!", class = "btn-success", width = "100%", icon = icon("play"))
    ),
    
    mainPanel(
      h3("Dynamiczna Wizualizacja Danych"),
      plotOutput("wykres_glowny", height = "400px"),
      
      tags$br(),
      
      h3("Podstawowe Statystyki Wybranych Zmiennych"),
      verbatimTextOutput("statystyki_tekst")
    )
  )
)

server <- function(input, output, session) {
  dane_przefiltrowane <- eventReactive(input$aktualizuj, {
    dane %>%
      filter(Wiek >= input$zakres_wieku[1] & Wiek <= input$zakres_wieku[2])
  }, ignoreNULL = FALSE)
  output$wykres_glowny <- renderPlot({
    d <- dane_przefiltrowane()
    wykres <- ggplot(d, aes(x = .data[[input$zmienna_x]], 
                            y = .data[[input$zmienna_y]], 
                            color = .data[[input$zmienna_kolor]])) +
      geom_point(size = 3, alpha = 0.7) +
      theme_minimal(base_size = 14) +
      labs(
        title = paste("Zależność:", input$zmienna_y, "od", input$zmienna_x),
        subtitle = paste("Grupa wiekowa:", input$zakres_wieku[1], "-", input$zakres_wieku[2], "lat"),
        x = input$zmienna_x,
        y = input$zmienna_y,
        color = input$zmienna_kolor
      )
    if(input$pokaz_trend) {
      wykres <- wykres + geom_smooth(method = "lm", se = FALSE, linetype = "dashed", size = 1.2)
    }
    
    return(wykres)
  })

  output$statystyki_tekst <- renderPrint({
    d <- dane_przefiltrowane()
    
    cat("Liczba pacjentów po przefiltrowaniu wieku: ", nrow(d), "\n")
    cat("Podsumowanie dla osi X (", input$zmienna_x, "):\n", sep="")
    print(summary(d[[input$zmienna_x]]))
    cat("\nPodsumowanie dla osi Y (", input$zmienna_y, "):\n", sep="")
    print(summary(d[[input$zmienna_y]]))
  })
}
shinyApp(ui = ui, server = server)
