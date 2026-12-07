## -----------------------------------------------------------------------------
# Assign the value 5 to an object called 'x'
x <- 5

# View the value of x
x

# You can also use = for assignment, but <- is preferred in R
y <- 10
y


## -----------------------------------------------------------------------------
# Numeric (numbers)
age <- 45
weight <- 68.5

# Character (text - always in quotes)
name <- "Patient A"
diagnosis <- "Hypertension"

# Logical (TRUE or FALSE)
is_smoker <- TRUE
has_diabetes <- FALSE

# Check the type of an object
class(age)
class(name)
class(is_smoker)


## -----------------------------------------------------------------------------
# Numeric vector
ages <- c(25, 34, 45, 56, 67)
ages

# Character vector
treatments <- c("Placebo", "Drug A", "Drug B", "Placebo", "Drug A")
treatments

# Access individual elements using brackets []
ages[1]  # First element
ages[3]  # Third element

# Access multiple elements
ages[c(1, 3, 5)]  # First, third, and fifth elements


## -----------------------------------------------------------------------------
# Create a simple data frame
patient_data <- data.frame(
  patient_id = c(1, 2, 3, 4, 5),
  age = c(25, 34, 45, 56, 67),
  treatment = c("Placebo", "Drug A", "Drug B", "Placebo", "Drug A"),
  outcome = c(5.2, 6.8, 7.1, 5.5, 6.9)
)

# View the data frame
patient_data

# View structure of the data frame
str(patient_data)

# View first few rows
head(patient_data)

# Access a column using $
patient_data$age

# Access a column using brackets
patient_data[, "treatment"]

# Access a specific cell [row, column]
patient_data[2, 3]  # Row 2, Column 3


## -----------------------------------------------------------------------------
# Calculate mean (average)
mean(ages)

# Calculate standard deviation
sd(ages)

# Calculate median
median(ages)

# Summary statistics
summary(ages)

# Count number of elements
length(ages)

# Create a table of frequencies
table(treatments)


## ----eval=FALSE---------------------------------------------------------------
# # Check current working directory
# getwd()
# 
# # Set working directory (use your own path)
# setwd("C:/Users/YourName/Documents/R_Projects")
# 
# # Or use Session → Set Working Directory → Choose Directory in RStudio


## ----eval=FALSE---------------------------------------------------------------
# # Read a CSV file by providing the path
# my_data <- read.csv("data/patient_data.csv")


## ----eval=FALSE---------------------------------------------------------------
# # This will open a window for you to select the file manually
# my_data <- read.csv(file.choose())


## ----eval=FALSE---------------------------------------------------------------
# # View the first few rows
# head(my_data)
# 
# # View the structure (variable names and types)
# str(my_data)
# 
# # View the entire dataset in a spreadsheet-like viewer
# View(my_data)


## ----eval=FALSE---------------------------------------------------------------
# # Install the package (only needed once)
# install.packages("readxl")
# 
# # Load the package (needed each session)
# library(readxl)
# 
# # Read an Excel file
# my_data <- read_excel("data_file.xlsx")
# 
# # Read a specific sheet
# my_data <- read_excel("data_file.xlsx", sheet = "Sheet1")


## -----------------------------------------------------------------------------
# Create example data
patient_data <- data.frame(
  patient_id = 1:10,
  age = c(25, 34, 45, 56, 67, 23, 45, 56, 78, 34),
  treatment = rep(c("Placebo", "Drug A"), 5),
  outcome = c(5.2, 6.8, 7.1, 5.5, 6.9, 5.0, 7.2, 6.5, 7.8, 6.2)
)

# Select specific columns
patient_data[, c("patient_id", "age")]

# Select rows where age > 40
patient_data[patient_data$age > 40, ]

# Using subset() function (easier to read)
subset(patient_data, age > 40)

# Select specific columns for subset
subset(patient_data, age > 40, select = c(patient_id, age, outcome))


## -----------------------------------------------------------------------------
# Add a new categorical column and convert to a factor
patient_data$age_group <- as.factor(ifelse(patient_data$age >= 50, "Older", "Younger"))

# Vectorized arithmetic (multiplication, division, and exponents)
patient_data$outcome_doubled <- patient_data$outcome * 2
height_m <- c(165, 175) / 100
bmi_example <- c(68, 80) / (height_m^2)
round(bmi_example, 1)

# View the updated data
patient_data


