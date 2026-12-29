# ==================================================
# STATISTICS FOR DATA SCIENCE PROJECT
# Statistical Analysis of Student Academic Performance Using R
# Dataset: UCI Student Performance (Portuguese course, student-por.csv)
# ==================================================
# HOW TO RUN:
#   1. Open the project folder in RStudio (double-click the .Rproj file),
#      OR use Session > Set Working Directory > To Source File Location.
#   2. Click "Source" (or run: source("statistics_project.R")).
# All file paths below are relative to the project folder.
# Only base R is used. No extra packages are needed.

# ==================================================
# PART 0: SETUP
# ==================================================
dir.create("outputs/tables", recursive = TRUE, showWarnings = FALSE)
# Creates the folder for result tables (does nothing if it already exists).
dir.create("outputs/figures", recursive = TRUE, showWarnings = FALSE)
# Creates the folder for the saved graphs (does nothing if it already exists).
sink("outputs/analysis_results.txt", split = TRUE)
# Sends all printed results to a text file AND still shows them in the console.
options(width = 120)
# Makes printed tables wider so that columns do not wrap onto new lines.
cat(R.version.string, "\n")
navy_color <- "#1F3A5F"
# Stores the dark navy colour used in all graphs.
teal_color <- "#2A9D8F"
# Stores the teal accent colour used in all graphs.
light_teal_color <- "#BFE3DF"
# Stores a light teal colour used to fill bars and boxes.
red_color <- "#D1495B"
# Stores a red colour used to mark rejection regions and test statistics.
format_number <- function(x, digits = 3) {
  # A small helper function that turns a number into text with fixed decimals.
  formatted_text <- formatC(x, format = "f", digits = digits)
  # formatC() with format = "f" always shows exactly 'digits' decimal places.
  return(formatted_text)
}
format_p_value <- function(p) {
  # A helper function that formats p-values in a readable way.
  if (p < 0.0001) {
    # Very small p-values are easier to read in scientific notation.
    p_text <- formatC(p, format = "e", digits = 3)
    # Writes the p-value like 1.234e-09.
  } else {
    # Larger p-values are written as ordinary decimals.
    p_text <- formatC(p, format = "f", digits = 4)
    # Writes the p-value with four decimal places.
  }
  return(p_text)
}
report_values <- data.frame(name = character(0), value = character(0))
# Creates an empty table that will collect key results for the PDF report.
save_value <- function(values_table, value_name, value) {
  # A helper function that adds one named result to the report values table.
  new_row <- data.frame(name = value_name, value = as.character(value))
  # Builds a one-row data frame holding the name and the value as text.
  updated_table <- rbind(values_table, new_row)
  # Adds the new row to the bottom of the existing table.
  return(updated_table)
}

# ==================================================
# PART 1.1: DATA EXPLORATION AND CLEANING
# ==================================================

# ---------- Step 1: Import the dataset ----------
students <- read.csv("data/student-por.csv", sep = ";")
# Imports the dataset. The file uses semicolons (;) between values, not commas.
cat("\nThe dataset was imported as an object of class:", class(students), "\n")

# ---------- Step 2: Explore the dataset ----------
cat("\n----- First six observations -----\n")
print(head(students))
# Displays the first six observations (rows) of the dataset.
cat("\n----- Last six observations -----\n")
print(tail(students))
# Displays the last six observations (rows) of the dataset.
original_dimensions <- dim(students)
# Stores the dimensions: number of rows and number of columns.
original_rows <- nrow(students)
# Stores the number of observations (rows) before cleaning.
original_columns <- ncol(students)
# Stores the number of variables (columns) before cleaning.
cat("\nDimensions (rows, columns):", original_dimensions, "\n")
cat("\n----- Structure of the dataset -----\n")
str(students)
# Shows every column, its data type, and its first few values.
cat("\n----- Column names -----\n")
print(names(students))

# ---------- Identify the data type of each variable ----------
column_names <- names(students)
# Stores the column names in a vector.
r_classes <- sapply(students, class)
# sapply() applies class() to every column and returns the R data type of each.
numerical_columns <- c("age", "absences", "G1", "G2", "G3")
# Lists the meaningful numerical (measured/count) variables chosen for analysis.
ordinal_columns <- c("Medu", "Fedu", "traveltime", "studytime", "failures",
                     "famrel", "freetime", "goout", "Dalc", "Walc", "health")
# Lists integer-coded variables whose numbers are category codes (ordinal), not real measurements.
statistical_type <- ifelse(column_names %in% numerical_columns, "Numerical",
                           ifelse(column_names %in% ordinal_columns,
                                  "Ordinal (integer-coded)",
                                  "Categorical (nominal/binary)"))
# Gives each column its statistical type: numerical, ordinal code, or categorical.
variable_types <- data.frame(Variable = column_names,
                             R_Class = r_classes,
                             Statistical_Type = statistical_type,
                             row.names = NULL)
# Builds a table showing each variable, its R class, and its statistical type.
cat("\n----- Variable type table -----\n")
print(variable_types)
cat("\n----- Statistical summary of the original dataset -----\n")
print(summary(students))
# Gives min, quartiles, median, mean and max for numeric columns.

# ---------- Step 3: Check missing values ----------
total_missing <- sum(is.na(students))
# is.na() marks missing cells as TRUE; sum() counts how many TRUE values there are.
missing_per_column <- colSums(is.na(students))
# Counts the missing values in each column separately.
rows_with_missing <- sum(!complete.cases(students))
# complete.cases() is TRUE for rows with no missing values; '!' flips it to count incomplete rows.
cat("\nTotal missing values:", total_missing, "\n")
cat("Rows containing at least one missing value:", rows_with_missing, "\n")
print(missing_per_column)
if (total_missing > 0) {
  # Runs only if missing values exist.
  students <- students[complete.cases(students), ]
  # Keeps only the rows with no missing values.
  missing_action <- "Rows with missing values were removed."
} else {
  # Runs when there are no missing values.
  missing_action <- "No missing values were found, so no missing-value treatment was required."
}
cat(missing_action, "\n")

# ---------- Step 4: Check duplicated records ----------
duplicate_flags <- duplicated(students)
# duplicated() returns TRUE for any row that is an exact copy of an earlier row.
number_of_duplicates <- sum(duplicate_flags)
# Counts how many duplicated rows were found.
cat("\nNumber of fully duplicated rows:", number_of_duplicates, "\n")
if (number_of_duplicates > 0) {
  # Runs only if duplicates exist.
  duplicate_action <- "Duplicates were found but kept: without a student ID, identical rows may be different students."
} else {
  # Runs when there are no duplicates.
  duplicate_action <- "No duplicated rows were found, so no rows were removed."
}
cat(duplicate_action, "\n")

# ---------- Step 5: Check invalid values ----------
invalid_grades <- students$G1 < 0 | students$G1 > 20 |
  students$G2 < 0 | students$G2 > 20 |
  students$G3 < 0 | students$G3 > 20
