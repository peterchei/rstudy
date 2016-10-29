
# This is the user-interface definition of a Shiny web application.
# You can find out more about building applications with Shiny here:
#
# http://shiny.rstudio.com
#

library(shiny)

shinyUI(fluidPage(

  # Application title
  titlePanel("Stock 0001.HK"),



    # Show a plot of the generated distribution
    mainPanel(
      plotOutput("distPlot1"),
      
      plotOutput("distPlot2"),
      
      plotOutput("distPlot3")
    )
  
))
