# 1. Cleaned dataset load kora
df <- read.csv("titanic_cleaned.csv", stringsAsFactors = FALSE)

# Target variable ke factor kora (0/1 classification)
df$Survived <- as.factor(df$Survived)
df$Sex <- as.factor(df$Sex)
df$Pclass <- as.factor(df$Pclass)

# 2. Hypothesis Testing & Normality / Correlation Check
# Normality test (Shapiro-Wilk test on sample of Age & Fare)
set.seed(42)
shapiro.test(sample(df$Age, 100))
shapiro.test(sample(df$Fare, 100))

# Hypothesis test: Male vs Female Fare difference (Wilcoxon rank-sum test)
wilcox.test(Fare ~ Sex, data = df)

# Chi-square test: Survival vs Gender association
chisq.test(table(df$Survived, df$Sex))

# Correlation between numeric variables
cor(df[, c("Age", "SibSp", "Parch", "Fare")], use = "complete.obs")

# 3. Train-Test Split & Cross-Validation Setup
n <- nrow(df)
train_idx <- sample(seq_len(n), size = floor(0.8 * n))
train_data <- df[train_idx, ]
test_data  <- df[-train_idx, ]

# 4. Predictive Model Building (Logistic Regression Classification)
model_logit <- glm(Survived ~ Pclass + Sex + Age + Fare + SibSp + Parch,
                   data = train_data,
                   family = binomial())

summary(model_logit)

# 5. Prediction, Confusion Matrix & Accuracy on Test Set
pred_prob <- predict(model_logit, newdata = test_data, type = "response")
pred_class <- ifelse(pred_prob > 0.5, 1, 0)
pred_class <- factor(pred_class, levels = c(0, 1))

conf_matrix <- table(Predicted = pred_class, Actual = test_data$Survived)
print(conf_matrix)

accuracy <- sum(diag(conf_matrix)) / sum(conf_matrix)
cat("Test Accuracy:", round(accuracy * 100, 2), "%\n")

# 6. Model Diagnostics (Residual plots)
par(mfrow = c(2, 2))
plot(model_logit)
par(mfrow = c(1, 1))