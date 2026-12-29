# Study Guide: Student Performance Statistics Project

Use this to revise before the discussion. All numbers come from the final run of `statistics_project.R` (see `outputs/analysis_results.txt`).

---

## Section A: The project in about two minutes (say this out loud)

> "My project applies descriptive and inferential statistics in R to the UCI Student Performance dataset. I used the Portuguese-course file: 649 secondary-school students from two Portuguese schools and 33 variables, including three grades on a 0 to 20 scale: G1, G2 and the final grade G3.
>
> First I imported the file with `read.csv` using a semicolon separator, and explored it with `head`, `tail`, `dim`, `str` and `summary`. I checked for missing values with `is.na`, for duplicate rows with `duplicated`, and checked that every value was inside the range in the data dictionary. The data were already clean: no missing values, no duplicates and no impossible values, so I kept all 649 rows. Fifteen students have a final grade of 0. That is a valid grade, so I kept them and discussed them. I converted the text columns to factors.
>
> For descriptive statistics I calculated the mean, median, mode, range, variance, standard deviation, quartiles and IQR of G1, G2 and G3. The mean final grade is 11.91 and the median is 12. I wrote my own mode function because R's `mode()` gives the data type, not the statistical mode. I built a frequency table for the guardian variable: 70% of students have their mother as guardian. I drew a bar chart, a pie chart, histograms of G3 and absences, and box plots of the three grades.
>
> For inference I took two random samples without replacement with fixed seeds: 100 students with seed 42 and 20 students with seed 123. For the large sample I used the normal approximation. The 95% confidence interval for the mean final grade is 11.04 to 12.26 and the 99% interval is 10.85 to 12.45, which is wider because the critical value is bigger. A z-test of 'mean equals 10', the middle of the scale, gave z = 5.28 and a tiny p-value, so I rejected H0. I also showed the finite population correction, because 100 is 15% of 649.
>
> For the small sample I first checked the t-test assumptions with a histogram, a Q-Q plot, a box plot and the Shapiro-Wilk test (p = 0.19). They looked fine. The 95% t-interval is 10.87 to 13.33, and the t-test gave t = 3.57 and p = 0.002, so I rejected H0 again. My manual calculations matched `t.test()` exactly.
>
> Comparing them: both samples reach the same conclusion, but the large sample has about half the standard error and half the interval width, and much stronger evidence. That shows why sample size matters."

---

## Section B: R functions cheat sheet

