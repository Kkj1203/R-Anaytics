setwd("C:/Users/kkj/Desktop/engineering_needs/DATA ANALYTICS/Random Datasets")
getwd()
cars_data <- read.csv("Cars Datasets 2025.csv")

cat("Top 10 rows:\n")
print(head(cars_data, 10))
cat("\nBottom 10 rows:\n")
print(tail(cars_data, 10))

cat("\nNumber of rows in the dataset:\n")
print(nrow(cars_data))

line_count <- length(readLines("Cars Datasets 2025.csv"))
cat("\nNumber of lines in the file:\n")
print(line_count)

cat_cols <- sapply(cars_data, is.character)
cars_data[cat_cols] <- lapply(cars_data[cat_cols], as.factor)
str(cars_data)

install.packages("ggplot2")
library(ggplot2)
ggplot(cars_data, aes(x = Fuel.Types, fill = Fuel.Types)) +
  geom_bar() +
  labs(x = "Fuel Type", y = "Count") +
  theme_minimal() +
  theme(axis.text.x = element_text(angle = 60, hjust = 1))
