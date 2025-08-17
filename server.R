library(shiny)
library(ggplot2)
shinyServer(
    function(input, output) {
        
        #view first n rows of data
        output$table = renderTable({
            head(iris[,-5], n=50)
        })
        
        #plot the principle components in scree plot
        output$scree = renderPlot({
            log.ir <- log(iris[, 1:4])
            ir.pca <- prcomp(log.ir, center = TRUE, scale. = TRUE) 
            plot(ir.pca, type = "l")
        })
        
        #PCA summary
        output$pca = renderTable({
            log.ir <- log(iris[, 1:4])
            ir.pca <- prcomp(log.ir, center = TRUE, scale. = TRUE) 
            summary(ir.pca)
        })
        
        #Biplot
        output$biplot = renderPlot({
            log.ir <- log(iris[, 1:4])
            ir.pca <- prcomp(log.ir, center = TRUE, scale. = TRUE) 
            biplot(ir.pca, col = c("gray", "black"))
        })
        
        #plot the dendrogram
        output$dendrogram = renderPlot({
            clusters <- hclust(dist(iris[, 3:4]), method=input$method)
            plot(clusters)
            abline(h=input$ABline, col = "red")
        })
        
        #kmeans clustering
        output$kmeans = renderPlot({
            x = as.numeric(input$kmeansX)
            y = as.numeric(input$kmeansY)
            xAxis = as.character(colnames(iris)[x])
            yAxis = as.character(colnames(iris)[y])
            kData <- data.frame(iris[,x], iris[,y])
            kmeansObj <- kmeans(kData, centers = input$numberClusters)
            if(input$colourCluster == "No"){
                plot(iris[,x], iris[,y], xlab = xAxis, ylab = yAxis)
            }else{
                plot(iris[,x], iris[,y], col = kmeansObj$cluster, xlab = xAxis, ylab = yAxis)
            }
            if(input$addCentroids == "Yes"){
                points(kmeansObj$centers, cex=3, pch=3)
            }
        })
        
        #plotting
        output$myAssign = renderTable({
            
            # variables taken from previous slide
            x = as.numeric(input$kmeansX)
            y = as.numeric(input$kmeansY)
            kData <- data.frame(iris[,x], iris[,y])
            kmeansObj <- kmeans(kData, centers = input$numberClusters)
            
            # plotting assignments with actual results
            table(kmeansObj$cluster, iris$Species)
        })
        
        #plotting histogram
        output$myhist = renderPlot({
            #building the dataset with cluster column user made.
            x = as.numeric(input$kmeansX)
            y = as.numeric(input$kmeansY)
            kData <- data.frame(iris[,x], iris[,y])
            kmeansObj <- kmeans(kData, centers = input$numberClusters)
            data <- data.frame(iris,kmeansObj$cluster)
            colnames(data)[6]<-"Cluster"
            data$Cluster<-as.factor(data$Cluster)
            
            # plotting histogram
            x = as.numeric(input$histColour)
            colm <- as.numeric(input$histvar)
            xAxis = as.character(colnames(iris)[colm])
            if(x == 1){
                qplot(data[,colm], data=data, bins=input$histbin) + xlab(xAxis)
            }else if(x == 2){
                qplot(data[,colm], data=data, fill=Species, bins=input$histbin) + xlab(xAxis)
            }else if(x == 3){
                qplot(data[,colm], data=data, fill=Cluster, bins=input$histbin) + xlab(xAxis)
            }
        })
        
        #plot the facets
        output$myfacet = renderPlot({
            x = as.numeric(input$facetx)
            y = as.numeric(input$facety)
            xAxis = as.character(colnames(iris)[x])
            yAxis = as.character(colnames(iris)[y])
            
            kData <- data.frame(iris[,x], iris[,y])
            kmeansObj <- kmeans(kData, centers = input$numberClusters)
            data <- data.frame(iris,kmeansObj$cluster)
            colnames(data)[6]<-"Cluster"
            data$Cluster<-as.factor(data$Cluster)
            
            cluster<-data[,as.numeric(input$facetColour)]
            qplot(iris[,x],iris[,y],data=iris,facets = .~Species, colour = cluster) + xlab(xAxis) + ylab(yAxis)
        })
        
    }
)