# Marks rows where any grade is outside the documented 0-20 scale.
invalid_age <- students$age < 15 | students$age > 22
# Marks rows where age is outside the documented range of 15 to 22 years.
invalid_absences <- students$absences < 0 | students$absences > 93
# Marks rows where absences are outside the documented range of 0 to 93.
invalid_rows <- invalid_grades | invalid_age | invalid_absences
# A row is invalid if any of the three checks above is TRUE.
number_of_invalid_rows <- sum(invalid_rows)
# Counts the invalid rows.
validation_table <- data.frame(
  Variable = c("age", "absences", "G1", "G2", "G3"),
  Allowed_Range = c("15 to 22", "0 to 93", "0 to 20", "0 to 20", "0 to 20"),
  Observed_Min = c(min(students$age), min(students$absences), min(students$G1),
                   min(students$G2), min(students$G3)),
  Observed_Max = c(max(students$age), max(students$absences), max(students$G1),
                   max(students$G2), max(students$G3)),
  Invalid_Count = c(sum(invalid_age), sum(invalid_absences),
                    sum(students$G1 < 0 | students$G1 > 20),
                    sum(students$G2 < 0 | students$G2 > 20),
                    sum(students$G3 < 0 | students$G3 > 20))
)
# Builds a table comparing the documented range with the observed min and max of each variable.
cat("\n----- Validation of variable ranges -----\n")
print(validation_table)
if (number_of_invalid_rows > 0) {
  # Runs only if invalid values exist.
  students <- students[!invalid_rows, ]
  # Removes the rows that contain impossible values.
  invalid_action <- "Rows with values outside the documented ranges were removed."
} else {
  # Runs when every value is inside its documented range.
  invalid_action <- "All values are inside their documented ranges, so no rows were removed."
}
cat(invalid_action, "\n")
number_of_zero_final_grades <- sum(students$G3 == 0)
# Counts students with a final grade of 0 (valid on the 0-20 scale, but unusual).
cat("Students with a final grade (G3) of 0:", number_of_zero_final_grades,
    "- kept, because 0 is a valid grade in the data dictionary.\n")

# ---------- Step 6: Convert data types ----------
categorical_columns <- column_names[statistical_type == "Categorical (nominal/binary)"]
# Selects the names of the text (categorical) columns.
for (column_name in categorical_columns) {
  # Repeats the next line once for every categorical column.
  students[[column_name]] <- factor(students[[column_name]])
  # Converts the column from text to a factor (a variable with fixed groups called levels).
}
number_of_levels <- sapply(students[categorical_columns], nlevels)
# Counts the number of groups (levels) in each categorical variable.
cat("\n----- Number of groups in each categorical variable -----\n")
print(number_of_levels)
cat("\nLevels of guardian:", levels(students$guardian), "\n")

# ---------- Step 7: Final cleaning summary ----------
final_rows <- nrow(students)
# Stores the number of observations after cleaning.
final_columns <- ncol(students)
# Stores the number of variables after cleaning.
rows_removed <- original_rows - final_rows
# Calculates how many rows were removed during cleaning.
cleaning_summary <- data.frame(
  Item = c("Original number of observations", "Original number of variables",
           "Number of missing values", "Number of duplicated records detected",
           "Number of invalid (out-of-range) rows", "Number of observations removed",
           "Final number of observations", "Final number of variables"),
  Value = c(original_rows, original_columns, total_missing, number_of_duplicates,
            number_of_invalid_rows, rows_removed, final_rows, final_columns)
)
# Builds the before-and-after cleaning summary table.
cat("\n----- Cleaning summary -----\n")
print(cleaning_summary)
number_numerical <- sum(statistical_type == "Numerical")
# Counts the meaningful numerical variables.
number_categorical <- length(categorical_columns)
# Counts the categorical variables.
stopifnot(final_rows >= 200)
# Stops the script with an error if fewer than 200 observations remain.
stopifnot(number_numerical >= 5)
# Stops the script if there are fewer than 5 numerical variables.
stopifnot(number_categorical >= 2)
# Stops the script if there are fewer than 2 categorical variables.
stopifnot(any(number_of_levels >= 3))
# Stops the script if no categorical variable has three or more groups.
cat("\nThe cleaned dataset satisfies all four dataset requirements.\n")
write.csv(students, "data/cleaned_students.csv", row.names = FALSE)
# Saves the cleaned dataset as a new CSV file (the original file is not changed).
write.csv(variable_types, "outputs/tables/variable_types.csv", row.names = FALSE)
write.csv(validation_table, "outputs/tables/validation_table.csv", row.names = FALSE)
write.csv(cleaning_summary, "outputs/tables/cleaning_summary.csv", row.names = FALSE)
write.csv(head(students), "outputs/tables/head_all_columns.csv", row.names = FALSE)
write.csv(tail(students), "outputs/tables/tail_all_columns.csv", row.names = FALSE)
selected_columns <- c("school", "sex", "age", "guardian", "Mjob", "absences", "G1", "G2", "G3")
# Chooses a readable subset of columns to show in the report.
write.csv(head(students[, selected_columns]), "outputs/tables/first_six_rows_selected.csv")
write.csv(tail(students[, selected_columns]), "outputs/tables/last_six_rows_selected.csv")
missing_table <- data.frame(Variable = names(missing_per_column),
                            Missing_Values = as.numeric(missing_per_column))
# Turns the missing-value counts into a two-column table.
write.csv(missing_table, "outputs/tables/missing_values.csv", row.names = FALSE)
# Saves the key results above so the PDF report can read them.
report_values <- save_value(report_values, "original_rows", original_rows)
report_values <- save_value(report_values, "original_columns", original_columns)
report_values <- save_value(report_values, "final_rows", final_rows)
report_values <- save_value(report_values, "final_columns", final_columns)
report_values <- save_value(report_values, "total_missing", total_missing)
report_values <- save_value(report_values, "rows_with_missing", rows_with_missing)
report_values <- save_value(report_values, "number_of_duplicates", number_of_duplicates)
report_values <- save_value(report_values, "number_of_invalid_rows", number_of_invalid_rows)
report_values <- save_value(report_values, "rows_removed", rows_removed)
report_values <- save_value(report_values, "zero_final_grades", number_of_zero_final_grades)
report_values <- save_value(report_values, "number_numerical", number_numerical)
report_values <- save_value(report_values, "number_categorical", number_categorical)
report_values <- save_value(report_values, "number_ordinal", length(ordinal_columns))

