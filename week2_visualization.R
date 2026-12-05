# 1. Cleaned dataset load kora
df <- read.csv("titanic_cleaned.csv", stringsAsFactors = FALSE)

# 2. Bar Graph: Gender onujayi Survival count
barplot(table(df$Survived, df$Sex),
        beside = TRUE,
        col = c("salmon", "lightgreen"),
        main = "Bar Graph: Survival Count by Gender",
        xlab = "Gender",
        ylab = "Number of Passengers",
        legend = c("Not Survived (0)", "Survived (1)"))

# 3. Histogram: Passenger Age distribution
hist(df$Age,
     breaks = 15,
     main = "Histogram: Age Distribution of Passengers",
     xlab = "Age (Years)",
     ylab = "Frequency",
     col = "skyblue",
     border = "white")

# 4. Scatter Plot: Age vs Fare (Passenger Class onujayi color)
plot(df$Age, df$Fare,
     main = "Scatter Plot: Age vs Fare by Passenger Class",
     xlab = "Age (Years)",
     ylab = "Ticket Fare",
     col = as.factor(df$Pclass),
     pch = 19)
legend("topright",
       legend = paste("Pclass", sort(unique(df$Pclass))),
       col = 1:length(unique(df$Pclass)),
       pch = 19)

# 5. Line Chart: Fare trend across PassengerId
plot(df$PassengerId, df$Fare,
     type = "l",
     main = "Line Chart: Fare Trend Across Passenger Records",
     xlab = "Passenger ID",
     ylab = "Ticket Fare",
     col = "darkblue",
     lwd = 1.5)