## -----------------------------------------------------------------------------
# Log transformation
patient_data$log_outcome <- log(patient_data$outcome)

# Standardization (z-scores) — wrap in as.numeric() so it stays a plain vector
patient_data$outcome_z <- as.numeric(scale(patient_data$outcome))

# View results
head(patient_data)


## ----eval=FALSE---------------------------------------------------------------
# # Install a package (only needed once)
# install.packages("ggplot2")
# 
# # Install multiple packages at once
# install.packages(c("ggplot2", "dplyr", "car"))


## ----eval=FALSE---------------------------------------------------------------
# # Load a package (needed each time you start R)
# library(ggplot2)
# 
# # Alternative way to load
# require(ggplot2)


## ----eval=FALSE---------------------------------------------------------------
# # Get help on a function
# ?mean
# help(mean)
# 
# # Search for help on a topic
# ??regression
# 
# # Get examples of how to use a function
# example(mean)


## ----eval=FALSE---------------------------------------------------------------
# # Error: object not found
# print(my_variable)
# # Fix: Make sure you've created the object and spelled it correctly
# 
# # Error: could not find function
# myfunction()
# # Fix: Check spelling, or load the package that contains the function
# 
# # Error: unexpected symbol
# x < - 5  # Space in assignment operator
# # Fix: Remove the space: x <- 5


## -----------------------------------------------------------------------------
# Calculate the mean age of patients
mean_age <- mean(patient_data$age)

# This is a comment - R ignores everything after #


## ----eval=FALSE---------------------------------------------------------------
# # Good
# patient_age <- 45
# treatment_group <- "Drug A"
# 
# # Not as good
# x <- 45
# tg <- "Drug A"


## ----eval=FALSE---------------------------------------------------------------
# # ============================================
# # Project: Blood Pressure Study
# # Author: Your Name
# # Date: 2026-01-05
# # ============================================
# 
# # Load packages
# library(ggplot2)
# library(car)
# 
# # Read data
# bp_data <- read.csv("blood_pressure.csv")
# 
# # Data cleaning
# # ... your code ...
# 
# # Analysis
# # ... your code ...
# 
# # Visualization
# # ... your code ...


## ----eval=FALSE---------------------------------------------------------------
# # Save data frame as CSV
# write.csv(patient_data, "cleaned_data.csv", row.names = FALSE)
# 
# # Save R objects
# save(patient_data, file = "my_data.RData")
# 
# # Load saved R objects
# load("my_data.RData")


## -----------------------------------------------------------------------------
recovery_data <- data.frame(
  patient_id = 1:30,
  age = c(45, 52, 38, 61, 49, 55, 42, 58, 47, 53,
          39, 44, 56, 50, 43, 59, 48, 51, 46, 54,
          41, 57, 62, 40, 60, 37, 63, 36, 64, 35),
  treatment = as.factor(rep(c("Standard", "Enhanced", "Intensive"), each = 10)),
  recovery_days = c(12, 15, 10, 18, 14, 16, 11, 17, 13, 15,
                    9, 11, 8, 12, 10, 13, 9, 11, 10, 12,
                    7, 9, 6, 8, 7, 9, 6, 8, 7, 8)
)

head(recovery_data)
summary(recovery_data)


## -----------------------------------------------------------------------------
# Group means and SDs
aggregate(recovery_days ~ treatment, data = recovery_data,
          FUN = function(x) c(Mean = round(mean(x), 2), SD = round(sd(x), 2)))

# Create a new categorical variable
recovery_data$age_group <- as.factor(ifelse(recovery_data$age >= 50, "50+", "Under 50"))
table(recovery_data$treatment, recovery_data$age_group)


## -----------------------------------------------------------------------------
#| code-fold: true
#| code-summary: "Show boxplot code"
boxplot(recovery_days ~ treatment,
        data = recovery_data,
        main = "Recovery Days by Treatment",
        xlab = "Treatment Type",
        ylab = "Recovery Days",
        col = c("#dceaf7", "#d8efe3", "#fbe0dc"),
        border = "#334155",
        las = 1,
        frame.plot = FALSE)
grid(nx = NA, ny = NULL, col = "#e5e7eb", lty = 1)


## -----------------------------------------------------------------------------
# Preview of One-Way ANOVA
anova_result <- aov(recovery_days ~ treatment, data = recovery_data)
summary(anova_result)

