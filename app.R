

# ============================================================
# ENERGIE FRANCE
# Projet Data Visualization - Agence ORE
# Consommation d'electricite et de gaz en France
# ============================================================


# 1. PACKAGES
# ============================================================

library(shiny)
library(bslib)
library(readr)
library(dplyr)
library(ggplot2)
library(plotly)
library(DT)
library(scales)


# 2. IMPORTATION DES DONNEES
# ============================================================

# Le fichier CSV doit se trouver dans le meme dossier que app.R.

BASE_CONSOMMATION_ENERGIE <- read_csv(
  "DEP_conso_2011_ajd.csv",
  col_types = cols(.default = col_character()),
  show_col_types = FALSE
)


# Verification des colonnes necessaires

colonnes_requises <- c(
  "annee",
  "FILIERE",
  "Nom Région",
  "Nom Département",
  "CODE GRAND SECTEUR",
  "Nb sites",
  "Conso totale (MWh)",
  "Conso moyenne (MWh)"
)

colonnes_manquantes <- setdiff(
  colonnes_requises,
  names(BASE_CONSOMMATION_ENERGIE)
)

if (length(colonnes_manquantes) > 0) {
  stop(
    paste(
      "Colonnes absentes du fichier :",
      paste(colonnes_manquantes, collapse = ", ")
    )
  )
}


# 3. PREPARATION DES DONNEES
# ============================================================

# On convertit les colonnes numeriques explicitement.
# Cela evite que readr detecte certaines colonnes comme logiques.

BASE_CONSOMMATION_ENERGIE <- BASE_CONSOMMATION_ENERGIE %>%
  mutate(
    annee = parse_number(
      annee,
      locale = locale(decimal_mark = ".", grouping_mark = ",")
    ),
    
    `Conso totale (MWh)` = parse_number(
      `Conso totale (MWh)`,
      locale = locale(decimal_mark = ".", grouping_mark = ",")
    ),
    
    `Conso moyenne (MWh)` = parse_number(
      `Conso moyenne (MWh)`,
      locale = locale(decimal_mark = ".", grouping_mark = ",")
    ),
    
    `Nb sites` = parse_number(
      `Nb sites`,
      locale = locale(decimal_mark = ".", grouping_mark = ",")
    ),
    
    FILIERE = trimws(as.character(FILIERE)),
    `Nom Région` = as.character(`Nom Région`),
    `Nom Département` = as.character(`Nom Département`),
    `CODE GRAND SECTEUR` = as.character(`CODE GRAND SECTEUR`)
  )


# Harmonisation des noms des energies

energie_normalisee <- tolower(
  iconv(
    BASE_CONSOMMATION_ENERGIE$FILIERE,
    from = "",
    to = "ASCII//TRANSLIT"
  )
)

BASE_CONSOMMATION_ENERGIE$FILIERE <- ifelse(
  energie_normalisee == "electricite",
  "Électricité",
  ifelse(
    energie_normalisee == "gaz",
    "Gaz",
    BASE_CONSOMMATION_ENERGIE$FILIERE
  )
)


# Remplacement des secteurs manquants

BASE_CONSOMMATION_ENERGIE <- BASE_CONSOMMATION_ENERGIE %>%
  mutate(
    `CODE GRAND SECTEUR` = ifelse(
      is.na(`CODE GRAND SECTEUR`) |
        `CODE GRAND SECTEUR` == "",
      "Non renseigné",
      `CODE GRAND SECTEUR`
    )
  )


# 4. COULEURS ET PARAMETRES
# ============================================================

couleurs_energie <- c(
  "Électricité" = "#2878F0",
  "Gaz" = "#F5AE32"
)

annees_disponibles <- sort(
  unique(na.omit(BASE_CONSOMMATION_ENERGIE$annee))
)

energies_disponibles <- sort(
  unique(na.omit(BASE_CONSOMMATION_ENERGIE$FILIERE))
)

regions_disponibles <- sort(
  unique(na.omit(BASE_CONSOMMATION_ENERGIE$`Nom Région`))
)

