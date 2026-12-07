## ----message=FALSE------------------------------------------------------------
#| code-fold: true
#| code-summary: "Show plot code"
library(ggplot2)
set.seed(123)
nonparallel_data <- data.frame(
  group = rep(c("Placebo", "Behavioral", "Drug"), each = 10),
  pre_stress = rnorm(30, 5, 1),
  post_stress = c(rnorm(10, 5, 1), rnorm(10, 7, 1), rnorm(10, 6, 1))
)

ggplot(nonparallel_data, aes(x = pre_stress, y = post_stress, color = group)) +
  geom_point(size = 2.4, alpha = 0.8) +
  geom_smooth(method = "lm", se = FALSE, linewidth = 1.1) +
  theme_minimal(base_size = 13) +
  labs(title = "Non-Parallel Slopes (Weak Evidence for Equal Slopes)",
       x = "Pre-Stress Score (Covariate)", y = "Post-Stress Score", color = "Group")


## ----message=FALSE------------------------------------------------------------
#| code-fold: true
#| code-summary: "Show plot code"
ancova_data <- read.csv("../course_data/ancova_ex1.csv")
ancova_data$group <- as.factor(ancova_data$group)

ggplot(ancova_data, aes(x = pre_stress, y = post_stress, color = group)) +
  geom_point(size = 2.4, alpha = 0.85) +
  geom_smooth(method = "lm", se = FALSE, linewidth = 1.1) +
  theme_minimal(base_size = 13) +
  labs(title = "Homogeneous Slopes with Group Differences (ancova_ex1.csv)",
       x = "Pre-Stress Score (Covariate)", y = "Post-Stress Score", color = "Group")


## ----message=FALSE, warning=FALSE---------------------------------------------
library(car)

# Fit interaction model to test homogeneity of regression slopes
slope_model <- lm(post_stress ~ pre_stress * group, data = ancova_data)
Anova(slope_model, type = 2)


## ----message=FALSE, warning=FALSE---------------------------------------------
ancova_model <- lm(post_stress ~ pre_stress + group, data = ancova_data)
summary(ancova_model)

# Type II ANCOVA table
ancova_tab <- Anova(ancova_model, type = 2)
ancova_tab

# Partial eta-squared for covariate and group
ss_err <- ancova_tab["Residuals", "Sum Sq"]
partial_eta_sq <- ancova_tab[c("pre_stress", "group"), "Sum Sq"] /
  (ancova_tab[c("pre_stress", "group"), "Sum Sq"] + ss_err)
names(partial_eta_sq) <- c("pre_stress", "group")
round(partial_eta_sq, 3)




## ----message=FALSE, warning=FALSE---------------------------------------------
# Check normality of model residuals
shapiro.test(residuals(ancova_model))

qqnorm(residuals(ancova_model), main = "Normal Q-Q Plot of ANCOVA Residuals",
       pch = 19, col = "#2c6e91", bty = "l", las = 1)
qqline(residuals(ancova_model), col = "#d95f5f", lwd = 2)


## ----eval=FALSE---------------------------------------------------------------
# # Adjusted (least-squares) means evaluated at the mean of pre_stress
# library(emmeans)
# adj_means <- emmeans(ancova_model, ~ group)
# adj_means
# pairs(adj_means, adjust = "tukey")

