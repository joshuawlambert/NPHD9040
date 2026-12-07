## ----eval=FALSE---------------------------------------------------------------
# pairwise.t.test(rm_data$BP, rm_data$Time, paired = TRUE, p.adjust.method = "bonferroni")


## ----message=FALSE, warning=FALSE---------------------------------------------
rm_data <- read.csv("../course_data/rm_ex.csv")
rm_data$Subject <- as.factor(rm_data$Subject)
rm_data$Time <- factor(rm_data$Time, levels = c("Baseline", "Week1", "Week3"))

head(rm_data)
aggregate(BP ~ Time, data = rm_data,
          FUN = function(x) c(Mean = round(mean(x), 1), SD = round(sd(x), 1)))


## ----fig.width=8.5, fig.height=4.4--------------------------------------------
par(mfrow = c(1, 2))
boxplot(BP ~ Time, data = rm_data,
        main = "Systolic BP Across Time",
        xlab = "Time Point", ylab = "Systolic BP (mmHg)",
        col = c("#fbe0dc", "#fef3c7", "#d8efe3"),
        border = "#334155", las = 1, frame.plot = FALSE)
grid(nx = NA, ny = NULL, col = "#e5e7eb", lty = 1)

interaction.plot(
  x.factor = rm_data$Time,
  trace.factor = rm_data$Subject,
  response = rm_data$BP,
  legend = FALSE,
  col = rgb(0.17, 0.43, 0.57, 0.45),
  lty = 1, lwd = 1.5, las = 1, bty = "l",
  xlab = "Time Point", ylab = "Systolic BP (mmHg)",
  main = "Spaghetti Plot (Individual Patients)"
)
grid(col = "#e5e7eb", lty = 1)
par(mfrow = c(1, 1))


## -----------------------------------------------------------------------------
# Base R Repeated-Measures ANOVA
rm_model <- aov(BP ~ Time + Error(Subject/Time), data = rm_data)
summary(rm_model)


## ----eval=FALSE---------------------------------------------------------------
# # Optional: ezANOVA also reports Mauchly's Sphericity & Greenhouse-Geisser corrections
# library(ez)
# ezANOVA(data = rm_data, dv = BP, wid = Subject, within = Time)


## -----------------------------------------------------------------------------
pairwise.t.test(rm_data$BP, rm_data$Time,
                paired = TRUE, p.adjust.method = "bonferroni")


## ----eval=FALSE---------------------------------------------------------------
# rm_data2 <- read.csv("../course_data/rm_ex2.csv")
# rm_data2$Subject <- as.factor(rm_data2$Subject)
# rm_data2$Session <- factor(rm_data2$Session,
#                            levels = c("Session1", "Session2", "Session3", "Session4"))
# 
# rm_model2 <- aov(Score ~ Session + Error(Subject/Session), data = rm_data2)
# summary(rm_model2)
# pairwise.t.test(rm_data2$Score, rm_data2$Session, paired = TRUE, p.adjust.method = "bonferroni")

