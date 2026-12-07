## ----message=FALSE, warning=FALSE---------------------------------------------
slr_data <- read.csv("../course_data/slr_ex1.csv")
head(slr_data)

# Pearson correlation
round(cor(slr_data$BMI, slr_data$BP), 3)

# Fit model
fit1 <- lm(BP ~ BMI, data = slr_data)


## -----------------------------------------------------------------------------
#| code-fold: true
#| code-summary: "Show scatterplot code"
plot(slr_data$BMI, slr_data$BP,
     main = "BMI vs. Systolic Blood Pressure",
     xlab = "BMI (kg/m^2)",
     ylab = "Systolic BP (mmHg)",
     pch = 19, col = rgb(0.17, 0.43, 0.57, 0.75),
     bty = "l", las = 1)
grid(col = "#e5e7eb", lty = 1)
abline(fit1, col = "#d95f5f", lwd = 2.5)


## -----------------------------------------------------------------------------
summary(fit1)
confint(fit1)




## ----fig.width=8.5, fig.height=4.3--------------------------------------------
#| code-fold: true
#| code-summary: "Show diagnostic plot code"
par(mfrow = c(1, 2))
plot(fit1, which = 1, caption = "", main = "Residuals vs. Fitted",
     pch = 19, col = rgb(0.17, 0.43, 0.57, 0.7))
plot(fit1, which = 2, caption = "", main = "Normal Q-Q",
     pch = 19, col = rgb(0.17, 0.43, 0.57, 0.7))
par(mfrow = c(1, 1))