| Function | What it does | Why we used it | Simple example |
|---|---|---|---|
| `read.csv()` | Reads a CSV file into a data frame | Import the dataset (`sep = ";"`) | `read.csv("data/student-por.csv", sep = ";")` |
| `head()` / `tail()` | First / last 6 rows | Required display | `head(students)` |
| `dim()`, `nrow()`, `ncol()` | Dimensions, rows, columns | Dataset size before and after cleaning | `dim(students)` gives `649 33` |
| `str()` | Structure: each column's type and first values | Required display | `str(students)` |
| `names()` | Column names | Exploration | `names(students)` |
| `class()` | R type of an object | Identify data types | `class(students$G3)` gives `"integer"` |
| `sapply()` | Applies a function to every column | Get all column classes at once | `sapply(students, class)` |
| `summary()` | Min, Q1, median, mean, Q3, max | Statistical summary | `summary(students)` |
| `is.na()` | TRUE for missing values | Missing-value check | `sum(is.na(students))` |
| `colSums()` | Column totals | Missing values per column | `colSums(is.na(students))` |
| `complete.cases()` | TRUE for rows with no NA | Count/remove incomplete rows | `sum(!complete.cases(students))` |
| `duplicated()` | TRUE for repeated rows | Duplicate check | `sum(duplicated(students))` |
| `factor()` | Converts to a categorical variable | Categorical columns | `factor(students$guardian)` |
| `nlevels()` / `levels()` | Number / names of groups | Check 3+ groups | `levels(students$guardian)` |
| `mean()`, `median()` | Average, middle value | Central tendency | `mean(students$G3)` |
| `table()` | Counts each value | Frequency table, mode | `table(students$guardian)` |
| `max()`, `min()` | Largest, smallest | Range, mode | `max(x) - min(x)` |
| `range()` | Returns `c(min, max)`, not the range value | Shown as a warning | `range(c(4,7,3))` gives `3 7` |
| `var()`, `sd()` | Sample variance / standard deviation (n − 1) | Dispersion | `sd(students$G3)` |
| `quantile()` | Quartiles / percentiles | Q1, Q3 | `quantile(x, 0.25)` |
| `IQR()` | Q3 − Q1 | Dispersion | `IQR(x)` |
| `sum()`, `length()`, `sqrt()`, `sort()` | Basic maths | Manual calculations | `sum(x) / length(x)` |
| `round()`, `formatC()` | Rounding / fixed decimals | Tidy tables | `round(3.14159, 2)` |
| `paste()` | Joins text | Labels, ties in the mode | `paste("a", "b", sep = "")` |
| `data.frame()`, `rbind()` | Build / stack tables | Summary tables | `rbind(row1, row2)` |
| `write.csv()` | Saves a table to a file | Save results | `write.csv(t, "file.csv", row.names = FALSE)` |
| `barplot()`, `pie()` | Bar / pie chart | Frequency charts | `barplot(table(students$guardian))` |
| `hist()` | Histogram | Distribution shape | `hist(students$G3)` |
| `boxplot()`, `boxplot.stats()` | Box plot / its outliers | Spread and outliers | `boxplot(students$G1)` |
| `png()`, `dev.off()` | Open / close an image file | Save figures | `png("a.png"); hist(x); dev.off()` |
| `abline()`, `legend()`, `text()`, `axis()` | Add lines, legend, labels, axis | Clear graphs | `abline(v = mean(x))` |
| `set.seed()` | Fixes the random numbers | Reproducible samples | `set.seed(42)` |
| `sample()` | Random selection | Sampling without replacement | `sample(1:649, 100, replace = FALSE)` |
| `qnorm()` | Normal critical value | z for 95% / 99% CIs | `qnorm(0.975)` gives 1.96 |
| `pnorm()` | Normal probability | z-test p-value | `2 * pnorm(-abs(z))` |
| `qt()` / `pt()` | t critical value / probability | t interval and p-value | `qt(0.975, 19)` gives 2.093 |
| `t.test()` | One-sample t-test with CI | Check manual results | `t.test(x, mu = 10)` |
| `shapiro.test()` | Normality test | Check t-test assumption | `shapiro.test(small_g3)` |
| `qqnorm()`, `qqline()` | Q-Q plot and line | Visual normality check | `qqnorm(x); qqline(x)` |
| `stopifnot()` | Stops with an error if a condition is FALSE | Automatic checks | `stopifnot(nrow(students) >= 200)` |
| `sink()` | Copies printed output to a file | Save the console log | `sink("out.txt", split = TRUE)` |
| `function()`, `return()` | Define your own function | `find_mode`, `describe_variable` | see script |
| `if` / `else`, `for` | Decisions / loops | Cleaning decisions, factor loop | see script |

---

## Section C: Formulas and symbols

| Name | Formula | Symbols |
|---|---|---|
| Mean | x̄ = Σxᵢ / n | xᵢ = each value, n = count |
| Median | value at position (n + 1)/2 of the sorted data (odd n) | |
| Range | max − min | |
| Sample variance | s² = Σ(xᵢ − x̄)² / (n − 1) | n − 1 = degrees of freedom |
| Standard deviation | s = √s² | |
| Quartile position (R default) | h = (n − 1)p + 1 | p = 0.25 or 0.75 |
| IQR | Q3 − Q1 | |
| Box plot fences | Q1 − 1.5·IQR and Q3 + 1.5·IQR | outliers lie outside |
| Relative frequency | f / n | f = category count |
| Percentage | (f / n) × 100 | |
| Standard error | SE = s / √n | |
| SE with finite population correction | SE × √(1 − n/N) | N = population size |
| Large-sample CI | x̄ ± z·SE | z = 1.96 (95%), 2.576 (99%) |
| Small-sample CI | x̄ ± t(α/2, n−1)·SE | t = 2.093 for df = 19 |
| Margin of error | critical value × SE | half the CI width |
| z statistic | z = (x̄ − μ₀) / SE | μ₀ = 10 |
| t statistic | t = (x̄ − μ₀) / SE, df = n − 1 | |
| Two-tailed p-value | 2·pnorm(−\|z\|) or 2·pt(−\|t\|, df) | |

**Our key numbers.** N = 649; dataset G3 mean 11.906, sd 3.231.
Large sample: x̄ = 11.65, s = 3.1249, SE = 0.3125, 95% CI [11.0375, 12.2625], 99% CI [10.8451, 12.4549], z = 5.2801, p = 1.29e-07.
Small sample: x̄ = 12.10, s = 2.6338, SE = 0.5889, t-crit = 2.093, 95% CI [10.8673, 13.3327], t = 3.5658, p = 0.0021.

---

## Section D: Expected discussion questions with model answers