departements_disponibles <- sort(
  unique(na.omit(BASE_CONSOMMATION_ENERGIE$`Nom Département`))
)


# 5. INTERFACE UTILISATEUR
# ============================================================

ui <- fluidPage(
  
  theme = bs_theme(
    version = 5,
    bg = "#F2F5FA",
    fg = "#172B4D",
    primary = "#2878F0",
    secondary = "#F5AE32",
    font_scale = 0.95
  ),
  
  tags$head(
    tags$style(HTML("
      body {
        background: #F2F5FA;
        font-family: 'Segoe UI', sans-serif;
        color: #172B4D;
      }

      .container-fluid {
        padding: 22px 28px;
      }

      .header {
        background: linear-gradient(120deg, #142B50, #245BA5);
        padding: 32px 38px;
        border-radius: 17px;
        color: white;
        margin-bottom: 25px;
        box-shadow: 0 8px 25px rgba(20,43,80,0.13);
      }

      .header h1 {
        font-size: 30px;
        font-weight: 800;
        margin: 0;
        letter-spacing: 1px;
      }

      .header p {
        color: #D7E8FF;
        font-size: 14px;
        margin-top: 9px;
        margin-bottom: 0;
      }

      .header-tag {
        display: inline-block;
        background: rgba(255,255,255,0.15);
        color: white;
        padding: 8px 15px;
        border-radius: 20px;
        font-size: 12px;
        margin-top: 17px;
        border-left: 3px solid #F5AE32;
      }

      .well {
        background: transparent !important;
        border: none !important;
        box-shadow: none !important;
        padding: 0 !important;
      }

      .sidebar {
        background: #142B50;
        color: white;
        padding: 25px 20px;
        border-radius: 16px;
        min-height: 700px;
        box-shadow: 0 5px 20px rgba(20,43,80,0.12);
      }

      .sidebar h4 {
        font-size: 18px;
        font-weight: 700;
        color: white;
        margin-bottom: 8px;
      }

      .sidebar p {
        color: #B7C9E0;
        font-size: 13px;
        line-height: 1.6;
      }

      .sidebar label {
        color: #E3EDFA;
        font-size: 13px;
        font-weight: 600;
        margin-top: 13px;
      }

      .sidebar .form-control {
        border-radius: 8px;
        border: none;
        min-height: 40px;
        background: white;
        color: #173B55;
      }

      .sidebar hr {
        border-color: #395477;
        margin: 22px 0;
      }

      .sidebar .btn {
        width: 100%;
        background: #F5AE32;
        border: none;
        color: #142B50;
        font-weight: 700;
        border-radius: 9px;
        padding: 11px;
      }

      .sidebar .btn:hover {
        background: #FFC65D;
        color: #142B50;
      }

      .nav-tabs {
        border: none;
        margin-bottom: 24px;
        gap: 8px;
      }

      .nav-tabs .nav-link {
        border: none !important;
        border-radius: 9px;
        color: #718096;
        font-weight: 650;
        padding: 12px 18px;
        background: transparent;
      }

      .nav-tabs .nav-link:hover {
        background: #E7EDF6;
        color: #173B55;
      }

      .nav-tabs .nav-link.active {
        background: #173B70 !important;
        color: white !important;
        border-bottom: 3px solid #F5AE32 !important;
      }

      .page-heading {
        font-size: 26px;
        font-weight: 800;
        color: #172B4D;
        margin: 5px 0 7px 0;
      }

      .page-description {
        color: #8794A8;
        font-size: 14px;
        margin-bottom: 24px;
      }

      .kpi-card {
        background: white;
        border-radius: 14px;
        padding: 20px;
        min-height: 150px;
        margin-bottom: 18px;
        border: 1px solid #E8EDF5;
        box-shadow: 0 5px 18px rgba(25,55,90,0.05);
        border-top: 4px solid #2878F0;
        transition: 0.2s;
      }

      .kpi-card:hover {
        transform: translateY(-3px);
        box-shadow: 0 9px 24px rgba(25,55,90,0.09);
      }

      .kpi-card.yellow {
        border-top-color: #F5AE32;
      }

      .kpi-card.green {
        border-top-color: #12BFA5;
      }

      .kpi-card.purple {
        border-top-color: #8864E8;
      }

      .kpi-icon {
        width: 37px;
        height: 37px;
        display: flex;
        align-items: center;
        justify-content: center;
        border-radius: 10px;
        background: #FFF3D9;
        color: #D58B13;
        font-size: 19px;
        margin-bottom: 12px;
      }

      .kpi-label {
        font-size: 12px;
        font-weight: 700;
        color: #8290A4;
        text-transform: uppercase;
        letter-spacing: 0.5px;
      }

      .kpi-number {
        font-size: 27px;
        font-weight: 800;
        color: #172B4D;
        margin-top: 8px;
      }

      .kpi-info {
        color: #9AA7B8;
        font-size: 12px;
        margin-top: 5px;
      }

      .chart-card {
        background: white;
        border: 1px solid #E8EDF5;
        border-radius: 15px;
        padding: 22px;
        margin-bottom: 20px;
        box-shadow: 0 5px 18px rgba(25,55,90,0.045);
      }

      .chart-title {
        font-size: 17px;
        font-weight: 750;
        color: #172B4D;
        margin: 0 0 5px 0;
      }

      .chart-title span {
        color: #E7A027;
        margin-right: 7px;
      }

      .chart-subtitle {
        font-size: 12px;
        color: #98A4B5;
        margin-bottom: 17px;
      }

      .dataTables_wrapper {
        font-size: 13px;
      }

      table.dataTable thead th {
        background: #173B70;
        color: white;
        border-bottom: none !important;
      }

      table.dataTable tbody tr:nth-child(even) {
        background: #F4F7FB;
      }

      .btn-download {
        background: #F5AE32 !important;
        color: #142B50 !important;
        border: none !important;
        border-radius: 8px !important;
        font-weight: 700 !important;
        padding: 10px 16px !important;
      }

      .btn-download:hover {
        background: #FFC65D !important;
      }

      .footer {
        text-align: center;
        padding: 25px;
        color: #99A6B7;
        font-size: 12px;
      }

      @media(max-width: 768px) {
        .container-fluid {
          padding: 12px;
        }

        .header {
          padding: 24px;
        }

        .header h1 {
          font-size: 23px;
        }

        .kpi-number {
          font-size: 23px;
        }

        .sidebar {
          min-height: auto;
          margin-bottom: 20px;
        }
      }
    "))
  ),
  
  # HEADER
  
  div(
    class = "header",
    h1("ENERGIE FRANCE"),
    p(
      "Comprendre et explorer la consommation énergétique des territoires français."
    ),
    span(
      class = "header-tag",
      "DATA VISUALIZATION | AGENCE ORE"
    )
  ),
  
  # STRUCTURE PRINCIPALE
  
  sidebarLayout(
    
    sidebarPanel(
      width = 3,
      
      div(
        class = "sidebar",
        
        h4("Filtres d'analyse"),
        
        p("Personnalisez votre exploration des données."),
        
        tags$hr(),
        
        selectInput(
          "annees",
          "Période étudiée",
          choices = annees_disponibles,
          selected = annees_disponibles,
          multiple = TRUE
        ),
        
        selectInput(
          "filiere",
          "Type d'énergie",
          choices = c("Toutes", energies_disponibles),
          selected = "Toutes"
        ),
        
        selectInput(
          "region",
          "Région",
          choices = c("Toutes", regions_disponibles),
          selected = "Toutes"
        ),
        
        selectInput(
          "departement",
          "Département",
          choices = c("Tous", departements_disponibles),
          selected = "Tous"
        ),
        
        tags$hr(),
        
        actionButton(
          "reset",
          "Réinitialiser les filtres"
        ),
        
        tags$hr(),
        
        p(
          "SOURCE DES DONNÉES",
          style = "font-weight:700;color:#F5AE32;"
        ),
        
        p("Agence ORE"),
        
        p(
          "Jeu de données : consommation annuelle d'électricité et de gaz."
        )
      )
    ),
    
    mainPanel(
      width = 9,
      
      tabsetPanel(
        id = "navigation",
        
        # ONGLET 1 : VUE GENERALE
        
        tabPanel(
          "Vue générale",
          
          br(),
          
          div(
            class = "page-heading",
            "Tableau de bord"
          ),
          
          div(
            class = "page-description",
            "Vue globale de la consommation énergétique en France."
          ),
          
          # KPI
          
          fluidRow(
            
            column(
              3,
              div(
                class = "kpi-card",
                div(class = "kpi-icon", "⚡"),
                div(class = "kpi-label", "Consommation totale"),
                div(
                  class = "kpi-number",
                  textOutput("kpi_conso", inline = TRUE)
                ),
                div(class = "kpi-info", "TWh")
              )
            ),
            
            column(
              3,
              div(
                class = "kpi-card yellow",
                div(class = "kpi-icon", "⌖"),
                div(class = "kpi-label", "Départements"),
                div(
                  class = "kpi-number",
                  textOutput("kpi_dept", inline = TRUE)
                ),
                div(class = "kpi-info", "Départements représentés")
              )
            ),
            
            column(
              3,
              div(
                class = "kpi-card green",
                div(class = "kpi-icon", "▦"),
                div(class = "kpi-label", "Sites"),
                div(
                  class = "kpi-number",
                  textOutput("kpi_sites", inline = TRUE)
                ),
                div(class = "kpi-info", "Nombre de sites recensés")
              )
            ),
            
            column(
              3,
              div(
                class = "kpi-card purple",
                div(class = "kpi-icon", "◷"),
                div(class = "kpi-label", "Années"),
                div(
                  class = "kpi-number",
                  textOutput("kpi_annees", inline = TRUE)
                ),
                div(class = "kpi-info", "Période sélectionnée")
              )
            )
          ),
          
          # EVOLUTION DE LA CONSOMMATION
          
          div(
            class = "chart-card",
            
            div(
              class = "chart-title",
              span("↗"),
              "Évolution de la consommation énergétique"
            ),
            
            div(
              class = "chart-subtitle",
              "Comparaison annuelle de l'électricité et du gaz."
            ),
            
            plotlyOutput(
              "graph_evolution",
              height = "360px"
            )
          ),
          
          # GRAPHIQUES SECONDAIRES
          
          fluidRow(
            
            column(
              6,
              div(
                class = "chart-card",
                
                div(
                  class = "chart-title",
                  span("◉"),
                  "Répartition par énergie"
                ),
                
                div(
                  class = "chart-subtitle",
                  "Part de chaque énergie dans la consommation."
                ),
                
                plotlyOutput(
                  "graph_energie",
                  height = "300px"
                )
              )
            ),
            
            column(
              6,
              div(
                class = "chart-card",
                
                div(
                  class = "chart-title",
                  span("▥"),
                  "Consommation par secteur"
                ),
                
                div(
                  class = "chart-subtitle",
                  "Comparaison des grands secteurs."
                ),
                
                plotlyOutput(
                  "graph_secteur",
                  height = "300px"
                )
              )
            )
          )
        ),
        
        # ONGLET 2 : TERRITOIRES
        
        tabPanel(
          "Territoires",
          
          br(),
          
          div(
            class = "page-heading",
            "Analyse territoriale"
          ),
          
          div(
            class = "page-description",
            "Explorer les différences de consommation entre les territoires."
          ),
          
          div(
            class = "chart-card",
            
            div(
              class = "chart-title",
              span("↗"),
              "Top 15 des départements consommateurs"
            ),
            
            div(
              class = "chart-subtitle",
              "Classement selon la consommation totale."
            ),
            
            plotlyOutput(
              "graph_departement",
              height = "480px"
            )
          ),
          
          div(
            class = "chart-card",
            
            div(
              class = "chart-title",
              span("▥"),
              "Comparaison entre les régions"
            ),
            
            div(
              class = "chart-subtitle",
              "Consommation totale par région."
            ),
            
            plotlyOutput(
              "graph_region",
              height = "450px"
            )
          )
        ),
        
        # ONGLET 3 : SECTEURS
        
        tabPanel(
          "Secteurs",
          
          br(),
          
          div(
            class = "page-heading",
            "Analyse sectorielle"
          ),
          
          div(
            class = "page-description",
            "Comprendre le poids des différents secteurs d'activité."
          ),
          
          div(
            class = "chart-card",
            
            div(
              class = "chart-title",
              span("▥"),
              "Répartition de la consommation par secteur"
            ),
            
            plotlyOutput(
              "graph_secteur_detail",
              height = "420px"
            )
          ),
          
          div(
            class = "chart-card",
            
            div(
              class = "chart-title",
              span("↗"),
              "Évolution annuelle des secteurs"
            ),
            
            plotlyOutput(
              "graph_secteur_annee",
              height = "400px"
            )
          )
        ),
        
        # ONGLET 4 : DONNEES
        
        tabPanel(
          "Données",
          
          br(),
          
          div(
            class = "page-heading",
            "Exploration des données"
          ),
          
          div(
            class = "page-description",
            "Consulter et télécharger les données utilisées dans le projet."
          ),
          
          div(
            class = "chart-card",
            
            downloadButton(
              "telecharger",
              "Télécharger les données CSV",
              class = "btn-download"
            ),
            
            br(),
            br(),
            
            DTOutput("table_donnees")
          )
        )
      )
    )
  ),
  
  # FOOTER
  
  div(
    class = "footer",
    "ENERGIE FRANCE | Projet universitaire Data Visualization | Source : Agence ORE"
  )
)


# 6. SERVEUR
# ============================================================

server <- function(input, output, session) {
  
  # FILTRAGE DES DONNEES
  
  donnees_filtrees <- reactive({
    
    data <- BASE_CONSOMMATION_ENERGIE
    
    # Filtre des années
    
    if (is.null(input$annees) || length(input$annees) == 0) {
      return(data[0, ])
    }
    
    data <- data %>%
      filter(annee %in% as.numeric(input$annees))
    
    # Filtre de l'énergie
    
    if (!is.null(input$filiere) && input$filiere != "Toutes") {
      data <- data %>%
        filter(FILIERE == input$filiere)
    }
    
    # Filtre de la région
    
    if (!is.null(input$region) && input$region != "Toutes") {
      data <- data %>%
        filter(`Nom Région` == input$region)
    }
    
    # Filtre du département
    
    if (!is.null(input$departement) && input$departement != "Tous") {
      data <- data %>%
        filter(`Nom Département` == input$departement)
    }
    
    data
  })
  
  
  # REINITIALISATION DES FILTRES
  
  observeEvent(input$reset, {
    
    updateSelectInput(
      session,
      "annees",
      selected = annees_disponibles
    )
    
    updateSelectInput(
      session,
      "filiere",
      selected = "Toutes"
    )
    
    updateSelectInput(
      session,
      "region",
      selected = "Toutes"
    )
    
    updateSelectInput(
      session,
      "departement",
      selected = "Tous"
    )
  })
  
  
  # INDICATEURS KPI
  
  # Consommation totale en TWh
  
  output$kpi_conso <- renderText({
    
    total <- sum(
      donnees_filtrees()$`Conso totale (MWh)`,
      na.rm = TRUE
    )
    
    number(
      total / 1000000,
      accuracy = 0.01,
      big.mark = " ",
      decimal.mark = ","
    )
  })
  
  
  # Nombre de départements
  
  output$kpi_dept <- renderText({
    
    n_distinct(
      donnees_filtrees()$`Nom Département`,
      na.rm = TRUE
    )
  })
  
  
  # Nombre de sites recensés
  
  output$kpi_sites <- renderText({
    
    total <- sum(
      donnees_filtrees()$`Nb sites`,
      na.rm = TRUE
    )
    
    number(
      total,
      accuracy = 1,
      big.mark = " ",
      decimal.mark = ","
    )
  })
  
  
  # Nombre d'années
  
  output$kpi_annees <- renderText({
    
    n_distinct(
      donnees_filtrees()$annee,
      na.rm = TRUE
    )
  })
  
  
  # GRAPHIQUE 1 : EVOLUTION DE LA CONSOMMATION
  
  output$graph_evolution <- renderPlotly({
    
    data <- donnees_filtrees() %>%
      filter(
        !is.na(annee),
        !is.na(`Conso totale (MWh)`)
      ) %>%
      group_by(
        annee,
        FILIERE
      ) %>%
      summarise(
        consommation = sum(
          `Conso totale (MWh)`,
          na.rm = TRUE
        ),
        .groups = "drop"
      ) %>%
      mutate(
        consommation = consommation / 1000000
      )
    
    validate(
      need(
        nrow(data) > 0,
        "Aucune donnée disponible pour cette sélection."
      )
    )
    
    plot_ly(
      data,
      x = ~annee,
      y = ~consommation,
      color = ~FILIERE,
      colors = couleurs_energie,
      type = "scatter",
      mode = "lines+markers",
      line = list(width = 3),
      marker = list(size = 8),
      hovertemplate = paste(
        "<b>%{fullData.name}</b>",
        "<br>Année : %{x}",
        "<br>Consommation : %{y:.2f} TWh",
        "<extra></extra>"
      )
    ) %>%
      layout(
        xaxis = list(
          title = "",
          dtick = 1,
          showgrid = FALSE,
          zeroline = FALSE
        ),
        yaxis = list(
          title = "Consommation (TWh)",
          rangemode = "tozero",
          gridcolor = "#EDF1F7",
          zeroline = FALSE
        ),
        legend = list(
          orientation = "h",
          x = 0.5,
          xanchor = "center",
          y = -0.22
        ),
        margin = list(
          l = 65,
          r = 25,
          t = 20,
          b = 75
        ),
        paper_bgcolor = "white",
        plot_bgcolor = "white",
        hovermode = "x unified"
      ) %>%
      config(
        displayModeBar = FALSE,
        responsive = TRUE
      )
  })
  
  
  # GRAPHIQUE 2 : REPARTITION PAR ENERGIE
  
  output$graph_energie <- renderPlotly({
    
    data <- donnees_filtrees() %>%
      group_by(FILIERE) %>%
      summarise(
        consommation = sum(
          `Conso totale (MWh)`,
          na.rm = TRUE
        ),
        .groups = "drop"
      ) %>%
      filter(consommation > 0)
    
    validate(
      need(
        nrow(data) > 0,
        "Aucune donnée disponible."
      )
    )
    
    couleurs <- ifelse(
      data$FILIERE == "Gaz",
      "#F5AE32",
      "#2878F0"
    )
    
    plot_ly(
      data,
      labels = ~FILIERE,
      values = ~consommation,
      type = "pie",
      hole = 0.62,
      marker = list(colors = couleurs),
      textinfo = "percent",
      hovertemplate = paste(
        "<b>%{label}</b>",
        "<br>Consommation : %{value:,.0f} MWh",
        "<br>Part : %{percent}",
        "<extra></extra>"
      )
    ) %>%
      layout(
        showlegend = TRUE,
        legend = list(
          orientation = "h",
          x = 0.5,
          xanchor = "center",
          y = -0.12
        ),
        margin = list(
          l = 15,
          r = 15,
          t = 10,
          b = 55
        ),
        paper_bgcolor = "white"
      ) %>%
      config(displayModeBar = FALSE)
  })
  
  
  # GRAPHIQUE 3 : CONSOMMATION PAR SECTEUR
  
  output$graph_secteur <- renderPlotly({
    
    data <- donnees_filtrees() %>%
      group_by(`CODE GRAND SECTEUR`) %>%
      summarise(
        consommation = sum(
          `Conso totale (MWh)`,
          na.rm = TRUE
        ),
        .groups = "drop"
      ) %>%
      arrange(desc(consommation))
    
    validate(
      need(
        nrow(data) > 0,
        "Aucune donnée disponible."
      )
    )
    
    p <- ggplot(
      data,
      aes(
        x = reorder(`CODE GRAND SECTEUR`, consommation),
        y = consommation / 1000000
      )
    ) +
      geom_col(
        fill = "#F5AE32",
        width = 0.65
      ) +
      coord_flip() +
      scale_y_continuous(
        labels = label_number(decimal.mark = ","),
        expand = expansion(mult = c(0, 0.08))
      ) +
      labs(
        x = NULL,
        y = "Consommation (TWh)"
      ) +
      theme_minimal(base_size = 11) +
      theme(
        plot.background = element_rect(
          fill = "white",
          color = NA
        ),
        panel.grid.minor = element_blank(),
        panel.grid.major.y = element_blank(),
        axis.title = element_text(color = "#64748B")
      )
    
    ggplotly(p) %>%
      layout(
        margin = list(
          l = 120,
          r = 15,
          t = 10,
          b = 45
        ),
        paper_bgcolor = "white",
        plot_bgcolor = "white"
      ) %>%
      config(displayModeBar = FALSE)
  })
  
  
  # GRAPHIQUE 4 : TOP 15 DEPARTEMENTS
  
  output$graph_departement <- renderPlotly({
    
    data <- donnees_filtrees() %>%
      filter(!is.na(`Nom Département`)) %>%
      group_by(`Nom Département`) %>%
      summarise(
        consommation = sum(
          `Conso totale (MWh)`,
          na.rm = TRUE
        ),
        .groups = "drop"
      ) %>%
      arrange(desc(consommation)) %>%
      slice_head(n = 15)
    
    validate(
      need(
        nrow(data) > 0,
        "Aucune donnée disponible."
      )
    )
    
    p <- ggplot(
      data,
      aes(
        x = reorder(`Nom Département`, consommation),
        y = consommation / 1000000
      )
    ) +
      geom_col(
        fill = "#2878F0",
        width = 0.7
      ) +
      coord_flip() +
      labs(
        x = NULL,
        y = "Consommation (TWh)"
      ) +
      theme_minimal(base_size = 12) +
      theme(
        panel.grid.minor = element_blank(),
        panel.grid.major.y = element_blank()
      )
    
    ggplotly(p) %>%
      layout(
        margin = list(
          l = 130,
          r = 20,
          t = 15,
          b = 45
        ),
        paper_bgcolor = "white"
      ) %>%
      config(displayModeBar = FALSE)
  })
  
  
  # GRAPHIQUE 5 : COMPARAISON DES REGIONS
  
  output$graph_region <- renderPlotly({
    
    data <- donnees_filtrees() %>%
      filter(!is.na(`Nom Région`)) %>%
      group_by(`Nom Région`) %>%
      summarise(
        consommation = sum(
          `Conso totale (MWh)`,
          na.rm = TRUE
        ),
        .groups = "drop"
      ) %>%
      arrange(desc(consommation))
    
    validate(
      need(
        nrow(data) > 0,
        "Aucune donnée disponible."
      )
    )
    
    p <- ggplot(
      data,
      aes(
        x = reorder(`Nom Région`, consommation),
        y = consommation / 1000000
      )
    ) +
      geom_col(
        fill = "#F5AE32",
        width = 0.7
      ) +
      coord_flip() +
      labs(
        x = NULL,
        y = "Consommation (TWh)"
      ) +
      theme_minimal(base_size = 12) +
      theme(
        panel.grid.minor = element_blank(),
        panel.grid.major.y = element_blank()
      )
    
    ggplotly(p) %>%
      layout(
        margin = list(
          l = 130,
          r = 20,
          t = 15,
          b = 45
        ),
        paper_bgcolor = "white"
      ) %>%
      config(displayModeBar = FALSE)
  })
  
  
  # GRAPHIQUE 6 : ANALYSE SECTORIELLE
  
  output$graph_secteur_detail <- renderPlotly({
    
    data <- donnees_filtrees() %>%
      group_by(`CODE GRAND SECTEUR`) %>%
      summarise(
        consommation = sum(
          `Conso totale (MWh)`,
          na.rm = TRUE
        ),
        .groups = "drop"
      ) %>%
      arrange(desc(consommation))
    
    validate(
      need(
        nrow(data) > 0,
        "Aucune donnée disponible."
      )
    )
    
    p <- ggplot(
      data,
      aes(
        x = reorder(`CODE GRAND SECTEUR`, consommation),
        y = consommation / 1000000
      )
    ) +
      geom_col(
        fill = "#2878F0",
        width = 0.7
      ) +
      coord_flip() +
      labs(
        x = NULL,
        y = "Consommation (TWh)"
      ) +
      theme_minimal(base_size = 12) +
      theme(
        panel.grid.minor = element_blank(),
        panel.grid.major.y = element_blank()
      )
    
    ggplotly(p) %>%
      layout(
        margin = list(
          l = 130,
          r = 20,
          t = 15,
          b = 45
        ),
        paper_bgcolor = "white"
      ) %>%
      config(displayModeBar = FALSE)
  })
  
  
  # GRAPHIQUE 7 : EVOLUTION DES SECTEURS
  
  output$graph_secteur_annee <- renderPlotly({
    
    data <- donnees_filtrees() %>%
      filter(!is.na(annee)) %>%
      group_by(
        annee,
        `CODE GRAND SECTEUR`
      ) %>%
      summarise(
        consommation = sum(
          `Conso totale (MWh)`,
          na.rm = TRUE
        ),
        .groups = "drop"
      ) %>%
      mutate(
        consommation = consommation / 1000000
      )
    
    validate(
      need(
        nrow(data) > 0,
        "Aucune donnée disponible."
      )
    )
    
    p <- ggplot(
      data,
      aes(
        x = annee,
        y = consommation,
        color = `CODE GRAND SECTEUR`,
        group = `CODE GRAND SECTEUR`
      )
    ) +
      geom_line(linewidth = 1.1) +
      geom_point(size = 2) +
      labs(
        x = "Année",
        y = "Consommation (TWh)",
        color = "Secteur"
      ) +
      theme_minimal() +
      theme(
        legend.position = "bottom",
        panel.grid.minor = element_blank()
      )
    
    ggplotly(p) %>%
      layout(
        paper_bgcolor = "white",
        plot_bgcolor = "white",
        legend = list(
          orientation = "h",
          x = 0.5,
          xanchor = "center",
          y = -0.25
        )
      ) %>%
      config(displayModeBar = FALSE)
  })
  
  
  # TABLEAU INTERACTIF
  
  output$table_donnees <- renderDT({
    
    donnees_filtrees() %>%
      select(
        annee,
        FILIERE,
        `Nom Région`,
        `Nom Département`,
        `CODE GRAND SECTEUR`,
        `Nb sites`,
        `Conso totale (MWh)`,
        `Conso moyenne (MWh)`
      ) %>%
      datatable(
        options = list(
          pageLength = 10,
          scrollX = TRUE
        ),
        filter = "top",
        rownames = FALSE
      )
  })
  
  
  # TELECHARGEMENT CSV
  
  output$telecharger <- downloadHandler(
    
    filename = function() {
      paste0(
        "consommation_energie_",
        Sys.Date(),
        ".csv"
      )
    },
    
    content = function(file) {
      write_csv(
        donnees_filtrees(),
        file
      )
    }
  )
}


# 7. LANCEMENT DE L'APPLICATION
# ============================================================

shinyApp(
  ui = ui,
  server = server
)