# ==================================================
# PART 1.2: MEASURES OF CENTRAL TENDENCY AND DISPERSION
# ==================================================
# NOTE: R's built-in mode() function does NOT give the statistical mode.
# It returns the storage type of an object (for example "numeric").
# So we write our own small function using table() and max().
find_mode <- function(x) {
  # Returns the most frequent value(s) of x as text.
  frequency_table <- table(x)
  # Counts how many times each distinct value appears.
  highest_frequency <- max(frequency_table)
  # Finds the largest count.
  if (length(frequency_table) > 1 & all(frequency_table == highest_frequency)) {
    # If every value appears equally often, no value stands out.
    mode_text <- "No mode (all values equally frequent)"
    # Reports that there is no mode.
  } else {
    # Otherwise at least one value appears more often than others.
    mode_values <- names(frequency_table)[frequency_table == highest_frequency]
    # Keeps every value whose count equals the largest count (handles ties).
    mode_text <- paste(mode_values, collapse = ", ")
    # Joins several modes into one text, for example "10, 11".
  }
  return(mode_text)
}
cat("\n----- Testing the mode function -----\n")
print(find_mode(c(1, 2, 2, 3)))
# One mode: should print "2".
print(find_mode(c(1, 1, 2, 2, 3)))
# Two modes (a tie): should print "1, 2".
print(find_mode(c(1, 2, 3)))
# All values equally frequent: should print "No mode ...".
describe_variable <- function(x, variable_name) {
  # Calculates all required descriptive measures for one numerical vector x.
  mean_value <- mean(x)
  # Mean: sum of all values divided by the number of values.
  median_value <- median(x)
  # Median: middle value after sorting.
  mode_value <- find_mode(x)
  # Mode: most frequent value (our own function).
  mode_frequency <- max(table(x))
  # How many times the mode appears.
  minimum_value <- min(x)
  # Smallest value.
  maximum_value <- max(x)
  # Largest value.
  range_value <- maximum_value - minimum_value
  # Range: largest value minus smallest value.
  variance_value <- var(x)
  # Sample variance (R divides by n - 1).
  sd_value <- sd(x)
  # Sample standard deviation: square root of the sample variance.
  q1_value <- as.numeric(quantile(x, 0.25))
  # First quartile: 25% of values are at or below it.
  q3_value <- as.numeric(quantile(x, 0.75))
  # Third quartile: 75% of values are at or below it.
  iqr_value <- IQR(x)
  # Interquartile range: Q3 minus Q1 (spread of the middle 50%).
  result <- data.frame(Variable = variable_name,
                       Mean = round(mean_value, 3),
                       Median = median_value,
                       Mode = mode_value,
                       Mode_Frequency = mode_frequency,
                       Minimum = minimum_value,
                       Maximum = maximum_value,
                       Range = range_value,
                       Variance = round(variance_value, 3),
                       Std_Deviation = round(sd_value, 3),
                       Q1 = q1_value,
                       Q3 = q3_value,
                       IQR = iqr_value)
  # Places every measure in a one-row table.
  return(result)
}
g1_statistics <- describe_variable(students$G1, "G1 (first-period grade)")
# Calculates all measures for the first-period grade.
g2_statistics <- describe_variable(students$G2, "G2 (second-period grade)")
# Calculates all measures for the second-period grade.
g3_statistics <- describe_variable(students$G3, "G3 (final grade)")
# Calculates all measures for the final grade.
descriptive_table <- rbind(g1_statistics, g2_statistics, g3_statistics)
# Stacks the three one-row tables into one summary table.
cat("\n----- Descriptive statistics summary table (G1, G2, G3) -----\n")
print(descriptive_table)
write.csv(descriptive_table, "outputs/tables/descriptive_statistics.csv", row.names = FALSE)
age_statistics <- describe_variable(students$age, "age (years)")
# Calculates the same measures for age (supporting information).
absences_statistics <- describe_variable(students$absences, "absences (count)")
# Calculates the same measures for absences (supporting information).
extra_descriptive_table <- rbind(age_statistics, absences_statistics)
# Stacks the two supporting rows.
print(extra_descriptive_table)
write.csv(extra_descriptive_table, "outputs/tables/descriptive_age_absences.csv", row.names = FALSE)

# ---------- Worked calculation for G3 ----------
final_grades <- students$G3
# Extracts the final grade column into a vector.
n_students <- length(final_grades)
# Counts the number of final grades (n).
sum_of_grades <- sum(final_grades)
# Adds all final grades together.
manual_mean <- sum_of_grades / n_students
# Mean = sum / n.
deviations <- final_grades - manual_mean
# Subtracts the mean from every grade.
sum_of_squared_deviations <- sum(deviations^2)
# Squares each deviation and adds them.
manual_variance <- sum_of_squared_deviations / (n_students - 1)
# Sample variance = sum of squared deviations / (n - 1).
manual_sd <- sqrt(manual_variance)
# Standard deviation = square root of the variance.
sorted_grades <- sort(final_grades)
# Sorts the grades from smallest to largest.
median_position <- (n_students + 1) / 2
# For an odd n, the median is at position (n + 1) / 2 in the sorted list.
q1_position <- (n_students - 1) * 0.25 + 1
# Position of Q1 using R's default quantile method (type 7).
q3_position <- (n_students - 1) * 0.75 + 1
# Position of Q3 using R's default quantile method (type 7).
manual_q1 <- sorted_grades[floor(q1_position)] +
  (q1_position - floor(q1_position)) *
  (sorted_grades[ceiling(q1_position)] - sorted_grades[floor(q1_position)])
# Q1 = value at that position (with interpolation if the position is not a whole number).
manual_q3 <- sorted_grades[floor(q3_position)] +
  (q3_position - floor(q3_position)) *
  (sorted_grades[ceiling(q3_position)] - sorted_grades[floor(q3_position)])
# Q3 is found in the same way.
cat("\n----- Worked calculation for G3 -----\n")
cat("n =", n_students, "| sum =", sum_of_grades, "| mean =", format_number(manual_mean, 4), "\n")
cat("Sum of squared deviations =", format_number(sum_of_squared_deviations, 4),
    "| variance =", format_number(manual_variance, 4),
    "| sd =", format_number(manual_sd, 4), "\n")
cat("Median position =", median_position, "| median =", sorted_grades[median_position], "\n")
cat("Q1 position =", q1_position, "| Q1 =", manual_q1,
    "| Q3 position =", q3_position, "| Q3 =", manual_q3, "\n")
stopifnot(abs(manual_mean - mean(final_grades)) < 1e-10)
# Checks that the manual mean equals mean().
stopifnot(abs(manual_variance - var(final_grades)) < 1e-10)
# Checks that the manual variance equals var().
stopifnot(manual_q1 == quantile(final_grades, 0.25), manual_q3 == quantile(final_grades, 0.75))
# Checks that the manual quartiles equal quantile().
# Saves the key results above so the PDF report can read them.
report_values <- save_value(report_values, "g3_n", n_students)
report_values <- save_value(report_values, "g3_sum", sum_of_grades)
report_values <- save_value(report_values, "g3_mean", format_number(manual_mean, 4))
report_values <- save_value(report_values, "g3_ss", format_number(sum_of_squared_deviations, 4))
report_values <- save_value(report_values, "g3_variance", format_number(manual_variance, 4))
report_values <- save_value(report_values, "g3_sd", format_number(manual_sd, 4))
report_values <- save_value(report_values, "g3_median_position", median_position)
report_values <- save_value(report_values, "g3_median", sorted_grades[median_position])
report_values <- save_value(report_values, "g3_q1_position", q1_position)
report_values <- save_value(report_values, "g3_q3_position", q3_position)
report_values <- save_value(report_values, "g3_q1", manual_q1)
report_values <- save_value(report_values, "g3_q3", manual_q3)
report_values <- save_value(report_values, "g3_mode", find_mode(final_grades))

# ==================================================
# PART 1.3: FREQUENCY DISTRIBUTION (guardian)
# ==================================================
guardian_frequency <- table(students$guardian)
# Counts how many students have each type of guardian.
total_students <- sum(guardian_frequency)
# Adds the counts to get the total number of students.
guardian_relative <- guardian_frequency / total_students
# Relative frequency = frequency / total (a proportion between 0 and 1).
guardian_percentage <- guardian_relative * 100
# Percentage frequency = relative frequency x 100.
frequency_table <- data.frame(Category = names(guardian_frequency),
                              Frequency = as.numeric(guardian_frequency),
                              Relative_Frequency = round(as.numeric(guardian_relative), 4),
                              Percentage_Frequency = round(as.numeric(guardian_percentage), 2))
# Builds the frequency distribution table.
total_row <- data.frame(Category = "Total",
                        Frequency = total_students,
                        Relative_Frequency = round(sum(guardian_relative), 4),
                        Percentage_Frequency = round(sum(guardian_percentage), 2))
