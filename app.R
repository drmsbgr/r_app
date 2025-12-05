library(shiny)
library(ggplot2)
library(dplyr)
library(tidyr)

# UI Definition
ui <- fluidPage(
  titlePanel("Iris Veri Kümesi Görselleştirici"),
  
  sidebarLayout(
    sidebarPanel(
      fileInput("file1", "CSV Dosyası Seçin",
                multiple = FALSE,
                accept = c("text/csv",
                           "text/comma-separated-values,text/plain",
                           ".csv")),
      
      radioButtons("sep", "Ayırıcı (Separator)",
                   choices = c(Virgül = ",",
                               NoktalıVirgül = ";",
                               Tab = "\t"),
                   selected = ";"),
      
      selectInput("plotType", "Grafik Türü Seçin:",
                  choices = c("Histogram", 
                              "Kutu Grafiği (Box Plot)", 
                              "Çubuk Grafik (Bar Chart)", 
                              "Serpilme Grafiği (Scatter Plot)", 
                              "Yoğunluk Grafiği (Density Plot)", 
                              "Korelasyon Matrisi (Heatmap)", 
                              "Çizgi Grafik (Line Chart)", 
                              "Keman Grafiği (Violin Plot)", 
                              "Pasta Grafik (Pie Chart)", 
                              "Q-Q Grafiği (Quantile-Quantile Plot)")),
      
      # Dynamic UI inputs
      uiOutput("var_select_ui")
    ),
    
    mainPanel(
      plotOutput("mainPlot")
    )
  )
)

# Server Logic
server <- function(input, output) {
  
  # Reactive expression to read the uploaded file
  datasetInput <- reactive({
    req <- input$file1
    if (is.null(req)) {
      return(iris)
    }
    tryCatch(
      {
        df <- read.csv(req$datapath, sep = input$sep)
        return(df)
      },
      error = function(e) {
        # Return iris if reading fails (or handle error more gracefully)
        return(iris)
      }
    )
  })
  
  # Dynamic UI for variable selection
  output$var_select_ui <- renderUI({
    df <- datasetInput()
    # Filter for numeric columns for axes where appropriate, but keeping it general for now
    # or just use all names as in original code
    col_names <- names(df)
    
    # Try to keep previous selections if valid, otherwise default
    # Default selections based on Iris if available, otherwise first columns
    sel_x <- if ("Sepal.Length" %in% col_names) "Sepal.Length" else col_names[1]
    sel_y <- if ("Sepal.Width" %in% col_names) "Sepal.Width" else col_names[2]
    sel_col <- if ("Species" %in% col_names) "Species" else col_names[length(col_names)]
    
    tagList(
      selectInput("x_var", "X Ekseni Değişkeni:", choices = col_names, selected = sel_x),
      selectInput("y_var", "Y Ekseni Değişkeni (Gerekirse):", choices = col_names, selected = sel_y),
      selectInput("color_var", "Renklendirme/Gruplama:", choices = col_names, selected = sel_col),
      textInput("plotTitle", "Grafik Başlığı:", value = "Veri Görselleştirmesi")
    )
  })
  
  output$mainPlot <- renderPlot({
    # Ensure inputs are available
    req(input$x_var, input$y_var, input$color_var)
    
    df <- datasetInput()
    
    # Base ggplot object
    p <- ggplot(df)
    
    if (input$plotType == "Histogram") {
      p <- ggplot(df, aes(x = .data[[input$x_var]], fill = .data[[input$color_var]])) +
        geom_histogram(bins = 30, alpha = 0.7, position = "identity") +
        labs(y = "Frekans")
      
    } else if (input$plotType == "Kutu Grafiği (Box Plot)") {
      p <- ggplot(df, aes(x = .data[[input$x_var]], y = .data[[input$y_var]], fill = .data[[input$color_var]])) +
        geom_boxplot()
      
    } else if (input$plotType == "Çubuk Grafik (Bar Chart)") {
      p <- ggplot(df, aes(x = .data[[input$x_var]], fill = .data[[input$color_var]])) +
        geom_bar() +
        labs(y = "Sayım")
      
    } else if (input$plotType == "Serpilme Grafiği (Scatter Plot)") {
      p <- ggplot(df, aes(x = .data[[input$x_var]], y = .data[[input$y_var]], color = .data[[input$color_var]])) +
        geom_point(size = 3)
      
    } else if (input$plotType == "Yoğunluk Grafiği (Density Plot)") {
      p <- ggplot(df, aes(x = .data[[input$x_var]], fill = .data[[input$color_var]])) +
        geom_density(alpha = 0.5) +
        labs(y = "Yoğunluk")
      
    } else if (input$plotType == "Korelasyon Matrisi (Heatmap)") {
      # Calculate correlation for numeric columns only
      numeric_cols <- df %>% select(where(is.numeric))
      
      if (ncol(numeric_cols) > 1) {
        corr_mat <- cor(numeric_cols, use = "complete.obs")
        
        # Reshape for ggplot
        corr_melted <- as.data.frame(as.table(corr_mat))
        
        p <- ggplot(corr_melted, aes(Var1, Var2, fill = Freq)) +
          geom_tile() +
          geom_text(aes(label = round(Freq, 2)), color = "white") +
          scale_fill_gradient2(low = "blue", high = "red", mid = "white", midpoint = 0, limit = c(-1,1)) +
          labs(x = "", y = "") +
          theme_minimal()
      } else {
        p <- ggplot() + annotate("text", x = 1, y = 1, label = "Yeterli sayısal veri yok") + theme_void()
      }
      
    } else if (input$plotType == "Çizgi Grafik (Line Chart)") {
      df_with_id <- df %>% mutate(ID = row_number())
      
      p <- ggplot(df_with_id, aes(x = ID, y = .data[[input$x_var]], color = .data[[input$color_var]])) +
        geom_line() +
        labs(x = "Gözlem Sırası")
      
    } else if (input$plotType == "Keman Grafiği (Violin Plot)") {
      p <- ggplot(df, aes(x = .data[[input$x_var]], y = .data[[input$y_var]], fill = .data[[input$color_var]])) +
        geom_violin(trim = FALSE)
      
    } else if (input$plotType == "Pasta Grafik (Pie Chart)") {
      p <- ggplot(df, aes(x = "", fill = .data[[input$x_var]])) +
        geom_bar(width = 1) +
        coord_polar("y", start = 0) +
        theme_void()
      
    } else if (input$plotType == "Q-Q Grafiği (Quantile-Quantile Plot)") {
      p <- ggplot(df, aes(sample = .data[[input$x_var]], color = .data[[input$color_var]])) +
        stat_qq() +
        stat_qq_line()
      
    }
    
    # Add title and theme
    p <- p + ggtitle(input$plotTitle) + theme_minimal(base_size = 14)
    
    print(p)
  })
}

# Run the application 
shinyApp(ui = ui, server = server)
