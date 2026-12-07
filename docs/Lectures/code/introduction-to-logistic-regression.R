## ----eval=FALSE---------------------------------------------------------------
# # 1. Load dataset
# df <- read.csv("https://raw.githubusercontent.com/datasciencedojo/datasets/master/titanic.csv")
# head(df)
# 
# # 2. Set factor levels and reference categories
# df$Survived <- relevel(as.factor(df$Survived), ref = "0")      # 0 = died (reference), 1 = survived
# df$Pclass   <- relevel(as.factor(df$Pclass),   ref = "1")      # 1st class as reference
# df$Sex      <- relevel(as.factor(df$Sex),      ref = "female") # female as reference
# 
# # Check missingness in Age and factor levels
# table(Missing_Age = is.na(df$Age), Survived = df$Survived)
# levels(df$Survived)
# levels(df$Pclass)
# levels(df$Sex)
# 
# # 3. Fit multivariable logistic regression
# fit <- glm(Survived ~ Pclass + Sex + Age, family = "binomial", data = df)
# summary(fit)
# 
# # 4. Extract Odds Ratios and 95% Confidence Intervals
# or_table <- exp(cbind(OR = coef(fit), confint(fit)))
# round(or_table, 3)
# 
# # 5. Odds Ratio for a 10-year increase in Age (multiplicative!)
# or_age_10 <- exp(10 * coef(fit)["Age"])
# round(or_age_10, 3)
# 
# # 6. Check multicollinearity
# car::vif(fit)

