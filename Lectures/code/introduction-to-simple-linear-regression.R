## ----message=FALSE, warning=FALSE---------------------------------------------
# 1. Load data and calculate Pearson correlation
slr_data <- read.csv("../course_data/slr_ex1.csv")
head(slr_data)
cor(slr_data$BMI, slr_data$BP)

# 2. Fit Simple Linear Regression
fit1 <- lm(BP ~ BMI, data = slr_data)
summary(fit1)
confint(fit1)

# 3. Scatterplot with fitted regression line
plot(slr_data$BMI, slr_data$BP,
     main = "BMI vs. Systolic Blood Pressure",
     xlab = "BMI (kg/m^2)",
     ylab = "Systolic BP (mmHg)",
     pch = 19, col = "steelblue")
abline(fit1, col = "firebrick", lwd = 2)

# 4. Diagnostic plots (Residuals vs. Fitted and Normal Q-Q)
par(mfrow = c(1, 2))
plot(fit1, which = 1, caption = "", main = "Residuals vs. Fitted")
plot(fit1, which = 2, caption = "", main = "Normal Q-Q")
par(mfrow = c(1, 1))

