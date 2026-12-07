## ----message=FALSE, warning=FALSE---------------------------------------------
library(car)

mlr_data <- read.csv("../course_data/mlr_ex1.csv")
head(mlr_data)

# Correlation matrix (scan the Recovery_Time column for strongest bivariate associations)
round(cor(mlr_data), 2)




## -----------------------------------------------------------------------------
fit <- lm(Recovery_Time ~ Age + Medication_Adherence + Physiotherapy_Sessions,
          data = mlr_data)
summary(fit)
confint(fit)






## -----------------------------------------------------------------------------
# Multicollinearity (VIF < 5 indicates no concern) and residual normality (p > 0.05)
vif(fit)
shapiro.test(residuals(fit))


## ----fig.height=6-------------------------------------------------------------
#| code-fold: true
#| code-summary: "Show 2x2 diagnostic plot code"
par(mfrow = c(2, 2))
plot(fit)
par(mfrow = c(1, 1))


## ----eval=FALSE---------------------------------------------------------------
# mlr_data2 <- read.csv("../course_data/mlr_ex2.csv")
# round(cor(mlr_data2), 2)
# 
# fit2 <- lm(Heart_Health_Index ~ Exercise_Frequency + Diet_Quality + Sleep_Duration,
#            data = mlr_data2)
# summary(fit2)
# confint(fit2)
# car::vif(fit2)
# 
# par(mfrow = c(2, 2))
# plot(fit2)
# par(mfrow = c(1, 1))

