// =====================================================================
// Discussion Preparation Guide — Typst source
// Numbers are read from outputs/report_values.csv (written by statistics_project.R).
// Build from the project folder:
//   quarto typst compile --root . report/report_source/Discussion_Guide.typ Discussion_Preparation_Guide.pdf
// =====================================================================

#let student-name = "Ahmad Essam Abdelaziz"
#let student-id = "241001827"

#let navy = rgb("#1F3A5F")
#let teal = rgb("#2A9D8F")
#let light-teal = rgb("#E8F5F3")
#let zebra = rgb("#F4F7FA")
#let rule-grey = rgb("#D0D7DE")
#let warn = rgb("#C0392B")
#let warn-bg = rgb("#FDEDEC")
#let ok = rgb("#1E8449")
#let ok-bg = rgb("#E9F7EF")

#let values = {
  let d = (:)
  for row in csv("/outputs/report_values.csv").slice(1) { d.insert(row.at(0), row.at(1)) }
  d
}
#let val(key) = values.at(key)

#set document(title: "Discussion Preparation Guide")
#set text(font: ("Cambria", "Libertinus Serif"), size: 10.6pt, lang: "en")
#show math.equation: set text(font: ("Cambria Math", "New Computer Modern Math"))
#set par(justify: true, leading: 0.6em, spacing: 0.9em)
#show raw: set text(font: ("Consolas", "DejaVu Sans Mono"), size: 8.8pt)
#show raw.where(block: true): it => block(fill: zebra, inset: 7pt, radius: 3pt, width: 100%, it)
#set table(stroke: 0.5pt + rule-grey)

#set heading(numbering: "1.")
#show heading: set text(font: ("Segoe UI", "Calibri"), fill: navy)
#show heading.where(level: 1): it => {
  pagebreak(weak: true)
  block(below: 0.9em)[
    #if it.numbering != none {
      text(size: 10.5pt, fill: teal, weight: "bold")[PART #counter(heading).display("1")]
      linebreak()
    }
    #text(size: 18pt, weight: "bold")[#it.body]
    #v(-0.5em)
    #line(length: 100%, stroke: 1.2pt + teal)
  ]
}
#show heading.where(level: 2): set text(size: 12.5pt)
#show heading.where(level: 2): set block(above: 1.2em, below: 0.6em)

// ---------- helpers ----------
#let tbl(columns: auto, header: (), size: 9pt, ..cells) = {
  set text(size: size)
  set par(justify: false)
  table(
    columns: columns, inset: (x: 5pt, y: 4pt),
    align: left + horizon,
    fill: (x, y) => if y == 0 { navy } else if calc.even(y) { zebra } else { white },
    table.header(..header.map(h => text(fill: white, weight: "bold", h))),
    ..cells,
  )
}
#let box-note(title, body, color: teal, bg: light-teal) = block(
  width: 100%, fill: bg, inset: 9pt, radius: 3pt, stroke: (left: 3pt + color), breakable: true,
)[#text(weight: "bold", fill: color)[#title] \ #body]
#let say(body) = box-note([What to say], body)
#let qa(q, a) = block(width: 100%, breakable: false, below: 0.75em)[
  #text(weight: "bold", fill: navy)[Q. #q] \
  #a
]
#let section-card(title, lines, does, say-text, asked) = block(
  width: 100%, stroke: 0.6pt + rule-grey, radius: 4pt, inset: 0pt, below: 0.9em, breakable: false,
)[
  #block(width: 100%, fill: navy, inset: (x: 9pt, y: 5pt), radius: (top: 4pt))[
    #text(fill: white, weight: "bold")[#title] #h(1fr) #text(fill: rgb("#BFE3DF"), size: 9pt)[script lines #lines]
  ]
  #block(inset: (x: 10pt, y: 7pt))[
    #set text(size: 9.8pt)
    #set par(spacing: 0.6em)
    *What it does:* #does \
    *What to say:* #say-text \
    *If asked:* #asked
  ]
]