# Builds a 'Total' row to show that everything adds up correctly.
frequency_table_with_total <- rbind(frequency_table, total_row)
# Adds the total row to the bottom of the table.
cat("\n----- Frequency distribution of guardian -----\n")
print(frequency_table_with_total)
most_frequent_guardian <- names(guardian_frequency)[guardian_frequency == max(guardian_frequency)]
# Finds the category (or categories, if tied) with the largest frequency.
most_frequent_text <- paste(most_frequent_guardian, collapse = ", ")
# Joins tied categories into one text (here there is only one).
cat("Most frequent guardian category:", most_frequent_text, "\n")
stopifnot(total_students == final_rows)
# Checks that the frequencies add up to the number of cleaned observations.
stopifnot(abs(sum(guardian_relative) - 1) < 1e-10)
# Checks that the relative frequencies add up to 1.
stopifnot(abs(sum(guardian_percentage) - 100) < 1e-8)
# Checks that the percentages add up to 100.
write.csv(frequency_table_with_total, "outputs/tables/guardian_frequency_table.csv", row.names = FALSE)
# Saves the key results above so the PDF report can read them.
report_values <- save_value(report_values, "most_frequent_guardian", most_frequent_text)
report_values <- save_value(report_values, "most_frequent_count", max(guardian_frequency))
report_values <- save_value(report_values, "most_frequent_percent", format_number(max(guardian_percentage), 2))
guardian_colors <- c(teal_color, navy_color, light_teal_color)
# Chooses one colour for each of the three guardian categories.
png("outputs/figures/fig_guardian_bar_chart.png", width = 2400, height = 1600, res = 300)
# Opens a PNG file to draw the bar chart in (8 x 5.3 inches at 300 dots per inch).
bar_positions <- barplot(guardian_frequency,
                         col = guardian_colors,
                         border = "white",
                         main = "Bar Chart of Students by Guardian",
                         xlab = "Guardian",
                         ylab = "Number of Students (Frequency)",
                         ylim = c(0, max(guardian_frequency) * 1.15))
# Draws the bar chart; ylim leaves space above the tallest bar for labels.
text(bar_positions, guardian_frequency, labels = guardian_frequency, pos = 3)
# Writes the frequency on top of each bar.
invisible(dev.off())
# Closes and saves the PNG file (invisible() hides the "null device" message).
pie_labels <- paste(names(guardian_frequency), " (", round(guardian_percentage, 1), "%)", sep = "")
# Builds labels such as "mother (70.1%)" for the pie chart.
png("outputs/figures/fig_guardian_pie_chart.png", width = 2200, height = 1800, res = 300)
# Opens a PNG file for the pie chart.
pie(guardian_frequency,
    labels = pie_labels,
    col = guardian_colors,
    border = "white",
    main = "Pie Chart of Students by Guardian (Percentages)")
# Draws the pie chart with percentage labels.
invisible(dev.off())

# ==================================================
# PART 1.4: DATA VISUALIZATION
# ==================================================

# ---------- Histograms ----------
png("outputs/figures/fig_hist_G3.png", width = 2400, height = 1600, res = 300)
# Opens a PNG file for the G3 histogram.
hist(students$G3,
     breaks = seq(-0.5, 20.5, by = 1),
     col = light_teal_color,
     border = navy_color,
     main = "Histogram of Final Grades (G3)",
     xlab = "Final Grade (0-20 scale)",
     ylab = "Number of Students (Frequency)",
     xaxt = "n")
# Draws the histogram. Breaks at -0.5, 0.5, 1.5, ... give one bar per whole grade.
axis(1, at = 0:20)
# Draws the x-axis with a tick for every grade from 0 to 20.
abline(v = mean(students$G3), col = red_color, lwd = 2, lty = 2)
# Adds a dashed red vertical line at the mean.
abline(v = median(students$G3), col = navy_color, lwd = 2)
# Adds a solid navy vertical line at the median.
legend("topleft", legend = c("Mean", "Median"), col = c(red_color, navy_color),
       lty = c(2, 1), lwd = 2, bty = "n")
# Adds a legend explaining the two lines.
invisible(dev.off())
absence_breaks <- seq(0, max(students$absences) + 2, by = 2)
# Creates bins of width 2 absences, from 0 up past the maximum.
png("outputs/figures/fig_hist_absences.png", width = 2400, height = 1600, res = 300)
# Opens a PNG file for the absences histogram.
hist(students$absences,
     breaks = absence_breaks,
     col = light_teal_color,
     border = navy_color,
     main = "Histogram of School Absences",
     xlab = "Number of School Absences (bins of 2)",
     ylab = "Number of Students (Frequency)")
# Draws the absences histogram.
abline(v = mean(students$absences), col = red_color, lwd = 2, lty = 2)
# Adds the mean as a dashed red line.
abline(v = median(students$absences), col = navy_color, lwd = 2)
# Adds the median as a solid navy line.
legend("topright", legend = c("Mean", "Median"), col = c(red_color, navy_color),
       lty = c(2, 1), lwd = 2, bty = "n")
# Adds a legend.
invisible(dev.off())

# ---------- Box plots ----------
grade_columns <- c("G1", "G2", "G3")
# Lists the three grade variables for the box plots.
grade_titles <- c("First-Period Grade (G1)", "Second-Period Grade (G2)", "Final Grade (G3)")
# Gives a readable title for each grade variable.
outlier_counts <- c()
# Creates an empty vector to store the number of box plot outliers of each grade.
for (i in 1:3) {
  # Repeats the drawing for G1, G2 and G3.
  png(paste("outputs/figures/fig_box_", grade_columns[i], ".png", sep = ""),
      width = 1400, height = 1800, res = 300)
  # Opens a PNG file named after the current grade.
  boxplot(students[[grade_columns[i]]],
          col = light_teal_color,
          border = navy_color,
          main = paste("Box Plot of", grade_columns[i]),
          ylab = grade_titles[i],
          ylim = c(0, 20))
  # Draws a vertical box plot of the current grade on the 0-20 scale.
  invisible(dev.off())
  outlier_counts[i] <- length(boxplot.stats(students[[grade_columns[i]]])$out)
  # Counts points beyond 1.5 x IQR from the box (drawn as circles).
}
names(outlier_counts) <- grade_columns
# Names the outlier counts G1, G2 and G3.
png("outputs/figures/fig_box_grades_combined.png", width = 2400, height = 1600, res = 300)
# Opens a PNG file for the combined comparison box plot.
boxplot(students$G1, students$G2, students$G3,
        names = c("G1 (1st period)", "G2 (2nd period)", "G3 (final)"),
        col = c(light_teal_color, teal_color, navy_color),
        border = "black",
        main = "Comparison of G1, G2 and G3",
        ylab = "Grade (0-20 scale)",
        ylim = c(0, 20))
# Draws the three box plots side by side on the same scale for comparison.
invisible(dev.off())
cat("\nNumber of box plot outliers (1.5 x IQR rule):\n")
print(outlier_counts)
outlier_table <- data.frame(Variable = grade_columns,
                            Lower_Fence = c(descriptive_table$Q1 - 1.5 * descriptive_table$IQR),
                            Upper_Fence = c(descriptive_table$Q3 + 1.5 * descriptive_table$IQR),
                            Outliers = as.numeric(outlier_counts))
# Builds a table of the 1.5 x IQR fences and the number of outliers.
print(outlier_table)
write.csv(outlier_table, "outputs/tables/boxplot_outliers.csv", row.names = FALSE)
# Saves the key results above so the PDF report can read them.
report_values <- save_value(report_values, "absences_max", max(students$absences))
report_values <- save_value(report_values, "absences_zero", sum(students$absences == 0))
report_values <- save_value(report_values, "absences_mean", format_number(mean(students$absences), 2))
report_values <- save_value(report_values, "absences_median", median(students$absences))

# ==================================================
# PART 2: INFERENTIAL STATISTICS - GENERAL SETTINGS
# ==================================================
population_size <- nrow(students)
# N = number of students in the cleaned dataset (our sampling frame / population).
alpha <- 0.05
# Significance level used for all hypothesis tests.
hypothesized_mean <- 10
# Reference value: 10 is the midpoint of the 0-20 grading scale.
population_mean_g3 <- mean(students$G3)
# The true mean of G3 in the cleaned dataset (known here because we have all rows).
# Saves the key results above so the PDF report can read them.
report_values <- save_value(report_values, "population_size", population_size)
report_values <- save_value(report_values, "population_mean_g3", format_number(population_mean_g3, 3))
report_values <- save_value(report_values, "population_sd_g3", format_number(sd(students$G3), 3))

