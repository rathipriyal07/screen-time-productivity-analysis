library(shiny)

# Example trained model (you can reuse your lm_model)
model <- lm(ProductivityScore ~ ScreenTime + SocialMediaTime + 
              WorkHours + SleepHours + UnlockCount, 
            data = read.csv("screen_time_dataset.csv"))

ui <- fluidPage(
  titlePanel("Productivity Predictor"),
  
  sidebarLayout(
    sidebarPanel(
      numericInput("screen", "Screen Time (hours):", 5),
      numericInput("social", "Social Media Time:", 2),
      numericInput("work", "Work Hours:", 5),
      numericInput("sleep", "Sleep Hours:", 7),
      numericInput("unlock", "Unlock Count:", 80)
    ),
    
    mainPanel(
      h3("Predicted Productivity Score:"),
      textOutput("result")
    )
  )
)

server <- function(input, output) {
  
  output$result <- renderText({
    new_data <- data.frame(
      ScreenTime = input$screen,
      SocialMediaTime = input$social,
      WorkHours = input$work,
      SleepHours = input$sleep,
      UnlockCount = input$unlock
    )
    
    pred <- predict(model, new_data)
    round(pred, 2)
  })
}

shinyApp(ui = ui, server = server)