// =====================================================================
// COVER
// =====================================================================
#set page(paper: "a4", margin: (x: 2.1cm, y: 2.2cm), header: none, footer: none)
#align(center)[
  #v(2.2cm)
  #text(font: "Segoe UI", size: 11pt, fill: teal, tracking: 1.5pt)[STATISTICS FOR DATA SCIENCE — PROJECT DISCUSSION]
  #v(0.6cm)
  #text(font: "Segoe UI", size: 28pt, weight: "bold", fill: navy)[Discussion \ Preparation Guide]
  #v(0.4cm)
  #line(length: 50%, stroke: 1pt + teal)
  #v(0.4cm)
  #text(size: 12pt)[Statistical Analysis of Student Academic Performance Using R]
  #v(2.5cm)
  #block(width: 80%, fill: light-teal, inset: 14pt, radius: 4pt)[
    #set align(left)
    #set text(size: 10.5pt)
    *How to use this guide*
    + Read Part 1 and learn the *2-minute explanation* until you can say it without notes.
    + Memorise the *cheat card* (Part 2): every number your professor is likely to ask about.
    + Open `statistics_project.R` next to Part 3 and walk through the code section by section.
    + Practise the figures (Part 4), the questions (Part 6) and the traps (Part 7) out loud.
    + Try the live-change drills (Part 8) in RStudio at least once.
  ]
  #v(2.5cm)
  #text(size: 11pt)[#student-name · ID #student-id · Instructor: Dr. Muhammad Saad]
]

