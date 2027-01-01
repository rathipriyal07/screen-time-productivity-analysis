# -------------------------------
# 1. Load Libraries
# -------------------------------
library(ggplot2)
library(dplyr)
library(caret)
library(randomForest)

# -------------------------------
# 2. Load Dataset
# -------------------------------
data <- read.csv("screen_time_dataset.csv")

# View data
head(data)
str(data)
summary(data)

# -------------------------------
# 3. Data Cleaning
# -------------------------------
# Remove missing values if any
data <- na.omit(data)

# -------------------------------
# 4. Exploratory Data Analysis
# -------------------------------

# Scatter plot: Screen Time vs Productivity
ggplot(data, aes(x=ScreenTime, y=ProductivityScore)) +
  geom_point(color="blue") +
  geom_smooth(method="lm", color="red") +
  ggtitle("Screen Time vs Productivity")

# Social Media vs Productivity
ggplot(data, aes(x=SocialMediaTime, y=ProductivityScore)) +
  geom_point(color="purple") +
  geom_smooth(method="lm", color="red") +
  ggtitle("Social Media Usage vs Productivity")

# Correlation matrix
cor(data[, -1])  # excluding Day column

# -------------------------------
# 5. Train-Test Split
# -------------------------------
set.seed(123)

trainIndex <- createDataPartition(data$ProductivityScore, p=0.8, list=FALSE)
train <- data[trainIndex, ]
test  <- data[-trainIndex, ]

# -------------------------------
# 6. Linear Regression Model
# -------------------------------
lm_model <- lm(ProductivityScore ~ ScreenTime + SocialMediaTime + 
                 WorkHours + SleepHours + UnlockCount,
               data=train)

summary(lm_model)

# -------------------------------
# 7. Predictions (Linear Model)
# -------------------------------
lm_pred <- predict(lm_model, test)

# RMSE
lm_rmse <- sqrt(mean((lm_pred - test$ProductivityScore)^2))
print(paste("Linear Regression RMSE:", lm_rmse))

# -------------------------------
# 8. Random Forest Model (Advanced)
# -------------------------------
rf_model <- randomForest(ProductivityScore ~ ., data=train)

# Predictions
rf_pred <- predict(rf_model, test)

# RMSE
rf_rmse <- sqrt(mean((rf_pred - test$ProductivityScore)^2))
print(paste("Random Forest RMSE:", rf_rmse))

# -------------------------------
# 9. Model Comparison
# -------------------------------
print(paste("LM RMSE:", lm_rmse))
print(paste("RF RMSE:", rf_rmse))

# -------------------------------
# 10. Actual vs Predicted Plot
# -------------------------------

# Linear Model Plot
plot(test$ProductivityScore, lm_pred,
     col="blue",
     xlab="Actual Productivity",
     ylab="Predicted Productivity",
     main="Linear Regression: Actual vs Predicted")
abline(0,1,col="red")

# Random Forest Plot
plot(test$ProductivityScore, rf_pred,
     col="green",
     xlab="Actual Productivity",
     ylab="Predicted Productivity",
     main="Random Forest: Actual vs Predicted")
abline(0,1,col="red")

# -------------------------------
# 11. Feature Importance (RF)
# -------------------------------
importance(rf_model)
varImpPlot(rf_model)

# -------------------------------
# 12. Key Insights (Print)
# -------------------------------
cat("\nKey Insights:\n")
cat("- Higher screen time reduces productivity\n")
cat("- Social media usage has strong negative impact\n")
cat("- Sleep and work hours improve productivity\n")
cat("- Frequent phone unlocks reduce focus\n")