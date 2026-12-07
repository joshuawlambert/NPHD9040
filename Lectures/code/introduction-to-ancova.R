## ----message=FALSE------------------------------------------------------------
library(ggplot2)
set.seed(123)
nonparallel_data <- data.frame(
  group = rep(c("Placebo", "Behavioral", "Drug"), each = 10),
  pre_stress = rnorm(30, 5, 1),
  post_stress = c(rnorm(10, 5, 1), rnorm(10, 7, 1), rnorm(10, 6, 1))
)

ggplot(nonparallel_data, aes(x = pre_stress, y = post_stress, color = group)) +
  geom_point() +
  geom_smooth(method = "lm", se = FALSE) +
  labs(title = "Non-Parallel Slopes (Weak Evidence for Equal Slopes)",
       x = "Pre-Stress Score (Covariate)", y = "Post-Stress Score")


## ----message=FALSE------------------------------------------------------------
ancova_data <- read.csv("../course_data/ancova_ex1.csv")
ancova_data$group <- as.factor(ancova_data$group)

ggplot(ancova_data, aes(x = pre_stress, y = post_stress, color = group)) +
  geom_point() +
  geom_smooth(method = "lm", se = FALSE) +
  labs(title = "Homogeneous Slopes with Group Differences (ancova_ex1.csv)",
       x = "Pre-Stress Score (Covariate)", y = "Post-Stress Score")


## ----message=FALSE, warning=FALSE---------------------------------------------
library(car)

# Test homogeneity of regression slopes
slope_model <- lm(post_stress ~ pre_stress * group, data = ancova_data)
Anova(slope_model, type = 2)


## ----message=FALSE, warning=FALSE---------------------------------------------
# Fit additive ANCOVA model
ancova_model <- lm(post_stress ~ pre_stress + group, data = ancova_data)
summary(ancova_model)

# Type II ANCOVA table
ancova_tab <- Anova(ancova_model, type = 2)
print(ancova_tab)

# Calculate partial eta-squared for pre_stress and group
ss_err <- ancova_tab["Residuals", "Sum Sq"]
partial_eta_sq <- ancova_tab[c("pre_stress", "group"), "Sum Sq"] /
  (ancova_tab[c("pre_stress", "group"), "Sum Sq"] + ss_err)
names(partial_eta_sq) <- c("pre_stress", "group")
cat("\nPartial Eta-Squared:\n")
round(partial_eta_sq, 3)

# Check residual normality
shapiro.test(residuals(ancova_model))


## ----eval=FALSE---------------------------------------------------------------
# # Install emmeans once in Console if needed: install.packages("emmeans")
# library(emmeans)
# adj_means <- emmeans(ancova_model, ~ group)
# print(adj_means)
# pairs(adj_means, adjust = "tukey")

