# K-means Clustering Iris Data - R Shiny Application

## Overview

This is an interactive R Shiny application that demonstrates **K-means clustering** on the classic Iris dataset. The application serves as an educational tool for learning about clustering algorithms, principal component analysis (PCA), and data visualization techniques in R.

## Live Application

🌐 **The application is hosted and accessible at:** [https://donalgeraghty.shinyapps.io/Clustering_Iris_Data/](https://donalgeraghty.shinyapps.io/Clustering_Iris_Data/)

## Features

### Interactive Analysis Tabs

1. **Data Tab**
   - Displays the Iris dataset (species column omitted)
   - Shows the first 50 rows of data
   - Allows users to explore the raw data before clustering

2. **Scree Tab**
   - PCA scree plot showing variance explained by each component
   - Helps determine optimal number of principal components

3. **PCA Tab**
   - Summary statistics from principal component analysis
   - Shows variance explained by each component

4. **Biplot Tab**
   - Visualizes correlations between variables
   - Helps identify which variables are most important for clustering

5. **Dendrogram Tab**
   - Hierarchical clustering dendrogram
   - Adjustable clustering method (complete, average)
   - Interactive cutoff line to determine optimal number of clusters

6. **Kmeans Tab**
   - Interactive K-means clustering
   - Customizable X and Y axis variables
   - Adjustable number of clusters (1-25)
   - Option to show centroids and color by cluster

7. **Accuracy Tab**
   - Compares clustering results with actual species
   - Confusion matrix showing clustering performance

8. **Histogram Tab**
   - Variable distribution analysis
   - Color coding by actual species or cluster assignments
   - Adjustable bin sizes

9. **Facets Tab**
   - Species separation visualization
   - Side-by-side comparison of actual vs. predicted clusters

## Prerequisites

Before running this application, ensure you have the following installed:

- **R** (version 3.5.0 or higher)
- **RStudio** (recommended for development)
- **Required R packages** (see Installation section)

## Installation

### 1. Install Required R Packages

Open R or RStudio and run the following commands:

```r
# Install required packages
install.packages("shiny")
install.packages("ggplot2")

# Load packages
library(shiny)
library(ggplot2)
```

### 2. Clone or Download the Project

```bash
git clone <repository-url>
cd Clustering
```

Or download the project files directly to your local machine.

## Running the Application

### Option 1: Run from RStudio

1. Open the project in RStudio by double-clicking `Clustering.Rproj`
2. Open `ui.R` or `server.R` in the editor
3. Click the "Run App" button in the top-right corner of the editor
4. Choose "Run in Viewer Pane" or "Run in New Window"

### Option 2: Run from R Console

1. Navigate to the project directory in R:
```r
setwd("path/to/Clustering")
```

2. Run the application:
```r
shiny::runApp()
```

### Option 3: Run Specific Files

```r
shiny::runApp("path/to/Clustering")
```

## Usage Instructions

### Getting Started

1. **Explore the Data**: Start with the "Data" tab to understand the Iris dataset
2. **Understand Structure**: Use the "Scree" and "PCA" tabs to analyze data variance
3. **Visualize Correlations**: Check the "Biplot" to see variable relationships
4. **Choose Clustering Method**: Use "Dendrogram" to determine optimal cluster number
5. **Perform Clustering**: Go to "Kmeans" tab to run clustering algorithms
6. **Evaluate Results**: Check "Accuracy" to compare with actual species
7. **Visualize Results**: Use "Histogram" and "Facets" for detailed analysis

### Clustering Parameters

- **X and Y Axis**: Choose which variables to plot (Sepal Length/Width, Petal Length/Width)
- **Number of Clusters**: Adjust from 1 to 25 clusters
- **Centroids**: Toggle to show/hide cluster centers
- **Color by Cluster**: Toggle to color points by cluster assignment

### Best Practices

- Start with 3 clusters (the known number of Iris species)
- Use Petal Width vs Sepal Width for best clustering results
- Compare results with actual species in the Accuracy tab
- Experiment with different variable combinations

## Technical Details

### Data Source
- **Dataset**: Built-in R `iris` dataset
- **Features**: 4 numerical variables (Sepal Length/Width, Petal Length/Width)
- **Samples**: 150 observations
- **Species**: 3 (Setosa, Versicolor, Virginica)

### Algorithms Used
- **K-means Clustering**: Main clustering algorithm
- **Principal Component Analysis (PCA)**: Dimensionality reduction
- **Hierarchical Clustering**: Dendrogram visualization
- **Log Transformation**: Applied to data before PCA

### R Packages
- `shiny`: Web application framework
- `ggplot2`: Data visualization
- Base R functions for clustering and PCA

## File Structure

```
Clustering/
├── README.md              # This file
├── Clustering.Rproj       # RStudio project file
├── ui.R                   # User interface definition
├── server.R               # Server logic and computations
├── rsconnect/             # Deployment configuration
└── *.png                  # Generated plots
```

## Deployment

The application is deployed on **Shinyapps.io** and can be accessed at:
[https://donalgeraghty.shinyapps.io/Clustering_Iris_Data/](https://donalgeraghty.shinyapps.io/Clustering_Iris_Data/)

### Deploying Your Own Version

1. Install the `rsconnect` package:
```r
install.packages("rsconnect")
```

2. Configure your Shinyapps.io account:
```r
rsconnect::setAccountInfo(name='<ACCOUNT>', token='<TOKEN>', secret='<SECRET>')
```

3. Deploy the application:
```r
rsconnect::deployApp()
```

## Contributing

This is an educational project demonstrating clustering techniques. Feel free to:
- Modify parameters and algorithms
- Add new visualization methods
- Improve the user interface
- Extend to other datasets

## License

This project is open source and available for educational purposes.

## Contact

For questions or suggestions about this clustering application, please refer to the live application at [https://donalgeraghty.shinyapps.io/Clustering_Iris_Data/](https://donalgeraghty.shinyapps.io/Clustering_Iris_Data/).

---

**Note**: This application is designed for educational purposes to demonstrate clustering algorithms and data visualization techniques in R. The Iris dataset is a classic example in machine learning and statistics.
