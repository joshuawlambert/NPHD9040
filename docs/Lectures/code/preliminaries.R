## ----eval=FALSE---------------------------------------------------------------
# # Convert to factor
# pain_level <- factor(c("low", "medium", "high", "low", "high"))
# 
# # Ordered factor (for ordinal data)
# pain_level <- factor(c("low", "medium", "high", "low", "high"),
#                      levels = c("low", "medium", "high"),
#                      ordered = TRUE)


## ----eval=FALSE---------------------------------------------------------------
# # Install the package (only once)
# install.packages("pwr")
# 
# # Load the package
# library(pwr)
# 
# # Example: Power analysis for t-test
# # What sample size do we need to detect a medium effect (d=0.5)
# # with 80% power at alpha=0.05?
# pwr.t.test(d = 0.5,           # Effect size (Cohen's d)
#            sig.level = 0.05,   # Alpha
#            power = 0.80,       # Desired power
#            type = "two.sample")
# 
# # Example: What power do we have with n=30 per group?
# pwr.t.test(n = 30,
#            d = 0.5,
#            sig.level = 0.05,
#            type = "two.sample")


## ----eval=FALSE---------------------------------------------------------------
# # Check your current working directory
# getwd()
# 
# # Set working directory to where your data is stored
# setwd("C:/Users/YourName/Documents/NPHD9040")
# 
# # Or use RStudio: Session → Set Working Directory → Choose Directory


## ----eval=FALSE---------------------------------------------------------------
# # Read CSV file
# my_data <- read.csv("patient_data.csv")
# 
# # Select file interactively
# # my_data <- read.csv(file.choose())
# 
# # Read CSV with specific options
# my_data <- read.csv("patient_data.csv",
#                     header = TRUE,        # First row contains column names
#                     stringsAsFactors = FALSE)  # Don't auto-convert to factors
# 
# # For Excel files, use readxl package
# library(readxl)
# my_data <- read_excel("patient_data.xlsx")
# 
# # View the data
# View(my_data)  # Opens in spreadsheet viewer
# head(my_data)  # First 6 rows
# tail(my_data)  # Last 6 rows


## ----eval=FALSE---------------------------------------------------------------
# # Summary statistics for all variables
# summary(my_data)
# 
# # Mean, median, standard deviation for a specific variable
# mean(my_data$age)
# median(my_data$age)
# sd(my_data$age)
# 
# # Remove missing values with na.rm = TRUE
# mean(my_data$age, na.rm = TRUE)
# 
# # Frequency table for categorical variables
# table(my_data$treatment_group)
# 
# # Cross-tabulation
# table(my_data$treatment_group, my_data$outcome_category)
# 
# # Proportions
# prop.table(table(my_data$treatment_group))


## ----eval=FALSE---------------------------------------------------------------
# # Check for missing values
# sum(is.na(my_data))  # Total missing values
# 
# # Missing values per variable
# colSums(is.na(my_data))
# 
# # Identify rows with any missing values
# my_data[!complete.cases(my_data), ]
# 
# # Remove rows with missing values (use with caution!)
# my_data_complete <- na.omit(my_data)


## -----------------------------------------------------------------------------
set.seed(123)
pain_study <- data.frame(
  patient_id = 1:60,
  age = round(rnorm(60, mean = 55, sd = 12)),
  sex = factor(sample(c("Male", "Female"), 60, replace = TRUE)),
  treatment = factor(rep(c("Standard", "Intervention A", "Intervention B"), each = 20)),
  baseline_pain = round(rnorm(60, mean = 7, sd = 1.5), 1),
  followup_pain = c(
    round(rnorm(20, mean = 6.5, sd = 1.5), 1),
    round(rnorm(20, mean = 4.5, sd = 1.5), 1),
    round(rnorm(20, mean = 3.8, sd = 1.5), 1)
  )
)
pain_study$pain_reduction <- pain_study$baseline_pain - pain_study$followup_pain

head(pain_study)
colSums(is.na(pain_study))

# Mean & SD of pain reduction by treatment group
aggregate(pain_reduction ~ treatment, data = pain_study,
          FUN = function(x) c(n = length(x), Mean = round(mean(x), 2), SD = round(sd(x), 2)))


## ----fig.height=6-------------------------------------------------------------
par(mfrow = c(2, 2))
hist(pain_study$age, main = "Distribution of Age", xlab = "Age (years)",
     col = "#dceaf7", border = "white", las = 1)

boxplot(followup_pain ~ treatment, data = pain_study,
        main = "Follow-up Pain by Treatment", xlab = "Treatment Group", ylab = "Pain Score",
        col = c("#fbe0dc", "#d8efe3", "#dceaf7"), border = "#334155", las = 1, frame.plot = FALSE)

boxplot(pain_reduction ~ treatment, data = pain_study,
        main = "Pain Reduction by Treatment", xlab = "Treatment Group", ylab = "Pain Reduction",
        col = c("#fbe0dc", "#d8efe3", "#dceaf7"), border = "#334155", las = 1, frame.plot = FALSE)

cols <- c("#d95f5f", "#2c6e91", "#4a9d7c")
plot(pain_study$baseline_pain, pain_study$followup_pain,
     main = "Baseline vs. Follow-up Pain", xlab = "Baseline Pain", ylab = "Follow-up Pain",
     pch = 19, col = cols[as.numeric(pain_study$treatment)], bty = "l", las = 1)
legend("topright", legend = levels(pain_study$treatment), col = cols, pch = 19, bty = "n", cex = 0.85)
par(mfrow = c(1, 1))


## -----------------------------------------------------------------------------
# Check normality of model residuals (not the pooled outcome across groups!)
pain_model <- aov(pain_reduction ~ treatment, data = pain_study)
shapiro.test(residuals(pain_model))

qqnorm(residuals(pain_model), main = "Normal Q-Q Plot of Model Residuals",
       pch = 19, col = "#2c6e91", bty = "l", las = 1)
qqline(residuals(pain_model), col = "#d95f5f", lwd = 2)