# ==================================================
# PART 2.1: LARGE SAMPLE ANALYSIS (n = 100)
# ==================================================
set.seed(42)
# Fixes the random number generator so the same large sample is drawn every time.
large_sample_rows <- sample(1:population_size, size = 100, replace = FALSE)
# Randomly picks 100 different row numbers; replace = FALSE means no row is picked twice.
large_sample <- students[large_sample_rows, ]
# Keeps only the selected rows: this is the large sample.
write.csv(data.frame(Row_Number = large_sample_rows), "outputs/tables/large_sample_rows.csv", row.names = FALSE)
write.csv(large_sample, "outputs/tables/large_sample.csv", row.names = FALSE)
large_g3 <- large_sample$G3
# Extracts the final grades of the large sample.
large_n <- length(large_g3)
# Sample size n (should be 100).
large_mean <- mean(large_g3)
# Sample mean (x-bar).
large_variance <- var(large_g3)
# Sample variance (s squared).
large_sd <- sd(large_g3)
# Sample standard deviation (s).
large_se <- large_sd / sqrt(large_n)
# Standard error of the mean: SE = s / sqrt(n).
large_sampling_fraction <- large_n / population_size
# Sampling fraction n / N: the share of the population included in the sample.
large_fpc <- sqrt(1 - large_sampling_fraction)
# Finite population correction factor sqrt(1 - n/N).
large_se_fpc <- large_se * large_fpc
# Standard error adjusted for sampling without replacement from a finite population.
cat("\n----- Large sample statistics (G3) -----\n")
cat("N =", population_size, "| n =", large_n, "| mean =", format_number(large_mean, 4),
    "| variance =", format_number(large_variance, 4), "| sd =", format_number(large_sd, 4), "\n")
cat("SE =", format_number(large_se, 4), "| n/N =", format_number(large_sampling_fraction, 4),
    "| FPC =", format_number(large_fpc, 4), "| SE with FPC =", format_number(large_se_fpc, 4), "\n")

# ---------- A. Confidence intervals (normal approximation) ----------
z_95 <- qnorm(0.975)
# Critical z value for 95% confidence: 2.5% in each tail (about 1.96).
z_99 <- qnorm(0.995)
# Critical z value for 99% confidence: 0.5% in each tail (about 2.576).
margin_95 <- z_95 * large_se
# Margin of error for the 95% interval.
lower_95 <- large_mean - margin_95
# Lower limit of the 95% interval.
upper_95 <- large_mean + margin_95
# Upper limit of the 95% interval.
width_95 <- upper_95 - lower_95
# Width of the 95% interval.
margin_99 <- z_99 * large_se
# Margin of error for the 99% interval.
lower_99 <- large_mean - margin_99
# Lower limit of the 99% interval.
upper_99 <- large_mean + margin_99
# Upper limit of the 99% interval.
width_99 <- upper_99 - lower_99
# Width of the 99% interval.
large_ci_table <- data.frame(Confidence_Level = c("95%", "99%"),
                             Critical_Value = round(c(z_95, z_99), 4),
                             Standard_Error = round(c(large_se, large_se), 4),
                             Margin_of_Error = round(c(margin_95, margin_99), 4),
                             Lower_Limit = round(c(lower_95, lower_99), 4),
                             Upper_Limit = round(c(upper_95, upper_99), 4),
                             Width = round(c(width_95, width_99), 4))
# Builds the comparison table of the two confidence intervals.
cat("\n----- Large sample confidence intervals (conventional) -----\n")
print(large_ci_table)
margin_95_fpc <- z_95 * large_se_fpc
# Margin of error for the 95% interval using the finite population correction.
margin_99_fpc <- z_99 * large_se_fpc
# Margin of error for the 99% interval using the finite population correction.
large_ci_fpc_table <- data.frame(Confidence_Level = c("95%", "99%"),
                                 Critical_Value = round(c(z_95, z_99), 4),
                                 Standard_Error = round(c(large_se_fpc, large_se_fpc), 4),
                                 Margin_of_Error = round(c(margin_95_fpc, margin_99_fpc), 4),
                                 Lower_Limit = round(c(large_mean - margin_95_fpc, large_mean - margin_99_fpc), 4),
                                 Upper_Limit = round(c(large_mean + margin_95_fpc, large_mean + margin_99_fpc), 4),
                                 Width = round(c(2 * margin_95_fpc, 2 * margin_99_fpc), 4))
# Builds the same table using the finite-population-corrected standard error.
cat("\n----- Large sample confidence intervals (finite population correction) -----\n")
print(large_ci_fpc_table)
width_ratio <- width_99 / width_95
# How many times wider the 99% interval is than the 95% interval.
cat("The 99% interval is", format_number(width_ratio, 4), "times as wide as the 95% interval.\n")
captured_95 <- lower_95 <= population_mean_g3 & population_mean_g3 <= upper_95
# TRUE if the 95% interval contains the true dataset mean.
captured_99 <- lower_99 <= population_mean_g3 & population_mean_g3 <= upper_99
# TRUE if the 99% interval contains the true dataset mean.
cat("Dataset mean of G3 =", format_number(population_mean_g3, 4),
    "| inside 95% CI:", captured_95, "| inside 99% CI:", captured_99, "\n")
write.csv(large_ci_table, "outputs/tables/large_ci.csv", row.names = FALSE)
write.csv(large_ci_fpc_table, "outputs/tables/large_ci_fpc.csv", row.names = FALSE)

# ---------- B. Hypothesis test for one mean (large-sample z-test) ----------
# H0: mu = 10   (the mean final grade equals the midpoint of the scale)
# H1: mu != 10  (the mean final grade is different from 10), two-tailed, alpha = 0.05
z_statistic <- (large_mean - hypothesized_mean) / large_se
# Test statistic: how many standard errors the sample mean is away from 10.
z_critical <- qnorm(1 - alpha / 2)
# Critical value for a two-tailed test at alpha = 0.05 (about 1.96).
z_p_value <- 2 * pnorm(-abs(z_statistic))
# Two-tailed p-value: probability of a result at least this extreme if H0 were true.
if (z_p_value < alpha) {
  # Decision rule: compare the p-value with alpha.
  z_decision <- "Reject H0"
  # The evidence against H0 is strong enough.
} else {
  # Otherwise the evidence is not strong enough.
  z_decision <- "Fail to reject H0"
  # This does NOT prove that H0 is true.
}
z_statistic_fpc <- (large_mean - hypothesized_mean) / large_se_fpc
# Same test statistic using the finite-population-corrected standard error.
z_p_value_fpc <- 2 * pnorm(-abs(z_statistic_fpc))
# Two-tailed p-value of the corrected test.
if (z_p_value_fpc < alpha) {
  z_decision_fpc <- "Reject H0"
  # Reject when p < alpha.
} else {
  z_decision_fpc <- "Fail to reject H0"
  # Do not reject when p >= alpha.
}
large_t_test <- t.test(large_g3, mu = hypothesized_mean, conf.level = 0.95)
# Optional cross-check: one-sample t-test on the same large sample.
cat("\n----- Large sample hypothesis test (z-test) -----\n")
cat("z =", format_number(z_statistic, 4), "| critical values = +/-", format_number(z_critical, 4),
    "| p-value =", format_p_value(z_p_value), "| decision:", z_decision, "\n")
cat("With FPC: z =", format_number(z_statistic_fpc, 4), "| p-value =", format_p_value(z_p_value_fpc),
    "| decision:", z_decision_fpc, "\n")