#set page(
  header: context {
    set text(size: 8.5pt, fill: rgb("#666666"))
    grid(columns: (1fr, 1fr), align: (left, right), [Discussion Preparation Guide], [#student-name — #student-id])
    v(-0.5em)
    line(length: 100%, stroke: 0.4pt + rule-grey)
  },
  footer: context { set text(size: 9pt, fill: navy); align(center)[#counter(page).display() / #counter(page).final().first()] },
)

#block(below: 0.8em)[
  #text(font: "Segoe UI", size: 18pt, weight: "bold", fill: navy)[Contents]
  #v(-0.5em)
  #line(length: 100%, stroke: 1.2pt + teal)
]
#show outline.entry.where(level: 1): set text(weight: "bold", fill: navy)
#outline(title: none, depth: 1)

// =====================================================================
= The Project in Two Minutes

Say this in your own words. Practise until it takes about two minutes.

#say[
"My project applies descriptive and inferential statistics in R to the *UCI Student Performance* dataset. I used the Portuguese-course file: *#val("original_rows") students* from two Portuguese schools and *#val("original_columns") variables*, including three grades on a 0–20 scale: G1, G2 and the final grade G3.

*First, cleaning.* I imported the file with `read.csv` using a semicolon separator and explored it with `head`, `tail`, `dim`, `str` and `summary`. I checked missing values with `is.na`, duplicate rows with `duplicated`, and checked every value against the ranges in the data dictionary. The data were already clean, so all #val("final_rows") rows were kept. #val("zero_final_grades") students have a final grade of 0. That is a valid grade, so I kept them. I converted the text columns to factors.

*Second, descriptive statistics.* For G1, G2 and G3 I calculated the mean, median, mode, range, variance, standard deviation, quartiles and IQR. The mean final grade is #val("population_mean_g3") and the median is #val("g3_median"). I wrote my own mode function because R's `mode()` returns the data type. The frequency table of guardian shows #val("most_frequent_percent")% of students have their mother as guardian. I drew a bar chart, a pie chart, histograms and box plots.

*Third, inference.* I took two random samples without replacement with fixed seeds: 100 students with seed 42 and 20 with seed 123. For the large sample, the 95% confidence interval for the mean final grade is #val("lower_95") to #val("upper_95"), and the 99% interval is wider, #val("lower_99") to #val("upper_99"). A z-test of 'mean = 10' gave z = #val("z_statistic") and a tiny p-value, so I rejected H0. For the small sample I first checked the t-test assumptions: the Shapiro–Wilk p-value is #val("shapiro_p"). The t-interval is #val("lower_t") to #val("upper_t") and the t-test gave t = #val("t_statistic"), p = #val("t_p_value"), so I rejected H0 again.

*Conclusion.* Both samples say the mean final grade is above the scale midpoint, but the large sample is about twice as precise. That shows why sample size matters."
]

== If you only remember five things
+ *Dataset:* 649 students, 33 variables, no missing values, no duplicates, nothing removed.
+ *G3:* mean #val("population_mean_g3"), median #val("g3_median"), SD #val("population_sd_g3"); slightly left-skewed because of #val("zero_final_grades") zeros.
+ *Large sample (z):* 95% CI [#val("lower_95"), #val("upper_95")], z = #val("z_statistic"), reject H0.
+ *Small sample (t):* 95% CI [#val("lower_t"), #val("upper_t")], t = #val("t_statistic"), df = 19, reject H0.
+ *Lesson:* larger n → smaller SE → narrower interval → stronger evidence.

// =====================================================================
= Cheat Card: Every Number You Need

#grid(columns: (1fr, 1fr), column-gutter: 10pt,
  [
    == Data
    #tbl(columns: (1fr, auto), header: ("Item", "Value"),
      [Rows × columns (before = after)], [#val("original_rows") × #val("original_columns")],
      [Missing values / duplicates], [#val("total_missing") / #val("number_of_duplicates")],
      [Invalid values / rows removed], [#val("number_of_invalid_rows") / #val("rows_removed")],
      [Numerical / ordinal / categorical], [#val("number_numerical") / #val("number_ordinal") / #val("number_categorical")],
      [Students with G3 = 0], [#val("zero_final_grades")],
    )
    == Descriptive (G3 unless stated)
    #tbl(columns: (1fr, auto), header: ("Measure", "Value"),
      [Mean G1 / G2 / G3], [11.399 / 11.570 / 11.906],
      [Median G3 (position 325)], [#val("g3_median")],
      [Mode G3 (104 students)], [#val("g3_mode")],
      [Range G3], [0 to 19 → 19],
      [Variance / SD G3], [#val("g3_variance") / #val("g3_sd")],
      [Q1 / Q3 / IQR G3], [#val("g3_q1") / #val("g3_q3") / 4],
      [Box plot outliers G1 / G2 / G3], [16 / 25 / 16],
      [Absences: mean / median / max], [#val("absences_mean") / #val("absences_median") / #val("absences_max")],
      [Guardian: mother / father / other], [455 / 153 / 41],
      [Mother share], [#val("most_frequent_percent")%],
    )
  ],
  [
    == Large sample (n = 100, seed 42)
    #tbl(columns: (1fr, auto), header: ("Item", "Value"),
      [Mean / SD], [#val("large_mean") / #val("large_sd")],
      [SE = s/√n], [#val("large_se")],
      [n/N · FPC factor · SE with FPC], [#val("large_fraction") · #val("large_fpc") · #val("large_se_fpc")],
      [z 95% / z 99%], [#val("z_95") / #val("z_99")],
      [Margin 95% / 99%], [#val("margin_95") / #val("margin_99")],
      [95% CI], [[#val("lower_95"), #val("upper_95")]],
      [99% CI], [[#val("lower_99"), #val("upper_99")]],
      [Width 95% / 99% / ratio], [#val("width_95") / #val("width_99") / #val("width_ratio")],
      [z statistic / p-value], [#val("z_statistic") / #val("z_p_value")],
      [Decision], [#val("z_decision")],
    )
    == Small sample (n = 20, seed 123)
    #tbl(columns: (1fr, auto), header: ("Item", "Value"),
      [Mean / SD], [#val("small_mean") / #val("small_sd")],
      [SE / df], [#val("small_se") / #val("small_df")],
      [Shapiro–Wilk W / p], [#val("shapiro_w") / #val("shapiro_p")],
      [t critical (0.975, 19)], [#val("t_critical")],
      [Margin / 95% CI], [#val("margin_t") / [#val("lower_t"), #val("upper_t")]],
      [Width (vs large: ×#val("width_ratio_small_large"))], [#val("width_t")],
      [t statistic / p-value], [#val("t_statistic") / #val("t_p_value")],
      [Decision], [#val("t_decision")],
    )
    #box-note([Settings])[α = 0.05, two-tailed, μ#sub[0] = 10 (scale midpoint), N = #val("population_size"), true dataset mean = #val("population_mean_g3").]
  ],
)

// =====================================================================
= Walking Through the R Code

Open `statistics_project.R` (1,108 lines) beside this part. Line numbers below are the script's real line numbers. The script uses only base R, in the lecture style: `<-`, vectors, data frames, built-in functions, small functions with `return()`, `if`/`else`, one `for` loop, and base plots.

#section-card([Part 0 — Setup], [14–62],
  [Creates the output folders, starts `sink()` so everything printed is also saved to `outputs/analysis_results.txt`, sets colours, and defines three tiny helpers: `format_number()`, `format_p_value()` and `save_value()`.],
  [“This part only prepares the project. The helpers format numbers and collect key results in a CSV so my PDF report reads the real numbers instead of me typing them.”],
  [`sink(..., split = TRUE)` sends output to the file *and* the console. `formatC(x, format = "f", digits = 3)` always shows 3 decimals.])

#section-card([1.1 Import and explore], [64–116],
  [`read.csv("data/student-por.csv", sep = ";")`, then `head`, `tail`, `dim`, `nrow`, `ncol`, `str`, `names`, `summary`. Builds the variable-type table with `sapply(students, class)` and `ifelse()` + `%in%`.],
  [“The file uses semicolons, so I set `sep`. I separated the 5 real numerical variables from 11 ordinal codes like `studytime`, whose numbers are categories, not measurements.”],
  [`%in%` checks whether each name is in a list. `sapply` applies `class()` to every column.])

#section-card([1.1 Missing values, duplicates, invalid values], [118–196],
  [`sum(is.na())`, `colSums(is.na())`, `sum(!complete.cases())`; `duplicated()`; logical range checks with `<`, `>`, `|`. Each check has an `if`/`else` that would clean the data if needed.],
  [“Everything was zero, so nothing was removed — but the `if` statements mean the code would still work on dirty data. I did not invent problems to clean.”],
  [`|` means OR (lecture: logical operations). `!` flips TRUE/FALSE. Zero grades are inside 0–20, so they are valid and kept.])

#section-card([1.1 Factors and cleaning summary], [197–272],
  [A `for` loop turns the 17 text columns into factors; `nlevels()` counts groups; a summary table compares before/after; four `stopifnot()` lines prove the dataset requirements; the cleaned CSV is saved.],
  [“A factor tells R the variable has fixed groups. `stopifnot` stops the script if, for example, fewer than 200 rows remain.”],
  [`students[[column_name]]` picks a column by a name stored in a variable (`$` needs the literal name).])

#section-card([1.2 Central tendency and dispersion], [273–428],
  [`find_mode()` (lines 278–297) uses `table()` and `max()` and handles ties. `describe_variable()` (304–...) computes mean, median, mode, min, max, range, `var`, `sd`, `quantile`, `IQR` and returns one table row; `rbind` stacks G1, G2, G3. Lines 366+ repeat the G3 calculation by hand and check it with `stopifnot`.],
  [“R's `mode()` gives the storage type, so I wrote my own. I also calculated the mean, variance and quartiles manually for G3 and confirmed they equal R's functions.”],
  [Ties: `names(frequency_table)[frequency_table == highest_frequency]` keeps every value with the top count. Quartiles use R's default type 7: position (n−1)p + 1.])

#section-card([1.3 Frequency distribution], [429–497],
  [`table(students$guardian)` → frequency; `/ total` → relative; `* 100` → percentage. Finds the most frequent category, checks totals (649, 1, 100) with `stopifnot`, draws `barplot()` and `pie()`.],
  [“Relative frequencies must add to 1 and percentages to 100 — I check both in the code.”],
  [`pos = 3` in `text()` writes the count above each bar. `paste(..., sep = "")` builds labels like “mother (70.1%)”.])

#section-card([1.4 Histograms and box plots], [498–595],
  [`hist()` of G3 with breaks −0.5, 0.5, …, 20.5 (one bar per grade) and of absences (bins of 2), with mean/median lines. A `for (i in 1:3)` loop draws the three box plots; `boxplot.stats()$out` counts outliers.],
  [“The breaks at half-numbers centre each bar on a whole grade. Outliers are points beyond 1.5 × IQR from the box — not errors.”],
  [`png()` opens a file, the plot is drawn into it, `dev.off()` saves it.])

#section-card([2.0 Inference settings], [596–611],
  [Sets N = `nrow(students)`, α = 0.05, μ#sub[0] = 10 and records the true dataset mean of G3.],
  [“Because I have all 649 students, I can check at the end whether my intervals really contain the true mean.”],
  [10 is the midpoint of the 0–20 scale.])

#section-card([2.1 Large sample (n = 100)], [612–812],
  [`set.seed(42)`; `sample(1:population_size, size = 100, replace = FALSE)`; sample mean, `var`, `sd`, SE = `sd / sqrt(n)`, FPC SE. CIs with `qnorm(0.975)` and `qnorm(0.995)`. z-test: `z = (mean − 10) / SE`, `p = 2 * pnorm(-abs(z))`, decision with `if`. Cross-check with `t.test()`. Draws the z-test curve.],
  [“`set.seed` makes the sample reproducible; `replace = FALSE` means no student is picked twice. With n = 100 the Central Limit Theorem lets me use z.”],
  [`qnorm(0.975)` = 1.96 because 2.5% is in each tail. `-abs(z)` puts z in the left tail so doubling gives the two-tailed p-value.])

#section-card([2.2 Small sample (n = 20)], [813–1011],
  [`set.seed(123)`; sample of 20; `shapiro.test()`, `boxplot.stats()`, and a histogram / Q-Q plot / box plot figure. CI with `qt(0.975, df = 19)`. Manual t and `2 * pt(-abs(t), 19)`, compared with `t.test(small_g3, mu = 10)` using `stopifnot` to 1e-8. A Wilcoxon test runs only if normality fails.],
  [“I checked the assumptions before the test. My manual numbers match `t.test()` exactly.”],
  [df = n − 1 = 19. Shapiro p > 0.05 means no evidence against normality — not proof of normality.])

#section-card([Comparison, figures, verification], [1012–1108],
  [Builds the large-vs-small table and the CI comparison plot, then 13 `stopifnot` checks (sizes, unique rows, df, lower < upper, 99% wider, p in [0, 1], decisions match p, IQR = Q3 − Q1, var = sd², figures exist). Saves `report_values.csv`; `sink()` stops logging.],
  [“The script verifies itself. It finishes with ‘ALL VERIFICATION CHECKS PASSED’.”],
  [If any check fails, R stops with an error showing which condition was FALSE.])

// =====================================================================
= Explaining Every Figure

#let fig-row(path, title, points) = grid(columns: (5.2cm, 1fr), column-gutter: 10pt, row-gutter: 0pt,
  image(path, width: 100%),
  [#text(weight: "bold", fill: navy)[#title] #v(-0.3em) #set text(size: 9.6pt); #set par(justify: false); #points],
)
#let gap = v(0.7em)

#fig-row("/outputs/figures/fig_guardian_bar_chart.png", [Bar chart of guardian],
  [x-axis: guardian group; y-axis: number of students. Bar height = frequency (written on top). Mother 455 is clearly the largest group; “other” is small (41). Best for comparing exact counts.])
#gap
#fig-row("/outputs/figures/fig_guardian_pie_chart.png", [Pie chart of guardian],
  [Each slice's angle is proportional to its share. Labels show percentages: 70.1%, 23.6%, 6.3%. Best for showing parts of a whole. Descriptive only — no cause.])
#gap
#fig-row("/outputs/figures/fig_hist_G3.png", [Histogram of G3],
  [x: final grade, one bar per grade; y: number of students. Most grades 8–17, peak at 10–11. Separate cluster at 0 (15 students) → long left tail. Mean (red dashed, 11.91) slightly *left* of median (navy, 12) → slight left skew.])
#gap
#fig-row("/outputs/figures/fig_hist_absences.png", [Histogram of absences],
  [Bins of 2 absences. 244 students have zero; median 2; a few up to 32 → strongly *right*-skewed. Mean 3.66 > median 2, so the median is the better “typical” value here.])
#gap
#fig-row("/outputs/figures/fig_box_grades_combined.png", [Box plots of G1, G2, G3],
  [Box = Q1 to Q3, thick line = median, whiskers to 1.5 × IQR, circles = outliers. G1 and G2: 10–13, G3: 10–14 with median 12. Low outliers near 0 are real students, not errors.])

#pagebreak(weak: true)
#fig-row("/outputs/figures/fig_z_test.png", [z-test figure],
  [Standard normal curve. Red tails: rejection regions beyond ±1.96 (2.5% each). Teal line: observed z = 5.28, far in the right tail → reject H0.])
#gap
#fig-row("/outputs/figures/fig_small_diagnostics.png", [Small-sample diagnostics],
  [Histogram: no strong skew. Q-Q plot: points close to the line (steps because grades are whole numbers). Box plot: no outliers. With Shapiro p = 0.19 → normality is reasonable.])
#gap
#fig-row("/outputs/figures/fig_t_test.png", [t-test figure],
  [t curve with df = 19 (solid) vs normal (dotted): t has heavier tails, so its critical values are ±2.093 instead of ±1.96. Observed t = 3.57 in the right rejection region.])
#gap
#fig-row("/outputs/figures/fig_ci_comparison.png", [Confidence interval comparison],
  [Three intervals: large 95%, large 99% (wider), small 95% (widest). All contain the true mean 11.906 (grey dashed) and none contains 10 (red dotted) — consistent with rejecting H0.])

// =====================================================================
= Concepts in One Line Each

#tbl(columns: (3.4cm, 4.4cm, 1fr), header: ("Concept", "Formula / R", "Plain meaning + our value"), size: 8.8pt,
  [Mean], [Σx / n; `mean()`], [Balance point. G3 = 11.906. Pulled by extremes.],
  [Median], [middle value; `median()`], [Half below, half above. G3 = 12. Robust.],
  [Mode], [most frequent; own `find_mode()`], [G3 = 11. Not R's `mode()` (that gives the data type).],
  [Range], [max − min], [19. Depends on only two values.],
  [Variance], [Σ(x − x̄)² / (n − 1); `var()`], [Spread in squared units. G3 = 10.437.],
  [Standard deviation], [√variance; `sd()`], [Typical distance from the mean, in grade points. 3.231.],
  [Q1, Q3, IQR], [`quantile()`, `IQR()`], [Middle 50% of G3 lies between 10 and 14; IQR = 4.],
  [Relative frequency], [f / n], [Proportion in a group. Mother = 0.7011.],
  [Population / sample], [N = 649 / n = 100 or 20], [We study a sample to learn about the population.],
  [Parameter / statistic], [μ / x̄], [μ is fixed and unknown; x̄ changes from sample to sample.],
  [Standard error], [s / √n], [Precision of x̄. 0.3125 (n = 100), 0.5889 (n = 20).],
  [Finite population correction], [SE × √(1 − n/N)], [Matters when n/N > 5%. Large sample 15.4% → SE 0.2874.],
  [Critical value], [`qnorm(0.975)`, `qt(0.975, 19)`], [Cut-off from the distribution: 1.96, 2.576, 2.093.],
  [Margin of error], [critical × SE], [Half the CI width. 0.6125 (large 95%).],
  [Confidence interval], [x̄ ± critical × SE], [Range of plausible values for μ.],
  [Confidence level], [95%, 99%], [Long-run success rate of the *method*.],
  [Degrees of freedom], [n − 1], [Values free to vary after estimating the mean: 19.],
  [Null / alternative], [H0: μ = 10, H1: μ ≠ 10], [H0 = “no difference”; two-tailed test.],
  [Test statistic], [(x̄ − μ#sub[0]) / SE], [How many SEs x̄ is from 10. z = 5.28, t = 3.57.],
  [p-value], [`2*pnorm(-abs(z))`], [Chance of a result this extreme if H0 were true.],
  [Significance level α], [0.05], [Risk of rejecting a true H0 (Type I error) we accept.],
  [Type II error], [—], [Failing to reject a false H0. Smaller with larger n (more power).],
  [Power], [—], [Chance of detecting a real difference. Grows with n.],
  [Central Limit Theorem], [—], [For large n, x̄ is approximately normal even if data are not.],
)

// =====================================================================
= Discussion Questions and Model Answers

== About the dataset and cleaning
#qa([Why this dataset?], [Real, public, documented (UCI with a DOI), easy to understand, 649 rows, five numerical variables and categorical variables with 2–5 groups — it meets every requirement.])
#qa([Why only the Portuguese file?], [More students (649 vs 395), and combining would mix two courses and count about 382 students twice.])
#qa([Why `sep = ";"`?], [The file uses semicolons; with the default comma, all 33 variables would end up in one column.])
#qa([Did you find missing values or duplicates?], [No: 0 and 0. The code still contains `if` statements that would handle them. Without a student ID, I would not automatically delete duplicates — identical rows could be different students.])
#qa([Why keep the 15 zero grades?], [0 is valid on the 0–20 scale. Deleting real values because they are unusual biases results. I reported their effect (left skew).])
#qa([Why factors?], [A factor marks a variable as categorical with fixed levels, so `table`, `summary` and `barplot` treat it as groups, not text.])
#qa([Why aren't `Medu` or `studytime` numerical?], [Their numbers are codes for ordered categories (studytime 2 = “2–5 hours”). Averaging codes can mislead.])

== About descriptive statistics
#qa([Mean vs median vs mode?], [Average (sensitive to extremes), middle value (robust), most frequent value. G3: 11.906, 12, 11.])
#qa([Why not R's `mode()`?], [In R, `mode()` returns the storage type (“numeric”). My `find_mode()` uses `table()` and `max()`, returns all tied values, and says “No mode” if all values are equally frequent.])
#qa([Why divide by n − 1?], [Deviations from x̄ are slightly smaller than from the true μ; dividing by n − 1 corrects this so the sample variance is unbiased. `var()` and `sd()` do this.])
#qa([Variance vs standard deviation?], [Variance is in squared units; the SD is its square root, in grade points, so it is easier to interpret.])
#qa([What does `range()` return?], [The minimum and maximum, not their difference. The range value is `max(x) - min(x)`.])
#qa([How do you know G3 is left-skewed?], [The histogram has a long left tail (zeros) and the mean (11.906) is below the median (12).])
#qa([What is an outlier in a box plot?], [A point beyond Q1 − 1.5·IQR or Q3 + 1.5·IQR. It is unusual, not automatically wrong.])

== About sampling and inference
#qa([What does `set.seed()` do?], [Fixes the start of R's random number generator, so `sample()` picks the same rows every time — results are reproducible.])
#qa([What does `replace = FALSE` mean?], [Sampling without replacement: each student can appear at most once, like a real survey.])
#qa([Did you choose seeds to get good results?], [No. They were fixed before running the analysis and never changed. Changing seeds until a result looks good would be cheating (p-hacking).])
#qa([Why z for n = 100 but t for n = 20?], [With n = 100 the CLT makes x̄ approximately normal and s estimates σ well. With n = 20, s is uncertain, so the t distribution's heavier tails give an honest, wider interval.])
#qa([What is the standard error?], [The typical distance between x̄ and μ across repeated samples: s/√n. 0.3125 for n = 100.])
#qa([Why is the 99% CI wider?], [Higher confidence needs a larger critical value (2.576 vs 1.96), so a larger margin. Width 1.61 vs 1.22 (ratio 1.314).])
#qa([Interpret the 95% CI.], [We are 95% confident μ lies between 11.04 and 12.26: 95% of intervals made this way would contain μ. Not “95% probability μ is in this interval”.])
#qa([What is the p-value here?], [If the true mean were 10, the chance of getting a sample mean at least as far from 10 as ours is 1.29e-07 (large) or 0.0021 (small).])
#qa([What is the finite population correction?], [When sampling without replacement a large part of a finite population, SE shrinks by √(1 − n/N). n/N = 15.4% for n = 100 (SE 0.3125 → 0.2874); 3.1% for n = 20 (negligible).])
#qa([What are the t-test assumptions and did you check them?], [Random sample, independence, approximately normal population without extreme outliers. Checked with histogram, Q-Q plot, box plot and Shapiro–Wilk (p = 0.19).])
#qa([What if normality had failed?], [Report it honestly; do not change the seed or delete values. A Wilcoxon signed-rank test could support the result, but it tests the median, not the mean. My script runs it automatically only if Shapiro p < 0.05.])
#qa([Why do the two samples have different means?], [Sampling variability — different students. Both intervals contain the true dataset mean 11.906.])
#qa([Why is the large sample more precise?], [SE = s/√n: √100 = 10 vs √20 ≈ 4.47, and z (1.96) < t (2.093). Its interval is about half as wide.])
#qa([Statistical vs practical significance?], [Statistical: unlikely to be chance. Practical: big enough to matter. About 1.7–2 points above 10 on a 20-point scale is moderate.])
#qa([Why μ#sub[0] = 10?], [It is the midpoint of the 0–20 scale; the test asks whether students perform above the middle.])
#qa([Limitations?], [Two schools, one year (2005–2006) — no generalising to all students; whole-number grades; zeros cause skew; one sample per analysis; descriptive results are not causal.])

// =====================================================================
= Traps: Say This, Not That

#tbl(columns: (1fr, 1fr), header: ("Do NOT say", "Say instead"), size: 9.2pt,
  text(fill: warn)[“There is a 95% probability that μ is in [11.04, 12.26].”], text(fill: ok)[“95% of intervals built this way contain μ; we are 95% confident.”],
  text(fill: warn)[“We accept H0.” / “H0 is true.”], text(fill: ok)[“We fail to reject H0” (not needed here — we rejected).],
  text(fill: warn)[“The p-value is the probability that H0 is true.”], text(fill: ok)[“The probability of data this extreme *if* H0 were true.”],
  text(fill: warn)[“Shapiro–Wilk proved the data are normal.”], text(fill: ok)[“It found no significant departure from normality.”],
  text(fill: warn)[“The outliers are errors, so I should delete them.”], text(fill: ok)[“They are valid, unusual observations; I kept them.”],
  text(fill: warn)[“Having a mother as guardian causes …”], text(fill: ok)[“The table only describes how students are distributed.”],
  text(fill: warn)[“A larger sample always gives a smaller p-value.”], text(fill: ok)[“Usually, because SE is smaller — but it depends on the data.”],
  text(fill: warn)[“`mode()` gives the mode.”], text(fill: ok)[“`mode()` gives the storage type; I wrote `find_mode()`.”],
  text(fill: warn)[“`range()` gives the range.”], text(fill: ok)[“`range()` gives min and max; range = `max - min`.”],
  text(fill: warn)[“The results apply to all students in Portugal.”], text(fill: ok)[“They apply to these 649 students or similar students.”],
  text(fill: warn)[“Variance uses n.”], text(fill: ok)[“Sample variance uses n − 1.”],
)

#box-note([Lecture slips you noticed (only if relevant)], [The slides say `exp(log10(4))` equals 4 — it is about 1.826 (`exp(log(4))` is 4). They give `log(exp(2 + cos(pi)))` ≈ 3 — it equals 1. They give `1+2/3*4-5` = 4/3 — it equals −4/3. Mention politely, and show it in R if asked.], color: navy, bg: zebra)

// =====================================================================
= Live-Change Drills

Your professor may ask you to change something and rerun. Practise each once in RStudio, then run `source("statistics_project.R")`.

#tbl(columns: (3.6cm, 5.2cm, 1fr), header: ("If asked to…", "Edit this", "What happens / what to say"), size: 8.8pt,
  [Use another seed], [`set.seed(42)` (line 614) or `set.seed(123)` (line 815)], [Different students → slightly different mean, CI and p-value. “That is sampling variability.”],
  [Change the sample size], [`size = 100` / `size = 20` in `sample()`; update `stopifnot(large_n == 100, small_n == 20)` and `small_df == 19` in the verification part], [Bigger n → smaller SE → narrower CI.],
  [Use a 90% CI], [`qnorm(0.95)` instead of `qnorm(0.975)`; `qt(0.95, df)`], [Smaller critical value (1.645) → narrower interval, less confidence.],
  [Test μ#sub[0] = 12], [`hypothesized_mean <- 10` → `12`], [z and t become close to 0 → likely “fail to reject H0” (12 is inside the CIs).],
  [Use α = 0.01], [`alpha <- 0.05` → `0.01`], [Critical value 2.576; our p-values are still below 0.01 → still reject.],
  [Analyse G2 instead of G3], [`large_sample$G3` / `small_sample$G3` → `$G2`], [New mean/SE/CI; reread the conclusions.],
  [Frequency table of Mjob], [`students$guardian` → `students$Mjob`; give 5 colours], [5 bars/slices; most frequent category changes.],
  [Histogram of age], [copy the `hist(students$absences, …)` block; change column and labels], [Age 15–22, mostly 16–18.],
  [Quick check in the Console], [`mean(students$G3)`, `table(students$guardian)`, `t.test(small_g3, mu = 10)`], [Shows you can use R live, not just run a script.],
)

#box-note([Night-before checklist], [
- [ ] Say the 2-minute explanation without notes.
- [ ] Know the cheat-card numbers for G3, the two CIs and the two tests.
- [ ] Explain `set.seed`, `replace = FALSE`, `find_mode`, `qnorm(0.975)`, `pt(-abs(t), df)`.
- [ ] Explain one figure of each type.
- [ ] Run the script once in RStudio and see “ALL VERIFICATION CHECKS PASSED”.
- [ ] Try one live-change drill.
- [ ] Review the “Say this, not that” table.
])
