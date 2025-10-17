data("mtcars")

head(mtcars)
summary(mtcars)

aggregate(mpg ~ cyl, data = mtcars, mean)

# Correlation between mpg and hp
cor(mtcars$mpg, mtcars$hp)

# Linear Regression model: mpg ~ wt + hp
model <- lm(mpg ~ wt + hp, data = mtcars)
summary(model)
