# 1. Dataset Load kora
df <- read.csv("tested.csv", stringsAsFactors = FALSE, na.strings = c("", "NA"))

# 2. Exploratory Data Analysis (Structure & Summary)
str(df)
summary(df)
colSums(is.na(df)) # Kothay koto missing value ache dekha

# 3. Data Cleaning: Missing Values Handle kora
# Age (numerical) -> Median diye fill kora
df$Age[is.na(df$Age)] <- median(df$Age, na.rm = TRUE)

# Fare (numerical) -> Median diye fill kora (tested.csv-te 1ta missing value thake)
df$Fare[is.na(df$Fare)] <- median(df$Fare, na.rm = TRUE)

# Embarked (categorical) -> Kono missing value thakle 'S' diye fill kora
df$Embarked[is.na(df$Embarked)] <- "S"

# Cabin column-e onek beshi missing value thakay drop kora holo
df$Cabin <- NULL

# 4. Outlier Detection (Fare column-er boxplot)
boxplot(df$Fare, main = "Outlier Detection in Fare", col = "lightblue", ylab = "Fare")

# 5. Normalization (Min-Max scaling on Age & Fare)
min_max_norm <- function(x) {
  (x - min(x)) / (max(x) - min(x))
}
df$Age_Normalized <- min_max_norm(df$Age)
df$Fare_Normalized <- min_max_norm(df$Fare)

# 6. Encoding Categorical Variables (Sex & Embarked ke numeric/factor kora)
df$Sex_Encoded <- as.numeric(factor(df$Sex))           # female = 1, male = 2
df$Embarked_Encoded <- as.numeric(factor(df$Embarked)) # C = 1, Q = 2, S = 3

# 7. Descriptive Statistics & Correlation
numeric_cols <- df[, c("Survived", "Pclass", "Age", "SibSp", "Parch", "Fare")]
cor(numeric_cols)

# 8. Visualizations (2ti chart)
hist(df$Age, main = "Passenger Age Distribution", xlab = "Age", col = "skyblue", border = "white")
barplot(table(df$Survived, df$Sex), beside = TRUE, col = c("salmon", "lightgreen"),
        main = "Survival Count by Gender", xlab = "Gender", legend = c("Not Survived", "Survived"))

# 9. Cleaned dataset save kora
write.csv(df, "titanic_cleaned.csv", row.names = FALSE)