1. **Why did you choose this dataset?** It is real, public, well documented (UCI, with a DOI), easy to understand, has 649 rows, five meaningful numerical variables and categorical variables with 2 to 5 groups. So it meets every requirement.
2. **Why only the Portuguese file?** It has more students (649 vs 395). Combining the two would mix two different courses and count about 382 students twice.
3. **Descriptive vs inferential statistics?** Descriptive statistics summarise the data we have (means, tables, graphs). Inferential statistics use a sample to draw conclusions about a population, with a stated uncertainty (confidence intervals, tests).
4. **Why `sep = ";"`?** The file separates values with semicolons. With the default comma, everything would end up in one column.
5. **Did you find missing values?** No: `sum(is.na(students))` = 0, so no treatment was needed. The code still has an `if` that would remove incomplete rows if there were any.
6. **What about duplicates?** `duplicated()` found 0. Even if it found some, I would be careful, because there is no student ID: identical rows might be different students.
7. **Why keep the 15 zero final grades?** 0 is a valid grade on the 0–20 scale. Deleting real values because they are unusual would bias the results. I reported their effect (left skew) instead.
8. **Why did you use a factor?** A factor tells R a variable is categorical with a fixed set of groups (levels). Then `table`, `summary` and `barplot` treat it as categories, not text.
9. **Why are `Medu` or `studytime` not numerical?** Their numbers are codes for ordered categories (e.g. studytime 2 = "2 to 5 hours"). Averaging codes can be misleading.
10. **Mean vs median vs mode?** The mean is the average (affected by extreme values); the median is the middle value (robust); the mode is the most frequent value. For G3: 11.906, 12 and 11.
11. **Why didn't you use the built-in `mode()`?** In R, `mode()` returns the storage type ("numeric"), not the most frequent value. I wrote `find_mode()` with `table()` and `max()`. It returns all tied values and "No mode" if all values are equally frequent.
12. **Variance vs standard deviation?** Variance is the average squared deviation, in squared units. The standard deviation is its square root, in the original units (grade points). G3: 10.437 and 3.231.
13. **Why divide by n − 1?** Using x̄ instead of the unknown μ makes deviations slightly too small. Dividing by n − 1 corrects this, so the sample variance is an unbiased estimate of the population variance. `var()` and `sd()` do this.
14. **What is the IQR?** Q3 − Q1: the spread of the middle 50%. For G3, 14 − 10 = 4. It is not affected by outliers.
15. **Why does `range()` not give the range?** `range(x)` returns the minimum and maximum. The range value is `max(x) - min(x)`.
16. **What does a histogram show?** The shape of a numerical distribution: where values cluster, spread, skewness, gaps. G3 is bell-shaped with a cluster at 0 (slight left skew). Absences are strongly right-skewed.
17. **What does a box plot show?** Median, Q1, Q3 (the box), whiskers up to 1.5 × IQR, and outliers as circles. It is good for comparing groups, like G1, G2 and G3.
18. **Are the box plot outliers errors?** Not necessarily. They are only far from the middle. All of ours are valid grades.
19. **What does the frequency table tell you?** 70.11% of students have their mother as guardian, 23.57% their father, 6.32% other. It describes; it does not explain causes.
20. **Bar chart or pie chart, which is better?** Bar charts compare counts more accurately; pie charts show shares of a whole. We used both as required.
21. **What does `set.seed()` do?** It fixes the starting point of R's random number generator, so `sample()` picks the same rows every time. That makes the results reproducible.
22. **Why sample without replacement / what does `replace = FALSE` mean?** Each student can be selected at most once, so the sample has 100 (or 20) different students, as in a real survey.
23. **Why two different seeds?** So the two samples are drawn independently. They may share a few students; that is fine.
24. **Did you choose the seeds to get significant results?** No. The seeds were fixed before looking at results and never changed.
25. **What is the standard error?** The typical distance between a sample mean and the population mean: s/√n. Large sample 0.3125, small 0.5889.
26. **Why the normal approximation for the large sample?** With n = 100, the Central Limit Theorem makes x̄ approximately normal, and s is a good estimate of σ. So we use z critical values. `t.test()` gives almost the same interval.
27. **Why the t distribution for the small sample?** σ is unknown and n is small, so s is uncertain. The t distribution has heavier tails to account for that, which gives a wider, honest interval.
28. **What are degrees of freedom?** The number of values free to vary after estimating the mean: n − 1 = 19. Fewer df means heavier tails and a bigger critical value.
29. **Why is the 99% CI wider than the 95% CI?** More confidence needs a larger critical value (2.576 vs 1.96), so a larger margin of error. Ours: width 1.61 vs 1.22, ratio 1.314.
30. **What does "95% confident" mean?** If we repeated the sampling many times, about 95% of the intervals built this way would contain μ. It does not mean μ has a 95% chance of being in this particular interval.
31. **What is the significance level?** α = 0.05: the risk of rejecting H0 when it is actually true (Type I error) that we accept.
32. **What is the p-value?** The probability of getting a result at least as extreme as ours if H0 were true. A small p-value means the data are unlikely under H0.
33. **When do we reject H0?** When p-value < α (or when the test statistic is beyond the critical values). Both of our tests rejected H0.
34. **What does "fail to reject H0" mean?** Not enough evidence against H0. It does **not** prove H0 is true.
35. **Why μ₀ = 10?** It is the midpoint of the 0–20 scale, so the test asks whether students do better than the middle of the scale.
36. **What is the finite population correction?** When we sample without replacement a large part (more than about 5%) of a finite population, the true SE is smaller: SE × √(1 − n/N). Large sample: n/N = 15.4%, SE goes from 0.3125 to 0.2874. Small sample: 3.1%, negligible.
37. **What are the assumptions of the one-sample t-test?** A random sample, independent observations, and an approximately normal population (no extreme outliers). We checked with the histogram, Q-Q plot, box plot and Shapiro-Wilk test (p = 0.19).
38. **Does Shapiro-Wilk p = 0.19 prove normality?** No. It only means no significant departure was found. With 20 values the test has low power, so we also looked at the plots.
39. **What would you do if normality failed?** Report it honestly, not change the seed or delete values, and possibly add a Wilcoxon signed-rank test, which tests the median, not the mean. The script does this automatically if Shapiro-Wilk p < 0.05.
40. **Why did the large and small samples give different means?** Sampling variability: different students are chosen. Both intervals still contain the true dataset mean of 11.906.
41. **Why is the large-sample result more precise?** SE = s/√n: √100 = 10 vs √20 ≈ 4.47, and the z critical value is smaller than t. So the interval is about half as wide (1.22 vs 2.47).
42. **What is statistical power?** The chance of detecting a real difference. Larger samples have smaller SEs and so more power. Our large sample gave z = 5.28 vs t = 3.57.
43. **Statistical vs practical significance?** Statistical significance means a difference is unlikely to be chance. Practical significance means it is big enough to matter. A mean about 1.7–2 points above 10 on a 20-point scale is moderate.
44. **Limitations?** Two schools in one year (not all students); grades are whole numbers; the zero grades create skew; each result comes from one sample; descriptive results are not causal.
45. **How did you verify the results?** `stopifnot()` checks: sample sizes, unique rows, df = 19, lower < upper, 99% wider than 95%, p-values in [0, 1], decisions agree with p-values, IQR = Q3 − Q1, variance = sd², manual t-test = `t.test()` within 1e-8, and all figures exist.