cat("\nCross-check with t.test() on the large sample:\n")
print(large_t_test)
large_test_table <- data.frame(
  Method = c("z-test (conventional SE)", "z-test (SE with FPC)", "t-test cross-check (t.test)"),
  Test_Statistic = round(c(z_statistic, z_statistic_fpc, as.numeric(large_t_test$statistic)), 4),
  P_Value = c(format_p_value(z_p_value), format_p_value(z_p_value_fpc), format_p_value(large_t_test$p.value)),
  Decision = c(z_decision, z_decision_fpc, ifelse(large_t_test$p.value < alpha, "Reject H0", "Fail to reject H0"))
)
# Builds a table of the large-sample test results.
print(large_test_table)
write.csv(large_test_table, "outputs/tables/large_z_test.csv", row.names = FALSE)
# Saves the key results above so the PDF report can read them.
report_values <- save_value(report_values, "large_n", large_n)
report_values <- save_value(report_values, "large_mean", format_number(large_mean, 4))
report_values <- save_value(report_values, "large_variance", format_number(large_variance, 4))
report_values <- save_value(report_values, "large_sd", format_number(large_sd, 4))
report_values <- save_value(report_values, "large_se", format_number(large_se, 4))
report_values <- save_value(report_values, "large_fraction", format_number(large_sampling_fraction, 4))
report_values <- save_value(report_values, "large_fpc", format_number(large_fpc, 4))
report_values <- save_value(report_values, "large_se_fpc", format_number(large_se_fpc, 4))
report_values <- save_value(report_values, "z_95", format_number(z_95, 4))
report_values <- save_value(report_values, "z_99", format_number(z_99, 4))
report_values <- save_value(report_values, "margin_95", format_number(margin_95, 4))
report_values <- save_value(report_values, "margin_99", format_number(margin_99, 4))
report_values <- save_value(report_values, "lower_95", format_number(lower_95, 4))
report_values <- save_value(report_values, "upper_95", format_number(upper_95, 4))
report_values <- save_value(report_values, "lower_99", format_number(lower_99, 4))
report_values <- save_value(report_values, "upper_99", format_number(upper_99, 4))
report_values <- save_value(report_values, "width_95", format_number(width_95, 4))
report_values <- save_value(report_values, "width_99", format_number(width_99, 4))
report_values <- save_value(report_values, "width_ratio", format_number(width_ratio, 4))
report_values <- save_value(report_values, "captured_95", ifelse(captured_95, "yes", "no"))
report_values <- save_value(report_values, "captured_99", ifelse(captured_99, "yes", "no"))
report_values <- save_value(report_values, "z_statistic", format_number(z_statistic, 4))
report_values <- save_value(report_values, "z_critical", format_number(z_critical, 4))
report_values <- save_value(report_values, "z_p_value", format_p_value(z_p_value))
report_values <- save_value(report_values, "z_decision", z_decision)
report_values <- save_value(report_values, "z_statistic_fpc", format_number(z_statistic_fpc, 4))
report_values <- save_value(report_values, "z_p_value_fpc", format_p_value(z_p_value_fpc))
report_values <- save_value(report_values, "large_t_statistic", format_number(as.numeric(large_t_test$statistic), 4))
report_values <- save_value(report_values, "large_t_p_value", format_p_value(large_t_test$p.value))

# ---------- Figure: normal distribution with rejection regions ----------
z_axis_limit <- max(4, abs(z_statistic) + 1)
# Makes the x-axis wide enough to show the observed z value.
z_values <- seq(-z_axis_limit, z_axis_limit, length.out = 600)
# Creates many z values for drawing a smooth curve.
png("outputs/figures/fig_z_test.png", width = 2400, height = 1500, res = 300)
# Opens a PNG file for the z-test figure.
plot(z_values, dnorm(z_values), type = "l", lwd = 2, col = navy_color,
     main = "Large Sample z-Test: Standard Normal Distribution",
     xlab = "z", ylab = "Density")
# Draws the standard normal curve.
left_tail <- z_values[z_values <= -z_critical]
# z values in the left rejection region.
right_tail <- z_values[z_values >= z_critical]
# z values in the right rejection region.
polygon(c(left_tail, -z_critical), c(dnorm(left_tail), 0), col = red_color, border = NA)
# Shades the left rejection region in red.
polygon(c(z_critical, right_tail), c(0, dnorm(right_tail)), col = red_color, border = NA)
# Shades the right rejection region in red.
abline(v = c(-z_critical, z_critical), lty = 2, col = "grey30")
# Draws dashed lines at the two critical values.
abline(v = z_statistic, col = teal_color, lwd = 3)
# Draws the observed z statistic as a thick teal line.
legend("topleft",
       legend = c(paste("Rejection regions (|z| >", format_number(z_critical, 2), ")"),
                  paste("Observed z =", format_number(z_statistic, 2))),
       fill = c(red_color, NA), border = c(red_color, NA),
       col = c(NA, teal_color), lwd = c(NA, 3), bg = "white", box.col = "white")
# Adds a legend.
invisible(dev.off())

# ==================================================
# PART 2.2: SMALL SAMPLE ANALYSIS (n = 20)
# ==================================================
set.seed(123)
# Fixes the random number generator so the same small sample is drawn every time.
small_sample_rows <- sample(1:population_size, size = 20, replace = FALSE)
# Randomly picks 20 different row numbers without replacement.
small_sample <- students[small_sample_rows, ]
# Keeps only the selected rows: this is the small sample.
write.csv(data.frame(Row_Number = small_sample_rows), "outputs/tables/small_sample_rows.csv", row.names = FALSE)
write.csv(small_sample, "outputs/tables/small_sample.csv", row.names = FALSE)
small_g3 <- small_sample$G3
# Extracts the final grades of the small sample.
small_n <- length(small_g3)
# Sample size n (should be 20).
small_mean <- mean(small_g3)
# Sample mean.
small_variance <- var(small_g3)
# Sample variance.
small_sd <- sd(small_g3)
# Sample standard deviation.
small_se <- small_sd / sqrt(small_n)
# Standard error SE = s / sqrt(n).
small_df <- small_n - 1
# Degrees of freedom df = n - 1 = 19.
small_sampling_fraction <- small_n / population_size
# Sampling fraction n / N.
small_se_fpc <- small_se * sqrt(1 - small_sampling_fraction)
# Standard error with the finite population correction (for discussion only).
cat("\n----- Small sample statistics (G3) -----\n")
cat("Values:", sort(small_g3), "\n")
cat("n =", small_n, "| mean =", format_number(small_mean, 4), "| variance =", format_number(small_variance, 4),
    "| sd =", format_number(small_sd, 4), "| SE =", format_number(small_se, 4), "| df =", small_df, "\n")

# ---------- A. Check the assumptions of the one-sample t-test ----------
shapiro_result <- shapiro.test(small_g3)
# Shapiro-Wilk test. H0: the data come from a normal distribution.
print(shapiro_result)
small_outliers <- boxplot.stats(small_g3)$out
# Finds values beyond 1.5 x IQR from the box in the small sample.
cat("Box plot outliers in the small sample:", ifelse(length(small_outliers) == 0, "none", paste(small_outliers, collapse = ", ")), "\n")
if (shapiro_result$p.value >= alpha) {
  # A p-value of at least 0.05 means no significant departure from normality was detected.
  normality_message <- "No significant departure from normality was detected (this does not prove normality)."
  # Records the conclusion carefully.
} else {
  # A p-value below 0.05 suggests the sample is not normal.
  normality_message <- "The Shapiro-Wilk test suggests a departure from normality; results must be interpreted with caution."
}
cat(normality_message, "\n")
png("outputs/figures/fig_small_diagnostics.png", width = 3000, height = 1200, res = 300)
# Opens a wide PNG file for three diagnostic plots side by side.
par(mfrow = c(1, 3))
# Splits the drawing area into 1 row and 3 columns.
hist(small_g3, breaks = seq(floor(min(small_g3)) - 0.5, ceiling(max(small_g3)) + 0.5, by = 1),
     col = light_teal_color, border = navy_color,
     main = "Histogram (n = 20)", xlab = "Final Grade (G3)", ylab = "Frequency")
