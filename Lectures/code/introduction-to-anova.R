## ----eval=FALSE---------------------------------------------------------------
# # Nonparametric alternative to one-way ANOVA (using the data frame created below)
# kw_model <- kruskal.test(stress ~ group, data = stress_data)
# print(kw_model)


## ----eval=FALSE---------------------------------------------------------------
# # Example boxplot in R
# data <- data.frame(
#     group = rep(c("Placebo", "Behavioral", "Drug"), each = 10),
#     stress = c(rnorm(10, 5, 1), rnorm(10, 7, 1), rnorm(10, 6, 1))
# )
# 
# # Basic boxplot
# boxplot(stress ~ group,
#     data = data,
#     main = "Boxplot of Stress Scores",
#     xlab = "Group",
#     ylab = "Stress Score",
#     col = c("lightblue", "lightgreen", "lightcoral")
# )
# 
# # Add individual points
# stripchart(stress ~ group,
#     data = data,
#     vertical = TRUE,
#     method = "jitter",
#     add = TRUE,
#     pch = 19,
#     col = "darkgray"
# )


## ----eval=FALSE---------------------------------------------------------------
# # Fit ANOVA model
# model <- aov(stress ~ group, data = data)
# 
# # View results
# summary(model)
# 
# # The output shows:
# # - Df: Degrees of freedom
# # - Sum Sq: Sum of squares
# # - Mean Sq: Mean squares
# # - F value: F statistic
# # - Pr(>F): P-value


## ----eval=FALSE---------------------------------------------------------------
# # Extract F-statistic
# f_stat <- summary(model)[[1]]$`F value`[1]
# 
# # Extract p-value
# p_value <- summary(model)[[1]]$`Pr(>F)`[1]
# 
# # Print results
# cat("F-statistic:", f_stat, "\n")
# cat("P-value:", p_value, "\n")


## ----eval=FALSE---------------------------------------------------------------
# # Check normality of model residuals (p > 0.05 suggests normality is met)
# shapiro.test(residuals(model))
# 
# # Q-Q plot for normality of residuals
# qqnorm(residuals(model))
# qqline(residuals(model), col = "red")
# 
# # Check homogeneity of variance (p > 0.05 suggests equal variances are met)
# library(car)
# leveneTest(stress ~ group, data = data)
# 
# # Alternative test for homogeneity of variance (base R, no extra package needed)
# bartlett.test(stress ~ group, data = data)
# 
# # Diagnostic plots
# par(mfrow = c(2, 2))
# plot(model)
# par(mfrow = c(1, 1))


## ----eval=FALSE---------------------------------------------------------------
# # Tukey HSD post-hoc test
# tukey_result <- TukeyHSD(model)
# print(tukey_result)
# 
# # Plot the results
# plot(tukey_result)
# 
# # The output shows:
# # - diff: Difference in means
# # - lwr, upr: 95% confidence interval
# # - p adj: Adjusted p-value


## ----eval=FALSE---------------------------------------------------------------
# # Pairwise t-tests with Bonferroni adjustment
# pairwise.t.test(data$stress, data$group, p.adjust.method = "bonferroni")


## ----message=FALSE, warning=FALSE---------------------------------------------
library(car)

set.seed(456)
pain_data <- data.frame(
  patient_id = 1:60,
  treatment = factor(rep(c("Standard", "Physical Therapy", "Medication"), each = 20)),
  pain_reduction = c(
    rnorm(20, mean = 2.5, sd = 1.2),
    rnorm(20, mean = 4.2, sd = 1.3),
    rnorm(20, mean = 3.8, sd = 1.1)
  )
)

# Group means and SDs
aggregate(pain_reduction ~ treatment, data = pain_data,
          FUN = function(x) c(n = length(x), Mean = round(mean(x), 2), SD = round(sd(x), 2)))


## -----------------------------------------------------------------------------
#| code-fold: true
#| code-summary: "Show plot code"
boxplot(pain_reduction ~ treatment,
        data = pain_data,
        main = "Pain Reduction by Treatment Group",
        xlab = "Treatment",
        ylab = "Pain Reduction (points)",
        col = c("#dceaf7", "#d8efe3", "#fbe0dc"),
        border = "#334155",
        las = 1,
        frame.plot = FALSE)
grid(nx = NA, ny = NULL, col = "#e5e7eb", lty = 1)
stripchart(pain_reduction ~ treatment,
           data = pain_data,
           vertical = TRUE,
           method = "jitter",
           add = TRUE,
           pch = 19,
           col = rgb(0.2, 0.25, 0.35, 0.55))


## -----------------------------------------------------------------------------
anova_model <- aov(pain_reduction ~ treatment, data = pain_data)
anova_summary <- summary(anova_model)
anova_summary

# Eta-squared (proportion of variance explained)
ss_between <- anova_summary[[1]]$`Sum Sq`[1]
ss_total   <- sum(anova_summary[[1]]$`Sum Sq`)
round(ss_between / ss_total, 3)




## ----fig.height=6-------------------------------------------------------------
# Normality of model residuals (NOT pooled outcome!)
shapiro.test(residuals(anova_model))

# Homogeneity of variance across groups
leveneTest(pain_reduction ~ treatment, data = pain_data)


## ----fig.height=6-------------------------------------------------------------
#| code-fold: true
#| code-summary: "Show diagnostic plot code"
par(mfrow = c(2, 2))
plot(anova_model)
par(mfrow = c(1, 1))


## -----------------------------------------------------------------------------
# Tukey's HSD pairwise comparisons
tukey_results <- TukeyHSD(anova_model)
tukey_results

# Bonferroni-adjusted pairwise t-tests (alternative)
pairwise.t.test(pain_data$pain_reduction, pain_data$treatment,
                p.adjust.method = "bonferroni")




## -----------------------------------------------------------------------------
#| code-fold: true
#| code-summary: "Show Tukey CI plot code"
par(mar = c(5, 11, 3, 2))
plot(tukey_results, las = 1, col = "#2c6e91")
par(mar = c(5, 4, 4, 2) + 0.1)

