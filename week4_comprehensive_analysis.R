# ============================================================
# WEEK 4: COMPREHENSIVE TITANIC DATA ANALYSIS PIPELINE IN R
# ============================================================

# 1. Load Raw Dataset
df <- read.csv("tested.csv", stringsAsFactors = FALSE, na.strings = c("", "NA"))
cat("Raw Dataset Dimensions:", dim(df), "\n")
print(colSums(is.na(df)))

# 2. Data Cleaning & Preprocessing (Week 1)
df$Age[is.na(df$Age)] <- median(df$Age, na.rm = TRUE)
df$Fare[is.na(df$Fare)] <- median(df$Fare, na.rm = TRUE)
df$Embarked[is.na(df$Embarked)] <- "S"
df$Cabin <- NULL

min_max_norm <- function(x) {
  (x - min(x)) / (max(x) - min(x))
}
df$Age_Norm <- min_max_norm(df$Age)
df$Fare_Norm <- min_max_norm(df$Fare)

df$Survived_f <- as.factor(df$Survived)
df$Sex_f <- as.factor(df$Sex)
df$Pclass_f <- as.factor(df$Pclass)
df$Embarked_f <- as.factor(df$Embarked)

# 3. Key Visualizations (Week 2)
par(mfrow = c(2, 2))
barplot(table(df$Survived_f, df$Sex_f), beside = TRUE,
        col = c("salmon", "lightgreen"),
        main = "Survival by Gender", xlab = "Gender",
        legend = c("No (0)", "Yes (1)"))

hist(df$Age, breaks = 15, col = "skyblue", border = "white",
     main = "Age Distribution", xlab = "Age")

plot(df$Age, df$Fare, col = as.numeric(df$Pclass_f), pch = 19,
     main = "Age vs Fare by Pclass", xlab = "Age", ylab = "Fare")

plot(df$PassengerId, df$Fare, type = "l", col = "darkblue",
     main = "Fare Trend Across Records", xlab = "PassengerId", ylab = "Fare")
par(mfrow = c(1, 1))

# 4. Statistical Testing & Predictive Modeling (Week 3)
print(chisq.test(table(df$Survived_f, df$Sex_f)))
print(wilcox.test(Fare ~ Sex_f, data = df))

set.seed(42)
idx <- sample(seq_len(nrow(df)), size = floor(0.8 * nrow(df)))
train_df <- df[idx, ]
test_df  <- df[-idx, ]

model_final <- glm(Survived_f ~ Pclass_f + Sex_f + Age + Fare + SibSp + Parch,
                   data = train_df, family = binomial())
print(summary(model_final))

pred_prob <- predict(model_final, newdata = test_df, type = "response")
pred_cls  <- factor(ifelse(pred_prob > 0.5, 1, 0), levels = c(0, 1))
cm <- table(Predicted = pred_cls, Actual = test_df$Survived_f)
print(cm)

acc <- sum(diag(cm)) / sum(cm)
cat("Final Model Test Accuracy:", round(acc * 100, 2), "%\n")

# Save final dataset
write.csv(df, "titanic_final_processed.csv", row.names = FALSE)