# Draws a histogram of the small sample with one bar per grade.
qqnorm(small_g3, pch = 19, col = navy_color, main = "Normal Q-Q Plot")
# Plots the sample quantiles against the quantiles of a normal distribution.
qqline(small_g3, col = red_color, lwd = 2)
# Adds the reference line; points close to it suggest approximate normality.
boxplot(small_g3, col = light_teal_color, border = navy_color,
        main = "Box Plot (n = 20)", ylab = "Final Grade (G3)")
# Draws a box plot of the small sample to look for outliers.
par(mfrow = c(1, 1))
# Resets the drawing area to a single plot.
invisible(dev.off())

# ---------- B. 95% confidence interval using Student's t ----------
t_critical <- qt(0.975, df = small_df)
# Critical t value with 19 degrees of freedom (2.5% in each tail).
margin_t <- t_critical * small_se
# Margin of error = t critical x SE.
lower_t <- small_mean - margin_t
# Lower limit of the 95% t interval.
upper_t <- small_mean + margin_t
# Upper limit of the 95% t interval.
width_t <- upper_t - lower_t
# Width of the 95% t interval.
captured_t <- lower_t <= population_mean_g3 & population_mean_g3 <= upper_t
# TRUE if the interval contains the known dataset mean.

# ---------- C. One-sample t-test ----------
t_statistic <- (small_mean - hypothesized_mean) / small_se
# Manual t statistic: (x-bar - 10) / SE.
t_p_value <- 2 * pt(-abs(t_statistic), df = small_df)
# Manual two-tailed p-value from the t distribution with 19 df.
if (t_p_value < alpha) {
  # Decision rule.
  t_decision <- "Reject H0"
  # Reject when p < alpha.
} else {
  t_decision <- "Fail to reject H0"
  # Do not reject when p >= alpha.
}
test_result <- t.test(small_g3, mu = hypothesized_mean, conf.level = 0.95)
# Performs the built-in two-tailed one-sample t-test against a reference mean of 10.
print(test_result)
cat("Manual: t =", format_number(t_statistic, 4), "| df =", small_df, "| p =", format_p_value(t_p_value),
    "| 95% CI = [", format_number(lower_t, 4), ",", format_number(upper_t, 4), "] | decision:", t_decision, "\n")
stopifnot(abs(t_statistic - as.numeric(test_result$statistic)) < 1e-8)
# Checks that the manual t statistic equals the built-in value.
stopifnot(abs(t_p_value - test_result$p.value) < 1e-8)
# Checks that the manual p-value equals the built-in value.
stopifnot(abs(lower_t - test_result$conf.int[1]) < 1e-8, abs(upper_t - test_result$conf.int[2]) < 1e-8)
# Checks that the manual confidence interval equals the built-in one.
if (shapiro_result$p.value < alpha) {
  # Only if normality looks doubtful, run a supporting non-parametric test.
  wilcox_result <- wilcox.test(small_g3, mu = hypothesized_mean, exact = FALSE)
  # Wilcoxon signed-rank test (tests the median/pseudo-median, NOT the mean).
  print(wilcox_result)
  wilcox_text <- format_p_value(wilcox_result$p.value)
  # Stores its p-value as text.
} else {
  # Normality looks acceptable, so no alternative test is needed.
  wilcox_text <- "not needed"
}
small_ci_table <- data.frame(Item = c("Sample size (n)", "Sample mean", "Sample standard deviation",
                                      "Standard error", "Degrees of freedom", "t critical value",
                                      "Margin of error", "Lower limit", "Upper limit", "Width"),
                             Manual = c(small_n, format_number(small_mean, 4), format_number(small_sd, 4),
                                        format_number(small_se, 4), small_df, format_number(t_critical, 4),
                                        format_number(margin_t, 4), format_number(lower_t, 4),
                                        format_number(upper_t, 4), format_number(width_t, 4)),
                             t.test = c("-", format_number(as.numeric(test_result$estimate), 4), "-",
                                        format_number(as.numeric(test_result$stderr), 4),
                                        as.numeric(test_result$parameter), "-", "-",
                                        format_number(test_result$conf.int[1], 4),
                                        format_number(test_result$conf.int[2], 4), "-"))
# Builds a table comparing manual and built-in confidence interval results.
print(small_ci_table)
write.csv(small_ci_table, "outputs/tables/small_ci.csv", row.names = FALSE)
small_test_table <- data.frame(Method = c("Manual calculation", "Built-in t.test()"),
                               t_Statistic = round(c(t_statistic, as.numeric(test_result$statistic)), 4),
                               df = c(small_df, as.numeric(test_result$parameter)),
                               P_Value = c(format_p_value(t_p_value), format_p_value(test_result$p.value)),
                               Decision = c(t_decision, ifelse(test_result$p.value < alpha, "Reject H0", "Fail to reject H0")))
# Builds a table comparing the manual and built-in t-tests.
print(small_test_table)
write.csv(small_test_table, "outputs/tables/small_sample_t_test.csv", row.names = FALSE)
# Saves the key results above so the PDF report can read them.
report_values <- save_value(report_values, "small_values", paste(sort(small_g3), collapse = ", "))
report_values <- save_value(report_values, "small_n", small_n)
report_values <- save_value(report_values, "small_mean", format_number(small_mean, 4))
report_values <- save_value(report_values, "small_variance", format_number(small_variance, 4))
report_values <- save_value(report_values, "small_sd", format_number(small_sd, 4))
report_values <- save_value(report_values, "small_se", format_number(small_se, 4))
report_values <- save_value(report_values, "small_se_fpc", format_number(small_se_fpc, 4))
report_values <- save_value(report_values, "small_fraction", format_number(small_sampling_fraction, 4))
report_values <- save_value(report_values, "small_df", small_df)
report_values <- save_value(report_values, "shapiro_w", format_number(as.numeric(shapiro_result$statistic), 4))
report_values <- save_value(report_values, "shapiro_p", format_p_value(shapiro_result$p.value))
report_values <- save_value(report_values, "small_outliers", ifelse(length(small_outliers) == 0, "none", paste(small_outliers, collapse = ", ")))
report_values <- save_value(report_values, "wilcox_p", wilcox_text)
report_values <- save_value(report_values, "t_critical", format_number(t_critical, 4))
report_values <- save_value(report_values, "margin_t", format_number(margin_t, 4))
report_values <- save_value(report_values, "lower_t", format_number(lower_t, 4))
report_values <- save_value(report_values, "upper_t", format_number(upper_t, 4))
report_values <- save_value(report_values, "width_t", format_number(width_t, 4))
report_values <- save_value(report_values, "captured_t", ifelse(captured_t, "yes", "no"))
report_values <- save_value(report_values, "t_statistic", format_number(t_statistic, 4))
report_values <- save_value(report_values, "t_p_value", format_p_value(t_p_value))
report_values <- save_value(report_values, "t_decision", t_decision)

# ---------- Figure: t distribution with rejection regions ----------
t_axis_limit <- max(4.5, abs(t_statistic) + 1)
# Makes the x-axis wide enough to show the observed t value.
t_values <- seq(-t_axis_limit, t_axis_limit, length.out = 600)
# Creates many t values for a smooth curve.
png("outputs/figures/fig_t_test.png", width = 2400, height = 1500, res = 300)
# Opens a PNG file for the t-test figure.
plot(t_values, dt(t_values, df = small_df), type = "l", lwd = 2, col = navy_color,
     main = paste("Small Sample t-Test: Student's t Distribution (df = ", small_df, ")", sep = ""),
     xlab = "t", ylab = "Density", ylim = c(0, 0.42))
