## ----message=FALSE, warning=FALSE---------------------------------------------
# 1. Load data and convert factors
coffee <- read.csv("../course_data/coffee_data.csv")
coffee$Grind <- as.factor(coffee$Grind)
coffee$Temperature <- as.factor(coffee$Temperature)

str(coffee)
table(coffee$Grind, coffee$Temperature)

# 2. Cell means using aggregate()
aggregate(Strength ~ Grind + Temperature, data = coffee, FUN = mean)

# 3. Interaction plot (non-parallel lines suggest an interaction)
interaction.plot(
  x.factor = coffee$Grind,
  trace.factor = coffee$Temperature,
  response = coffee$Strength,
  fun = mean,
  type = "b",
  pch = c(19, 17),
  col = c("steelblue", "firebrick"),
  lwd = 2,
  xlab = "Coffee Grind",
  ylab = "Mean Brew Strength",
  trace.label = "Temperature",
  main = "Interaction Plot: Grind x Temperature on Coffee Strength"
)

# 4. Fit Two-Way ANOVA with interaction (Grind * Temperature = Grind + Temperature + Grind:Temperature)
model <- aov(Strength ~ Grind * Temperature, data = coffee)
summary(model)

# 5. Check residual normality and homogeneity of variances
shapiro.test(residuals(model))
car::leveneTest(Strength ~ Grind * Temperature, data = coffee)

# 6. Post-hoc Tukey HSD comparisons (focus on Grind:Temperature when interaction is significant)
TukeyHSD(model)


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

