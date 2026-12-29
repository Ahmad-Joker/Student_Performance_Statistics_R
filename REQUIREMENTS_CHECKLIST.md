# Requirements Checklist

Each requirement from `Project_Requirements.txt` is listed with where it is done and what proves it.
"R:" gives line numbers in `statistics_project.R`. "PDF p." gives the page in `report/Statistics_Project_Report.pdf` (28 pages).
Status was checked after the final run: `Rscript statistics_project.R` finished with exit code 0 and printed `ALL VERIFICATION CHECKS PASSED.`

## Dataset requirements

| Requirement | Implementation location | Output evidence | Status |
|---|---|---|---|
| Real-world dataset | UCI Student Performance, `data/student-por.csv` | Source and DOI in PDF p. 4 and References p. 27 | Done |
| At least 200 observations after cleaning | R: 211–239, `stopifnot(final_rows >= 200)` | 649 rows (`cleaning_summary.csv`, PDF p. 9) | Done |
| At least 5 numerical columns | R: 92–112, `stopifnot(number_numerical >= 5)` | age, absences, G1, G2, G3 (`variable_types.csv`, PDF p. 4, 8) | Done |
| At least 2 categorical columns | R: 197–239, `stopifnot(number_categorical >= 2)` | 17 categorical factors (PDF p. 8) | Done |
| One categorical variable with 3 or more groups | R: 197–239, `stopifnot(any(number_of_levels >= 3))` | guardian has 3 groups, Mjob 5 (PDF p. 4) | Done |

## Part 1.1 Data exploration and cleaning

| Requirement | Implementation location | Output evidence | Status |
|---|---|---|---|
| Import the dataset | R: 67–70 `read.csv(..., sep = ";")` | PDF p. 7 (3.1) | Done |
| Display first and last six observations | R: 72–78 `head()`, `tail()` | `analysis_results.txt`; Tables 2–3, PDF p. 7; full rows in `head_all_columns.csv`, `tail_all_columns.csv` | Done |
| Display dimensions and structure | R: 79–90 `dim()`, `nrow()`, `ncol()`, `str()`, `names()` | `analysis_results.txt`; PDF p. 7 (3.3) | Done |
| Identify the data type of each variable | R: 92–113 `sapply(students, class)` + statistical type | `variable_types.csv`; Table 4, PDF p. 8 | Done |
| Check missing values and handle them | R: 118–137 `is.na()`, `colSums()`, `complete.cases()`, `if` | 0 missing values; `missing_values.csv`; PDF p. 8 (3.4) | Done (none found, no treatment needed) |
| Check duplicated records and handle them | R: 139–152 `duplicated()`, `if` | 0 duplicates; PDF p. 8 (3.5) | Done (none found) |
| Provide a statistical summary | R: 115–116 `summary(students)`; Part 1.2 tables | `analysis_results.txt`; Tables 7–8, PDF p. 10 | Done |
| Explain the data-cleaning techniques used | PDF Chapter 3 | PDF p. 7–9, incl. range validation (Table 5) and factor conversion | Done |
| (extra) Dimensions before and after cleaning | R: 211–232 | `cleaning_summary.csv`; Table 6, PDF p. 9 | Done |

## Part 1.2 Central tendency and dispersion (at least 3 numerical columns)

| Requirement | Implementation location | Output evidence | Status |
|---|---|---|---|
| Mean | R: 304–351 `describe_variable()` → `mean()` | Table 7, PDF p. 10 | Done (G1, G2, G3 + age, absences) |
| Median | `median()` | Table 7 | Done |
| Mode | R: 278–297 own `find_mode()` (handles ties / no mode), tested R: 298–303 | Table 7; explanation PDF p. 11 | Done |
| Range | `max(x) - min(x)` (min and max also shown) | Table 7 | Done |
| Variance | `var()` (sample, n − 1) | Table 7 | Done |
| Standard deviation | `sd()` | Table 7 | Done |
| Q1 and Q3 | `quantile(x, 0.25)`, `quantile(x, 0.75)` | Table 7 | Done |
| IQR | `IQR()`; checked IQR = Q3 − Q1 (R: verification) | Table 7 | Done |
| Summary table | R: 352–355 `rbind()` | `descriptive_statistics.csv`; Table 7, PDF p. 10 | Done |
| (extra) Worked G3 calculation | R: 366–411 manual mean, variance, sd, median, quartiles with `stopifnot` checks | PDF p. 10–12 | Done |

## Part 1.3 Frequency distribution (guardian)

| Requirement | Implementation location | Output evidence | Status |
|---|---|---|---|
| Frequency distribution table | R: 429–451 `table()` | `guardian_frequency_table.csv`; Table 9, PDF p. 13 | Done |
| Relative frequency | `frequency / total` | Table 9 (sums to 1, checked) | Done |
| Percentage frequency | `relative * 100` | Table 9 (sums to 100, checked) | Done |
| Most frequent category | R: 453–457 | "mother" (455, 70.11%), PDF p. 13 | Done |
| Bar chart | R: 470–485 `barplot()` | `fig_guardian_bar_chart.png`; Figure 2, PDF p. 13 | Done |
| Pie chart | R: 486–496 `pie()` with percentage labels | `fig_guardian_pie_chart.png`; Figure 3, PDF p. 13 | Done |

