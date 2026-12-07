## ----message=FALSE, warning=FALSE---------------------------------------------
coffee <- read.csv("../course_data/coffee_data.csv")
coffee$Grind <- as.factor(coffee$Grind)
coffee$Temperature <- as.factor(coffee$Temperature)

head(coffee)
table(coffee$Grind, coffee$Temperature)

# Cell means across Grind x Temperature
aggregate(Strength ~ Grind + Temperature, data = coffee, FUN = mean)


## -----------------------------------------------------------------------------
#| code-fold: true
#| code-summary: "Show interaction plot code"
interaction.plot(
  x.factor = coffee$Grind,
  trace.factor = coffee$Temperature,
  response = coffee$Strength,
  fun = mean,
  type = "b",
  pch = c(19, 17),
  col = c("#2c6e91", "#d95f5f"),
  lwd = 2.4,
  las = 1,
  bty = "l",
  xlab = "Coffee Grind",
  ylab = "Mean Brew Strength",
  trace.label = "Temperature",
  main = "Interaction Plot: Grind x Temperature on Coffee Strength"
)
grid(col = "#e5e7eb", lty = 1)


## ----message=FALSE, warning=FALSE---------------------------------------------
model <- aov(Strength ~ Grind * Temperature, data = coffee)
summary(model)

# Check residual normality and homogeneity of variances
shapiro.test(residuals(model))
car::leveneTest(Strength ~ Grind * Temperature, data = coffee)




## -----------------------------------------------------------------------------
tk <- TukeyHSD(model)
tk




## ----eval=FALSE---------------------------------------------------------------
# set.seed(2027)
# bp_study <- data.frame(
#   Dosage = as.factor(rep(c("Low", "High"), each = 30)),
#   Diet   = as.factor(rep(rep(c("Control", "Low-Sodium"), each = 15), times = 2))
# )
# bp_study$BP <- 142 -
#   ifelse(bp_study$Dosage == "High", 8, 0) -
#   ifelse(bp_study$Diet == "Low-Sodium", 6, 0) -
#   ifelse(bp_study$Dosage == "High" & bp_study$Diet == "Low-Sodium", 7, 0) +
#   rnorm(60, mean = 0, sd = 5)
# 
# bp_model <- aov(BP ~ Dosage * Diet, data = bp_study)
# summary(bp_model)
# interaction.plot(bp_study$Dosage, bp_study$Diet, bp_study$BP,
#                  xlab = "Dosage", ylab = "Mean Systolic BP", trace.label = "Diet")
# TukeyHSD(bp_model)

