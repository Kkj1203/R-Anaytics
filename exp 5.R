install.packages("ggplot2")
install.packages("factoextra")

library(ggplot2)
library(factoextra)

data("iris")
iris_data <- iris[, 1:4]  #numeric columns

#Elbow method
set.seed(123)
fviz_nbclust(iris_data, kmeans, method = "wss") +
  geom_vline(xintercept = 3, linetype = 2) +
  labs(subtitle = "Elbow method for finding optimal k")

# k = 3 from Elbow method
set.seed(123)
kmeans_result <- kmeans(iris_data, centers = 3, nstart = 25)

# Clustering results
print(kmeans_result)

# Visualize
fviz_cluster(kmeans_result, data = iris_data,
             palette = c("#2E9FDF", "#00AFBB", "#E7B800"),
             geom = "point",
             ellipse.type = "euclid",
             star.plot = TRUE,
             ggtheme = theme_minimal())
