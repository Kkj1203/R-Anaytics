install.packages("recommenderlab")
install.packages("ggplot2")

library(recommenderlab)
library(ggplot2)

# Load MovieLens 100k dataset
data("MovieLense")
movie_data <- MovieLense

# Convert to data frame for analysis
ratings <- as(movie_data, "data.frame")
head(ratings)

cat("\nNumber of rows in dataset:", nrow(ratings), "\n")

# Compute average rating per movie
avg_ratings <- aggregate(rating ~ item, data = ratings, FUN = mean)
num_ratings <- aggregate(rating ~ item, data = ratings, FUN = length)

movies_summary <- merge(avg_ratings, num_ratings, by = "item")
colnames(movies_summary) <- c("MovieID", "AvgRating", "NumRatings")

head(movies_summary, 10)

# Linear Regression
# Predict average rating from number of ratings
model <- lm(AvgRating ~ NumRatings, data = movies_summary)
summary(model)

# Plot regression line
ggplot(movies_summary, aes(x = NumRatings, y = AvgRating)) +
  geom_point(alpha = 0.6, color = "blue") +
  geom_smooth(method = "lm", col = "red") +
  labs(title = "Linear Regression: Avg Rating vs Num Ratings",
       x = "Number of Ratings", y = "Average Rating")
