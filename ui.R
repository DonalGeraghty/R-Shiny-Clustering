library(shiny)

shinyUI(fluidPage(
    titlePanel(title="Kmeans Clustering Iris Data"),
    sidebarLayout(
        sidebarPanel(
            conditionalPanel(
                condition="input.conditionedPanels == 'Data'",
                helpText("This is a table of flower data with the column for species ommitted. Lets see if we can use clustering to find out how many species there are and identify which row belongs to which species for this table of data.")
            ),
            conditionalPanel(
                condition="input.conditionedPanels == 'Scree'",
                helpText("We have run PCA on the scaled data. The scree plot now shows us the variance in each of the components.")
            ),
            conditionalPanel(
                condition="input.conditionedPanels == 'PCA'",
                helpText("Here we see the first component accounts for 0.7331% of the variance."),
                helpText("The first two components account for 0.9599% of the variance")
            ),
            conditionalPanel(
                condition="input.conditionedPanels == 'Biplot'",
                helpText("The angles between the biplot show the correlation between variables. We can see petal width and petal length are highly correlated.")
            ),
            conditionalPanel(
                condition="input.conditionedPanels == 'Dendrogram'",
                selectInput("method", label = "dendrogram method.", choices = c("complete", "average"), selected = "complete"),
                helpText("Choosing the method complete gives the best results for this example."),
                sliderInput("ABline", "Add cutoff line", min=0, max=6, value=3, animate = TRUE, step = 0.1),
                helpText("At a cutoff height of 3 we can see that there are three clusters.")
            ),
            conditionalPanel(
                condition="input.conditionedPanels == 'Kmeans'",
                helpText("As petal length and width are highly correlated (as seen on our biplot) they would not be the best to plot. Instead plotting petal width against sepal width looks like it will give the best result. Try this and see how accurate is it in the accuracy tab then return here and plot more variables and different numbers of clusters."),
                selectInput("kmeansX", label = "X axis", choices = c("Sepal.Length" = 1, "Sepal.Width" = 2, "Petal.Length" = 3, "Petal.Width"=4), selected = 4),
                selectInput("kmeansY", label = "Y axis", choices = c("Sepal.Length" = 1, "Sepal.Width" = 2, "Petal.Length" = 3, "Petal.Width"=4), selected = 2),
                helpText("Choose the number of clusters."),
                sliderInput("numberClusters", "Select number of clusters", min=1, max=25, value=3, animate = TRUE),
                radioButtons("addCentroids", label = "Add centroids", choices = c("No", "Yes"), selected = "No"),
                radioButtons("colourCluster", label = "Colour by cluster", choices = c("No", "Yes"), selected = "No")
            ),
            conditionalPanel(
                condition="input.conditionedPanels == 'Accuracy'",
                helpText("Now lets see how we did.")
            ),
            conditionalPanel(
                condition="input.conditionedPanels == 'Histogram'",
                selectInput("histvar", label = "Select Variable", choices = c("Sepal.Length" = 1, "Sepal.Width" = 2, "Petal.Length" = 3, "Petal.Width"=4), selected = 3),
                sliderInput("histbin", "Select BINs", min=1, max=50, value=5),
                selectInput("histColour", label = "Colour points by", choices = c("Nothing" = 1, "Actual Cluster Assignments." = 2, "Our Cluster Assignments."=3), selected = 1)
            ),
            conditionalPanel(
                condition="input.conditionedPanels == 'Facets'",
                helpText("Finally lets look at the different species seperated out onto facets."),
                selectInput("facetx", label = "X axis", choices = c("Sepal.Length" = 1, "Sepal.Width" = 2, "Petal.Length" = 3, "Petal.Width"=4), selected = 3),
                selectInput("facety", label = "Y axis", choices = c("Sepal.Length" = 1, "Sepal.Width" = 2, "Petal.Length" = 3, "Petal.Width"=4), selected = 4),
                selectInput("facetColour", label = "Colour points by", choices = c("Actual Cluster Assignments." = 5, "Our Cluster Assignments."=6), selected = 5)
            )
        ),
        mainPanel(
            tabsetPanel(type="pills",
                        tabPanel("Data", tableOutput("table")),
                        tabPanel("Scree", plotOutput("scree")),
                        tabPanel("PCA", tableOutput("pca")),
                        tabPanel("Biplot", plotOutput("biplot")),
                        tabPanel("Dendrogram", plotOutput("dendrogram")),
                        tabPanel("Kmeans", plotOutput("kmeans")),
                        tabPanel("Accuracy", tableOutput("myAssign")),
                        tabPanel("Histogram", plotOutput("myhist")),
                        tabPanel("Facets", plotOutput("myfacet")),
                        id = "conditionedPanels" 
            )
        )
    )
))