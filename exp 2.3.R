write.csv(iris, "iris.csv", row.names = FALSE)
iris_data <- read.csv("iris.csv")

species_colors <- as.numeric(factor(iris_data$Species))

plot(iris_data$Sepal.Length, iris_data$Petal.Length,
     col = species_colors,
     pch = 19,
     xlab = "Sepal Length",
     ylab = "Petal Length",
     main = "Sepal vs Petal Length by Species")

legend("bottomright",
       legend = levels(factor(iris_data$Species)),
       col = 1:3,
       pch = 19)