## Part 1.4 Data visualization

| Requirement | Implementation location | Output evidence | Status |
|---|---|---|---|
| Histograms for at least 2 numerical columns | R: 501–542 `hist()` | G3 and absences: `fig_hist_G3.png`, `fig_hist_absences.png`; Figures 4–5, PDF p. 13–14 | Done |
| Box plots for at least 3 numerical columns | R: 544–593 `boxplot()` | `fig_box_G1/G2/G3.png`, `fig_box_grades_combined.png`; Figures 6–7, PDF p. 14–15; outliers in Table 10 | Done |

## Part 2 General

| Requirement | Implementation location | Output evidence | Status |
|---|---|---|---|
| Use the same cleaned dataset | R: 596+ uses `students` after cleaning | PDF p. 16 | Done |
| Random sampling without replacement | `sample(..., replace = FALSE)` R: 616, 817 | Unique rows checked in verification; `large_sample_rows.csv`, `small_sample_rows.csv` | Done |
| `set.seed()` for reproducibility | `set.seed(42)` R: 614, `set.seed(123)` R: 815 | PDF p. 16, 20 | Done |
| alpha = 0.05, 95% confidence | R: 600–602 | All tests and intervals | Done |

## Part 2.1 Large sample (n = 100)

| Requirement | Implementation location | Output evidence | Status |
|---|---|---|---|
| Random sample of 100 | R: 612–645 | n = 100 checked by `stopifnot` | Done |
| 95% CI for the mean | R: 646–658 `qnorm(0.975)` | [11.0375, 12.2625]; Table 12, PDF p. 17 | Done |
| 99% CI for the same variable | R: 660–666 `qnorm(0.995)` | [10.8451, 12.4549]; Table 12 | Done |
| Compare widths and explain | R: 691–693; verification `width_99 > width_95` | 1.6099 vs 1.2249 (ratio 1.3142); PDF p. 18; Figure 11 | Done |
| Select a variable and a meaningful hypothesized mean | G3, mu0 = 10 (scale midpoint) R: 602 | PDF p. 18 | Done |
| Appropriate hypothesis test | R: 703–751 large-sample z-test (+ FPC version + `t.test()` cross-check) | z = 5.2801, p = 1.291e-07; `large_z_test.csv`; Figure 8 | Done |
| Interpret results | PDF p. 18–19 (8-step procedure) | "Reject H0; mean is above 10" | Done |
| (extra) Finite population correction | R: 634–637, 674–689 | `large_ci_fpc.csv`; Table 13, PDF p. 17–18 | Done |

## Part 2.2 Small sample (n = 20)

| Requirement | Implementation location | Output evidence | Status |
|---|---|---|---|
| Random sample of 20 | R: 813–844 | n = 20, df = 19 checked by `stopifnot` | Done |
| 95% CI using Student's t | R: 881–893 `qt(0.975, 19)` | [10.8673, 13.3327]; Table 15, PDF p. 21–22 | Done |
| Interpret the CI | PDF p. 21 | Done | Done |
| Hypothesized mean | mu0 = 10 | PDF p. 22 | Done |
| One-sample t-test if assumptions hold | Assumptions R: 846–879 (`shapiro.test`, Q-Q plot, box plot); test R: 895–953 (manual + `t.test()`, equal to 1e-8) | Shapiro p = 0.1928, no outliers (Figure 9, PDF p. 20); t = 3.5658, p = 0.0021 (Table 16) | Done |
| Interpret results | PDF p. 22 | "Reject H0" | Done |

## Part 3 Report sections

| Requirement | Location in PDF | Status |
|---|---|---|
| 3.1 Title, objective, dataset description, source, observations and variables, selected variables | Cover; Chapter 1, p. 4–5 (Table 1) | Done |
| 3.2 Cleaning techniques; dimensions before and after | Chapter 3, p. 7–9 (Table 6) | Done |
| 3.3 Summary tables, frequency tables, bar charts, pie charts, histograms, box plots | Chapter 4, p. 10–15 | Done |
| 3.4 CI calculations, test procedures, test statistics and p-values, large vs small comparison, interpretation | Chapters 5–7, p. 16–25 (Table 17, Figure 11) | Done |
| Deliverables: PDF report + R code | `report/Statistics_Project_Report.pdf`, `statistics_project.R` | Ready (not submitted for you) |

## Open items and limitations

- Student name, ID and submission date are filled in on the cover (edit the top of the `.typ` file and rebuild to change them).
- The report is 28 pages, longer than the suggested 15–22, because of the step-by-step explanations.
- A few explanation sentences quote rounded numbers. They match the current results but do not update automatically if you change parameters.
- R was installed for this project in a per-user location that only Claude's app can see. If RStudio says it cannot find R, install R from https://cran.r-project.org/ yourself.
