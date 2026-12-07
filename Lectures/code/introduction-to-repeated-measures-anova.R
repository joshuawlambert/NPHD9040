## ----eval=FALSE---------------------------------------------------------------
# pairwise.t.test(rm_data$BP, rm_data$Time, paired = TRUE, p.adjust.method = "bonferroni")


## ----message=FALSE, warning=FALSE---------------------------------------------
# 1. Load data and set factors properly
rm_data <- read.csv("../course_data/rm_ex.csv")
rm_data$Subject <- as.factor(rm_data$Subject)
rm_data$Time <- factor(rm_data$Time, levels = c("Baseline", "Week1", "Week3"))

str(rm_data)
aggregate(BP ~ Time, data = rm_data, FUN = function(x) c(Mean = round(mean(x), 1), SD = round(sd(x), 1)))

# 2. Visualize: Boxplot + Spaghetti Plot (individual patient trajectories)
par(mfrow = c(1, 2))
boxplot(BP ~ Time, data = rm_data,
        main = "Systolic BP Across Time",
        xlab = "Time Point", ylab = "Systolic BP (mmHg)",
        col = c("lightcoral", "khaki", "lightgreen"))

interaction.plot(
  x.factor = rm_data$Time,
  trace.factor = rm_data$Subject,
  response = rm_data$BP,
  legend = FALSE,
  col = rgb(0.2, 0.4, 0.7, 0.45),
  lty = 1,
  xlab = "Time Point", ylab = "Systolic BP (mmHg)",
  main = "Spaghetti Plot (Individual Patients)"
)
par(mfrow = c(1, 1))

# 3. Fit Repeated-Measures ANOVA in base R using Error(Subject/Time)
rm_model <- aov(BP ~ Time + Error(Subject/Time), data = rm_data)
summary(rm_model)

# 4. Post-hoc paired comparisons with Bonferroni correction
pairwise.t.test(rm_data$BP, rm_data$Time, paired = TRUE, p.adjust.method = "bonferroni")


## ----eval=FALSE---------------------------------------------------------------
# library(ez)
# ez_results <- ezANOVA(
#   data = rm_data,
#   dv = BP,
#   wid = Subject,
#   within = Time
# )
# print(ez_results)


## ----eval=FALSE---------------------------------------------------------------
# rm_data2 <- read.csv("../course_data/rm_ex2.csv")
# rm_data2$Subject <- as.factor(rm_data2$Subject)
# rm_data2$Session <- factor(rm_data2$Session,
#                            levels = c("Session1", "Session2", "Session3", "Session4"))
# 
# rm_model2 <- aov(Score ~ Session + Error(Subject/Session), data = rm_data2)
# summary(rm_model2)
# pairwise.t.test(rm_data2$Score, rm_data2$Session, paired = TRUE, p.adjust.method = "bonferroni")