**Lecture slips to be aware of (not copied):** the slides say `exp(log10(4))` equals 4, but it is about 1.826 (`exp(log(4))` is 4). They give `log(exp(2 + cos(pi)))` as about 3, but it equals 1. They give `1+2/3*4-5` as 4/3, but it equals −4/3. Check these in R if asked.

---

## Section E: Practical modifications (how to change things yourself)

All of these are edits in `statistics_project.R`. After any change, run the script again, then rebuild the PDF (README, "Regenerate the report") and reread the explanation text.

| Change | What to edit |
|---|---|
| Different dataset | Change the `read.csv(...)` line and `sep`, then update `numerical_columns`, `ordinal_columns`, the range checks in Step 5, and the variable names used later (`G1`, `G2`, `G3`, `guardian`, `absences`). |
| Different numerical variable for inference | Replace `large_sample$G3` and `small_sample$G3` with another column, e.g. `large_sample$G2`. Update `hypothesized_mean` to a sensible value. |
| Different random seed | Change `set.seed(42)` or `set.seed(123)`. |
| Different sample size | Change `size = 100` or `size = 20` in `sample()`. Update the `stopifnot(large_n == 100, small_n == 20)` and `stopifnot(small_df == 19)` checks to match. |
| Different confidence level | 90% two-sided: `qnorm(0.95)` and `qt(0.95, df)`; in general `qnorm(1 - alpha/2)`. Also set `conf.level` in `t.test()`. |
| Different hypothesized mean | Change `hypothesized_mean <- 10`. |
| Different significance level | Change `alpha <- 0.05`. Decisions and critical values update automatically. |
| Different histogram variable | Copy the `hist(students$absences, ...)` block and change the column and labels. |
| Different box plot variables | Change `grade_columns` and `grade_titles`, or the `boxplot(students$G1, ...)` call. |
| Different frequency variable | Replace `students$guardian` with another factor, e.g. `students$Mjob`, and give `guardian_colors` the right number of colours. |
| Recalculate everything | `source("statistics_project.R")` |
| Regenerate the PDF | `quarto typst compile --root . report/report_source/Statistics_Project_Report.typ report/Statistics_Project_Report.pdf` |
