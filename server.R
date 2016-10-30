
# This is the server logic for a Shiny web application.
# You can find out more about building applications with Shiny here:
#
# http://shiny.rstudio.com
#

library(shiny)
library(TTR)
library(quantmod)



shinyServer(function(input, output) {


  
  output$distPlot1 <- renderPlot({

    # generate bins based on input$bins from ui.R
    #x    <- faithful[2, 2]
    #bins <- seq(min(x), max(x), length.out = input$bins + 1)

    # draw the histogram with the specified number of bins
    #hist(x, breaks = bins, col = 'darkgray', border = 'white')
    
    getStock()

  })
  
  output$distPlot2 <- renderPlot({
    

    getRSI()
    
  })
  
  output$distPlot3 <- renderPlot({
    
    # generate bins based on input$bins from ui.R
    #x    <- faithful[2, 2]
    #bins <- seq(min(x), max(x), length.out = input$bins + 1)
    
    # draw the histogram with the specified number of bins
    #hist(x, breaks = bins, col = 'darkgray', border = 'white')
    

    getSMA()
    
  })

})

loadData <- function() {
  stock0001 <- getYahooData("0001.HK", 20150101, 20161029)
  #getSymbols("0001.HK")
  #stock0001 <- `0001.HK`
}

getStock <- function() {
  
  
  plot(stock0001, main = "Stock Price")
  
}

getRSI <- function() {
  
  rsi <- RSI(stock0001$Close)
  plot(rsi, main ="RSI")
  
}

getSMA <- function() {
  
  sma <- SMA(stock0001$Close)
  plot(sma, main = "SMA")
  
}

stock0001 <- loadData()