# Draws the t distribution curve with 19 degrees of freedom.
lines(t_values, dnorm(t_values), lty = 3, col = "grey40", lwd = 2)
# Adds the standard normal curve (dotted) to show that t has heavier tails.
left_t_tail <- t_values[t_values <= -t_critical]
# t values in the left rejection region.
right_t_tail <- t_values[t_values >= t_critical]
# t values in the right rejection region.
polygon(c(left_t_tail, -t_critical), c(dt(left_t_tail, small_df), 0), col = red_color, border = NA)
# Shades the left rejection region.
polygon(c(t_critical, right_t_tail), c(0, dt(right_t_tail, small_df)), col = red_color, border = NA)
# Shades the right rejection region.
abline(v = c(-t_critical, t_critical), lty = 2, col = "grey30")
# Draws dashed lines at the critical values.
abline(v = t_statistic, col = teal_color, lwd = 3)
# Draws the observed t statistic.
legend("topleft",
       legend = c(paste("Rejection regions (|t| >", format_number(t_critical, 3), ")"),
                  paste("Observed t =", format_number(t_statistic, 3)),
                  "Standard normal (for comparison)"),
       fill = c(red_color, NA, NA), border = c(red_color, NA, NA),
       col = c(NA, teal_color, "grey40"), lwd = c(NA, 3, 2), lty = c(NA, 1, 3), bg = "white", box.col = "white", cex = 0.85)
# Adds a legend.
invisible(dev.off())

# ==================================================
# COMPARISON: LARGE SAMPLE VS SMALL SAMPLE
# ==================================================
comparison_table <- data.frame(
  Measure = c("Sample size (n)", "Random seed", "Sample mean", "Sample standard deviation",
              "Standard error", "Distribution used", "Critical value (95%)", "Degrees of freedom",
              "Margin of error (95%)", "95% confidence interval", "CI width (95%)",
              "Test statistic", "P-value", "Decision (alpha = 0.05)"),
  Large_Sample = c(large_n, 42, format_number(large_mean, 4), format_number(large_sd, 4),
                   format_number(large_se, 4), "Standard normal (z)", format_number(z_95, 4), "Not applicable",
                   format_number(margin_95, 4),
                   paste("[", format_number(lower_95, 4), ", ", format_number(upper_95, 4), "]", sep = ""),
                   format_number(width_95, 4), paste("z =", format_number(z_statistic, 4)),
                   format_p_value(z_p_value), z_decision),
  Small_Sample = c(small_n, 123, format_number(small_mean, 4), format_number(small_sd, 4),
                   format_number(small_se, 4), "Student's t", format_number(t_critical, 4), small_df,
                   format_number(margin_t, 4),
                   paste("[", format_number(lower_t, 4), ", ", format_number(upper_t, 4), "]", sep = ""),
                   format_number(width_t, 4), paste("t =", format_number(t_statistic, 4)),
                   format_p_value(t_p_value), t_decision)
)
# Builds the side-by-side comparison table of the two samples.
cat("\n----- Large vs small sample comparison -----\n")
print(comparison_table)
write.csv(comparison_table, "outputs/tables/comparison.csv", row.names = FALSE)
# Saves the key results above so the PDF report can read them.
report_values <- save_value(report_values, "width_ratio_small_large", format_number(width_t / width_95, 4))

# ---------- Figure: confidence interval comparison ----------
interval_labels <- c("Large n=100, 95% (z)", "Large n=100, 99% (z)", "Small n=20, 95% (t)")
# Labels for the three intervals.
interval_lower <- c(lower_95, lower_99, lower_t)
# Lower limits of the three intervals.
interval_upper <- c(upper_95, upper_99, upper_t)
# Upper limits of the three intervals.
interval_centre <- c(large_mean, large_mean, small_mean)
# Sample means at the centre of each interval.
png("outputs/figures/fig_ci_comparison.png", width = 2400, height = 1300, res = 300)
# Opens a PNG file for the confidence interval comparison.
par(mar = c(4.5, 11, 3, 1))
# Widens the left margin so the long interval labels fit.
plot(interval_centre, 1:3, xlim = c(min(interval_lower, hypothesized_mean) - 0.5, max(interval_upper) + 0.5),
     ylim = c(0.5, 3.5), pch = 19, col = navy_color, yaxt = "n",
     main = "Comparison of Confidence Intervals for Mean Final Grade",
     xlab = "Final Grade (G3)", ylab = "")
# Draws the three sample means as points.
segments(interval_lower, 1:3, interval_upper, 1:3, lwd = 4, col = c(teal_color, navy_color, red_color))
# Draws each confidence interval as a thick horizontal line.
axis(2, at = 1:3, labels = interval_labels, las = 1, cex.axis = 0.8)
# Writes the interval labels on the y-axis.
abline(v = population_mean_g3, lty = 2, col = "grey30")
# Dashed line at the true mean of the cleaned dataset.
abline(v = hypothesized_mean, lty = 3, col = red_color, lwd = 2)
# Dotted line at the hypothesized mean of 10.
legend("bottomright", legend = c("Dataset mean of G3", "Hypothesized mean = 10"),
       lty = c(2, 3), col = c("grey30", red_color), lwd = c(1, 2), bty = "n", cex = 0.8)
# Adds a legend.
par(mar = c(5, 4, 4, 2) + 0.1)
# Resets the margins to R's default.
invisible(dev.off())

# ==================================================
# VERIFICATION CHECKS
# ==================================================
stopifnot(large_n == 100, small_n == 20)
# Checks the sample sizes.
stopifnot(length(unique(large_sample_rows)) == 100, length(unique(small_sample_rows)) == 20)
# Checks that no row was selected twice (sampling without replacement).
stopifnot(small_df == 19)
# Checks the degrees of freedom.
stopifnot(lower_95 < upper_95, lower_99 < upper_99, lower_t < upper_t)
# Checks that every lower limit is below its upper limit.
stopifnot(width_99 > width_95)
# Checks that the 99% interval is wider than the 95% interval.
stopifnot(z_p_value >= 0, z_p_value <= 1, t_p_value >= 0, t_p_value <= 1)
# Checks that the p-values are valid probabilities.
stopifnot((z_p_value < alpha) == (z_decision == "Reject H0"))
# Checks that the z-test decision agrees with the p-value.
stopifnot((t_p_value < alpha) == (t_decision == "Reject H0"))
# Checks that the t-test decision agrees with the p-value.
stopifnot(all(abs(descriptive_table$IQR - (descriptive_table$Q3 - descriptive_table$Q1)) < 1e-10))
# Checks that IQR = Q3 - Q1 for every grade.
stopifnot(abs(var(students$G1) - sd(students$G1)^2) < 1e-10,
          abs(var(students$G2) - sd(students$G2)^2) < 1e-10,
          abs(var(students$G3) - sd(students$G3)^2) < 1e-10)
# Checks that variance = standard deviation squared.
figure_files <- c("fig_guardian_bar_chart.png", "fig_guardian_pie_chart.png", "fig_hist_G3.png",
                  "fig_hist_absences.png", "fig_box_G1.png", "fig_box_G2.png", "fig_box_G3.png",
                  "fig_box_grades_combined.png", "fig_z_test.png", "fig_small_diagnostics.png",
                  "fig_t_test.png", "fig_ci_comparison.png")
# Lists every figure the script should have created.
stopifnot(all(file.exists(paste("outputs/figures/", figure_files, sep = ""))))
# Checks that every figure file exists.
cat("\nALL VERIFICATION CHECKS PASSED.\n")
write.csv(report_values, "outputs/report_values.csv", row.names = FALSE)
# Saves all key values so the PDF report can read them directly.
sink()
# Stops copying the output to the text file.
