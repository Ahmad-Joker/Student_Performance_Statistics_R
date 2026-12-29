// =====================================================================
// Statistics Project Report — Typst source
// Every number in this report is read from files written by
// statistics_project.R (outputs/report_values.csv and outputs/tables/*.csv).
// Re-run the R script first, then compile this file (see README.md).
// =====================================================================

// ---------- Student details: EDIT THESE BEFORE SUBMITTING ----------
#let student-name = "Ahmad Essam Abdelaziz"
#let student-id = "241001827"
#let submission-date = "10/12/2026"

// ---------- Colours ----------
#let navy = rgb("#1F3A5F")
#let teal = rgb("#2A9D8F")
#let light-teal = rgb("#E8F5F3")
#let zebra = rgb("#F4F7FA")
#let rule-grey = rgb("#D0D7DE")

// ---------- Read the values produced by R ----------
#let values = {
  let d = (:)
  for row in csv("/outputs/report_values.csv").slice(1) {
    d.insert(row.at(0), row.at(1))
  }
  d
}
#let val(key) = values.at(key)

// ---------- Helpers ----------
#let csv-table(path, header: none, columns: none, size: 9pt, first-left: true) = {
  let rows = csv(path)
  let head = if header == none { rows.at(0) } else { header }
  let body = rows.slice(1)
  set text(size: size)
  table(
    columns: if columns == none { head.len() } else { columns },
    align: (x, y) => if x == 0 and first-left { left + horizon } else { center + horizon },
    fill: (x, y) => if y == 0 { navy } else if calc.even(y) { zebra } else { white },
    stroke: 0.5pt + rule-grey,
    inset: (x: 5pt, y: 4pt),
    table.header(..head.map(h => text(fill: white, weight: "bold", h))),
    ..body.flatten(),
  )
}

#let simple-table(columns: auto, size: 9pt, header: (), ..cells) = {
  set text(size: size)
  table(
    columns: columns,
    align: (x, y) => if x == 0 { left + horizon } else { left + horizon },
    fill: (x, y) => if y == 0 { navy } else if calc.even(y) { zebra } else { white },
    stroke: 0.5pt + rule-grey,
    inset: (x: 5pt, y: 4pt),
    table.header(..header.map(h => text(fill: white, weight: "bold", h))),
    ..cells,
  )
}

#let note(title: "Note", body) = block(
  width: 100%, fill: light-teal, inset: 9pt, radius: 3pt,
  stroke: (left: 3pt + teal),
)[#text(weight: "bold", fill: navy)[#title.] #body]

// The seven-question explanation card used for every major procedure.
#let concept(title, what, why, formula, symbols, code, result, meaning) = block(
  width: 100%, breakable: true, stroke: 0.6pt + rule-grey, radius: 4pt, inset: 0pt, below: 1.1em,
)[
  #block(width: 100%, fill: navy, inset: (x: 9pt, y: 6pt), radius: (top: 4pt))[
    #text(fill: white, weight: "bold", size: 10.5pt)[#title]
  ]
  #block(inset: (x: 10pt, y: 7pt))[
    #set par(spacing: 0.65em)
    #set text(size: 9.8pt)
    *1. What are we calculating?* #what \
    *2. Why?* #why \
    *3. Formula:* #formula
    *4. Symbols:* #symbols \
    *5. In R:*
    #block(fill: zebra, inset: 6pt, radius: 2pt, width: 100%, text(size: 8.5pt, code))
    *6. Our result:* #result \
    *7. Meaning:* #meaning
  ]
]

// ---------- Document settings ----------
#set document(title: "Statistical Analysis of Student Academic Performance Using R")
#set text(font: ("Cambria", "Libertinus Serif"), size: 10.6pt, lang: "en")
#show math.equation: set text(font: ("Cambria Math", "New Computer Modern Math"))
#set par(justify: true, leading: 0.62em, spacing: 0.95em)
#show raw: set text(font: ("Consolas", "DejaVu Sans Mono"), size: 8.8pt)
#show raw.where(block: true): it => block(fill: zebra, inset: 8pt, radius: 3pt, width: 100%, it)
#set table(stroke: 0.5pt + rule-grey)
#show figure.where(kind: table): set figure.caption(position: top)
#show figure.caption: it => text(size: 9.5pt, fill: navy)[#text(weight: "bold")[#it.supplement #context it.counter.display(it.numbering).] #it.body]
#set figure(gap: 0.6em)
#show figure: set block(above: 1.1em, below: 1.2em)

#set heading(numbering: "1.1")
#show heading: set text(font: ("Segoe UI", "Calibri"), fill: navy)
#show heading.where(level: 1): it => {
  pagebreak(weak: true)
  v(0.4em)
  block(below: 1.0em)[
    #if it.numbering != none {
      text(size: 11pt, fill: teal, weight: "bold")[CHAPTER #counter(heading).display("1")]
      linebreak()
    }
    #text(size: 19pt, weight: "bold")[#it.body]
    #v(-0.5em)
    #line(length: 100%, stroke: 1.2pt + teal)
  ]
}
#show heading.where(level: 2): set text(size: 13pt)
#show heading.where(level: 2): set block(above: 1.3em, below: 0.7em)
#show heading.where(level: 3): set text(size: 11pt)

// =====================================================================
// COVER PAGE
// =====================================================================
#set page(paper: "a4", margin: (x: 2.2cm, y: 2.3cm), header: none, footer: none)

#align(center)[
  #v(1.2cm)
  #text(font: "Segoe UI", size: 15pt, weight: "bold", fill: navy)[Arab Academy for Science, Technology \ and Maritime Transport (AAST)]
  #v(0.2cm)
  #text(font: "Segoe UI", size: 12pt, fill: teal)[College of Artificial Intelligence]
  #v(2.4cm)
  #line(length: 60%, stroke: 1pt + teal)
  #v(0.5cm)
  #text(font: "Segoe UI", size: 11pt, fill: navy, tracking: 1.5pt)[STATISTICS FOR DATA SCIENCE — COURSE PROJECT]
  #v(0.5cm)
  #text(font: "Segoe UI", size: 24pt, weight: "bold", fill: navy)[Statistical Analysis of \ Student Academic Performance \ Using R]
  #v(0.5cm)
  #text(size: 11.5pt, fill: rgb("#444444"))[Descriptive and inferential statistics on the \ UCI Student Performance dataset (Portuguese course)]
  #v(0.5cm)
  #line(length: 60%, stroke: 1pt + teal)
  #v(2.6cm)
  #set text(size: 11.5pt)
  #table(
    columns: (4.2cm, 7cm), stroke: none, align: (right, left), inset: 6pt,
    text(fill: navy, weight: "bold")[Student name:], student-name,
    text(fill: navy, weight: "bold")[Student ID:], student-id,
    text(fill: navy, weight: "bold")[Course:], [Statistics for Data Science],
    text(fill: navy, weight: "bold")[Instructor:], [Dr. Muhammad Saad],
    text(fill: navy, weight: "bold")[Submission date:], submission-date,
  )
]

// =====================================================================
// MAIN PAGE STYLE
// =====================================================================
#set page(
  header: context {
    set text(size: 8.5pt, fill: rgb("#666666"))
    grid(columns: (1fr, 1fr), align: (left, right),
      [Statistics for Data Science — Course Project],
      [Student Academic Performance Using R])
    v(-0.5em)
    line(length: 100%, stroke: 0.4pt + rule-grey)
  },
  footer: context {
    set text(size: 9pt, fill: navy)
    align(center)[Page #counter(page).display() of #counter(page).final().first()]
  },
)

// =====================================================================
// EXECUTIVE SUMMARY
// =====================================================================
#heading(numbering: none, outlined: true)[Executive Summary]

*Objective.* This project applies descriptive and inferential statistics to a real-world dataset using the R programming language, following the techniques taught in the course lecture "Introduction to R".

*Dataset.* We used the public UCI Student Performance dataset (Portuguese language course, file `student-por.csv`). It describes #val("original_rows") secondary-school students from two Portuguese schools using #val("original_columns") variables, including three grades on a 0–20 scale: G1 (first period), G2 (second period) and G3 (final grade).

*Methods.* We imported and explored the data, checked missing values, duplicates and invalid values, calculated measures of central tendency and dispersion for G1, G2 and G3, built a frequency distribution of the student's guardian, and drew bar charts, pie charts, histograms and box plots. For inference, we drew two simple random samples without replacement — a large sample of 100 students (seed 42) and a small sample of 20 students (seed 123) — and computed confidence intervals and hypothesis tests for the mean final grade.

*Key findings.*
- The dataset was already clean: #val("total_missing") missing values, #val("number_of_duplicates") duplicated rows and #val("number_of_invalid_rows") out-of-range values, so all #val("final_rows") rows were kept.
- The mean final grade was #val("population_mean_g3") (median #val("g3_median"), standard deviation #val("population_sd_g3")). Grades rise slightly from G1 to G3. #val("zero_final_grades") students have a final grade of 0, which creates a long left tail.
- The most common guardian was the *#val("most_frequent_guardian")* (#val("most_frequent_count") students, #val("most_frequent_percent")%).
- Large sample (n = 100): 95% CI for the mean final grade = [#val("lower_95"), #val("upper_95")]; 99% CI = [#val("lower_99"), #val("upper_99")]. The z-test of $H_0: mu = 10$ gave $z = #val("z_statistic")$, p-value = #val("z_p_value") → *#val("z_decision")*.
- Small sample (n = 20): 95% t-interval = [#val("lower_t"), #val("upper_t")]. The one-sample t-test gave $t = #val("t_statistic")$ (df = #val("small_df")), p-value = #val("t_p_value") → *#val("t_decision")*.
- Both samples lead to the same conclusion: the mean final grade is significantly above the scale midpoint of 10. The small-sample interval is about #val("width_ratio_small_large") times as wide as the large-sample interval, showing how a larger sample gives a more precise estimate.

// =====================================================================
// TABLE OF CONTENTS
// =====================================================================
#pagebreak()
#block(below: 1em)[
  #text(font: "Segoe UI", size: 19pt, weight: "bold", fill: navy)[Table of Contents]
  #v(-0.5em)
  #line(length: 100%, stroke: 1.2pt + teal)
]
#show outline.entry.where(level: 1): set text(weight: "bold", fill: navy)
#show outline.entry.where(level: 1): set block(above: 1.0em)
#outline(title: none, depth: 2, indent: 1.5em)

// =====================================================================
// CHAPTER 1: INTRODUCTION
// =====================================================================
= Introduction

== Project title and objective
*Title:* Statistical Analysis of Student Academic Performance Using R.

*Objective:* to apply descriptive statistics (summaries, tables and graphs) and inferential statistics (confidence intervals and hypothesis tests) to a real dataset, using R for every calculation, and to interpret the results in plain language.

== Dataset description and source
The *Student Performance* dataset was collected by Paulo Cortez and Alice Silva from two Portuguese secondary schools, Gabriel Pereira (GP) and Mousinho da Silveira (MS), using school reports and questionnaires. It is published by the UCI Machine Learning Repository (DOI: 10.24432/C5TG7T). The repository provides two files: one for Mathematics and one for Portuguese language. We use only the Portuguese file, `student-por.csv`, because it has more students (#val("original_rows")). The two files were *not* combined.

The file has *#val("original_rows") observations* (one row per student) and *#val("original_columns") variables*. Values are separated by semicolons.

*Why this dataset?* It is real, public and well documented; it comes from education, which is easy to understand; it has more than 200 rows; and it contains numerical grades (ideal for means, confidence intervals and tests) as well as categorical variables with two or more groups (ideal for frequency tables and charts).

== Research questions
+ What are the typical value and the spread of students' grades in the three grading periods?
+ How are students distributed across guardian types, and which guardian type is most common?
+ What does the shape of the distribution of final grades and absences look like?
+ Using random samples, what is a plausible range for the mean final grade of the student population?
+ Is the mean final grade different from 10, the midpoint of the 0–20 scale?
+ How do the results from a large sample (n = 100) and a small sample (n = 20) differ?

== Selected variables
The variable definitions below come from the official data dictionary (`data/student_data_dictionary.txt`).

#figure(kind: table, caption: [Variable dictionary of the variables used in this project])[
  #simple-table(columns: (2.0cm, 3.8cm, 1fr), header: ("Variable", "Type", "Description (from the data dictionary)"),
    [`age`], [Numerical], [Student's age in years (15 to 22).],
    [`absences`], [Numerical (count)], [Number of school absences (0 to 93).],
    [`G1`], [Numerical], [First-period grade (0 to 20).],
    [`G2`], [Numerical], [Second-period grade (0 to 20).],
    [`G3`], [Numerical], [Final grade (0 to 20). Main variable for inference.],
    [`guardian`], [Categorical, 3 groups], [Student's guardian: "mother", "father" or "other". Used for the frequency distribution.],
    [`sex`], [Categorical, 2 groups], [Student's sex: "F" (female) or "M" (male).],
    [`school`], [Categorical, 2 groups], [Student's school: "GP" (Gabriel Pereira) or "MS" (Mousinho da Silveira).],
    [`Mjob`], [Categorical, 5 groups], [Mother's job: "teacher", "health", "services", "at_home" or "other".],
  )
]

The dataset therefore satisfies all requirements: at least 200 observations, at least five numerical variables (age, absences, G1, G2, G3), at least two categorical variables (#val("number_categorical") in total), and at least one categorical variable with three or more groups (guardian has 3; Mjob has 5).

#note(title: "Integer codes are not measurements")[Eleven columns (for example `Medu`, `studytime`, `health`) store categories as numbers such as 1–5. Their numbers are *ordinal codes*, not real quantities — "studytime = 2" means "2 to 5 hours", not "2 hours". We therefore did not treat them as numerical measurements.]

// =====================================================================
// CHAPTER 2: METHODOLOGY
// =====================================================================
= Project Methodology and Workflow

The whole analysis is in one commented R script, `statistics_project.R`, organised in the same order as the assignment. Only base R is used (no extra packages), in the style of the course lecture: variables created with `<-`, vectors, data frames, built-in statistical functions (`mean()`, `var()`, `table()` …), small user-defined functions with `return()`, `if`/`else` statements, a `for` loop, and base plotting functions (`barplot()`, `pie()`, `hist()`, `boxplot()`). @fig-flow shows the workflow.

#let fc-node(x, y, w, h, label, shape: "rect", fill: white) = place(dx: x - w / 2, dy: y)[
  #if shape == "ellipse" {
    ellipse(width: w, height: h, fill: navy, stroke: none, inset: 0pt)[
      #align(center + horizon, text(fill: white, weight: "bold", size: 9pt, label))]
  } else if shape == "diamond" {
    box(width: w, height: h)[
      #place(polygon(fill: rgb("#FFF4E0"), stroke: 0.9pt + rgb("#C98A1B"),
        (w / 2, 0pt), (w, h / 2), (w / 2, h), (0pt, h / 2)))
      #place(center + horizon, box(width: w * 0.62, align(center, text(size: 8pt, label))))]
  } else {
    box(width: w, height: h, fill: fill, stroke: 0.9pt + navy, radius: 3pt)[
      #align(center + horizon, text(size: 8.5pt, label))]
  }
]
#let fc-line(x1, y1, x2, y2) = place(line(start: (x1, y1), end: (x2, y2), stroke: 0.9pt + navy))
#let fc-arrow(x, y1, y2) = {
  fc-line(x, y1, x, y2 - 4pt)
  place(polygon(fill: navy, (x - 3.5pt, y2 - 6pt), (x + 3.5pt, y2 - 6pt), (x, y2)))
}
#let fc-label(x, y, t) = place(dx: x, dy: y, text(size: 7.5pt, fill: teal, weight: "bold", t))

#figure(kind: image, caption: [Project workflow from data import to the final report])[
  #scale(82%, reflow: true)[#box(width: 440pt, height: 600pt)[
    #let cx = 220pt
    #let bw = 230pt
    #let bh = 22pt
    #fc-node(cx, 0pt, 110pt, 24pt, [Start], shape: "ellipse")
    #fc-arrow(cx, 24pt, 36pt)
    #fc-node(cx, 36pt, bw, bh, [Import real-world dataset (`read.csv`)])
    #fc-arrow(cx, 58pt, 70pt)
    #fc-node(cx, 70pt, bw, bh, [Explore: `head`, `tail`, `dim`, `str`, `summary`])
    #fc-arrow(cx, 92pt, 104pt)
    #fc-node(cx, 104pt, bw, bh, [Check missing values, duplicates, ranges])
    #fc-arrow(cx, 126pt, 138pt)
    #fc-node(cx, 138pt, 150pt, 50pt, [Problems found?], shape: "diamond")
    #fc-line(cx + 75pt, 163pt, 385pt, 163pt)
    #fc-arrow(385pt, 163pt, 176pt)
    #fc-label(300pt, 152pt, [Yes])
    #fc-node(385pt, 176pt, 106pt, 34pt, [Treat the problem; \ document the decision])
    #fc-line(385pt, 210pt, 385pt, 230pt)
    #fc-line(385pt, 230pt, cx + bw / 2, 230pt)
    #fc-arrow(cx, 188pt, 220pt)
    #fc-label(cx + 5pt, 194pt, [No])
    #fc-node(cx, 220pt, bw, bh, [Clean and validate dataset; convert factors])
    #fc-arrow(cx, 242pt, 254pt)
    #fc-node(cx, 254pt, bw, bh, [Descriptive statistics (G1, G2, G3)])
    #fc-arrow(cx, 276pt, 288pt)
    #fc-node(cx, 288pt, bw, bh, [Frequency distribution and visualization])
    #fc-arrow(cx, 310pt, 322pt)
    #fc-node(cx, 322pt, bw, bh, [Random sampling without replacement])
    #fc-line(cx, 344pt, cx, 352pt)
    #fc-line(110pt, 352pt, 330pt, 352pt)
    #fc-arrow(110pt, 352pt, 362pt)
    #fc-arrow(330pt, 352pt, 362pt)
    #let lw = 190pt
    #fc-node(110pt, 362pt, lw, bh, [*Large sample:* n = 100, seed 42], fill: light-teal)
    #fc-node(330pt, 362pt, lw, bh, [*Small sample:* n = 20, seed 123], fill: light-teal)
    #fc-arrow(110pt, 384pt, 396pt)
    #fc-arrow(330pt, 384pt, 396pt)
    #fc-node(110pt, 396pt, lw, bh, [Sample statistics and SE (with FPC)])
    #fc-node(330pt, 396pt, lw, bh, [Check t-test assumptions])
    #fc-arrow(110pt, 418pt, 430pt)
    #fc-arrow(330pt, 418pt, 430pt)
    #fc-node(110pt, 430pt, lw, bh, [95% and 99% CIs (z, `qnorm`)])
    #fc-node(330pt, 430pt, lw, bh, [95% CI (Student's t, `qt`)])
    #fc-arrow(110pt, 452pt, 464pt)
    #fc-arrow(330pt, 452pt, 464pt)
    #fc-node(110pt, 464pt, lw, bh, [z-test of H#sub[0]: μ = 10 (`pnorm`)])
    #fc-node(330pt, 464pt, lw, bh, [One-sample t-test (`t.test`)])
    #fc-line(110pt, 486pt, 110pt, 496pt)
    #fc-line(330pt, 486pt, 330pt, 496pt)
    #fc-line(110pt, 496pt, 330pt, 496pt)
    #fc-arrow(cx, 496pt, 506pt)
    #fc-node(cx, 506pt, bw, bh, [Compare and interpret results])
    #fc-arrow(cx, 528pt, 540pt)
    #fc-node(cx, 540pt, bw, bh, [Generate final report (PDF)])
    #fc-arrow(cx, 562pt, 574pt)
    #fc-node(cx, 574pt, 110pt, 24pt, [End], shape: "ellipse")
  ]]
] <fig-flow>

*General settings.* Significance level $alpha = 0.05$; default confidence level 95%; two-tailed alternative hypotheses; simple random sampling without replacement with `sample(..., replace = FALSE)`; fixed seeds (42 and 123) chosen *before* looking at any results and never changed.

// =====================================================================
// CHAPTER 3: DATA PREPROCESSING
// =====================================================================
= Data Preprocessing

== Importing the dataset
```r
students <- read.csv("data/student-por.csv", sep = ";")
# Imports the dataset. The file uses semicolons (;) between values, not commas.
```
`read.csv()` reads the file into a *data frame* — a table in which each row is a student and each column is a variable. The argument `sep = ";"` is required because this file separates values with semicolons; with the default comma separator, R would put all 33 variables into a single column.

== First and last observations
The dataset has 33 columns, which is too many to print readably on one page. Tables 2 and 3 show a selection of nine columns; the complete first and last six rows (all 33 columns) are saved in `outputs/tables/head_all_columns.csv` and `tail_all_columns.csv`, and printed in `outputs/analysis_results.txt`.

#figure(kind: table, caption: [First six observations — `head(students)` (selected columns)])[
  #csv-table("/outputs/tables/first_six_rows_selected.csv",
    header: ("Row", "school", "sex", "age", "guardian", "Mjob", "absences", "G1", "G2", "G3"), first-left: false)
]
#figure(kind: table, caption: [Last six observations — `tail(students)` (selected columns)])[
  #csv-table("/outputs/tables/last_six_rows_selected.csv",
    header: ("Row", "school", "sex", "age", "guardian", "Mjob", "absences", "G1", "G2", "G3"), first-left: false)
]

== Dimensions, structure and data types
`dim(students)` returned *#val("original_rows") rows and #val("original_columns") columns*. `str(students)` showed that the columns are stored in two R classes: `character` (text, e.g. `school`, `guardian`) and `integer` (whole numbers, e.g. `age`, `G3`). Table 4 lists the R class and the *statistical* type of every variable (created with `sapply(students, class)`).

#figure(kind: table, caption: [Data type of every variable (R class and statistical type)])[
  #let rows = csv("/outputs/tables/variable_types.csv").slice(1)
  #let half = calc.ceil(rows.len() / 2)
  #set text(size: 8.2pt)
  #grid(columns: (1fr, 1fr), column-gutter: 8pt,
    table(columns: (2.0cm, 1.6cm, 1fr), inset: 3.5pt,
      fill: (x, y) => if y == 0 { navy } else if calc.even(y) { zebra } else { white },
      table.header(..("Variable", "R class", "Statistical type").map(h => text(fill: white, weight: "bold", h))),
      ..rows.slice(0, half).flatten()),
    table(columns: (2.0cm, 1.6cm, 1fr), inset: 3.5pt,
      fill: (x, y) => if y == 0 { navy } else if calc.even(y) { zebra } else { white },
      table.header(..("Variable", "R class", "Statistical type").map(h => text(fill: white, weight: "bold", h))),
      ..rows.slice(half).flatten()),
  )
]

In total there are #val("number_numerical") numerical variables, #val("number_ordinal") ordinal integer-coded variables, and #val("number_categorical") categorical (nominal or binary) variables. The full `summary(students)` output (minimum, quartiles, median, mean and maximum of each numeric column) is in `outputs/analysis_results.txt`; the summaries of the variables we analyse are presented in Chapter 4.

== Missing values
```r
total_missing <- sum(is.na(students))
missing_per_column <- colSums(is.na(students))
rows_with_missing <- sum(!complete.cases(students))
```
`is.na()` marks each missing cell as `TRUE`; `sum()` counts them; `colSums()` counts them per column; and `complete.cases()` identifies rows with no missing values. Result: *#val("total_missing") missing values* in total, in every column, and #val("rows_with_missing") incomplete rows. Therefore *no missing-value treatment was required*. The script still contains an `if` statement that would remove incomplete rows if any existed, so the code would also work on other data. We did not invent missing values just to demonstrate cleaning.

== Duplicated records
`duplicated(students)` returns `TRUE` for any row that is an exact copy of an earlier row. It found *#val("number_of_duplicates") duplicated rows*, so nothing was removed. Note that, even if duplicates had been found, removing them would need care: this dataset has no student ID, so two identical rows could be two different students with the same answers.

== Data validation
We compared every analysed numerical variable with its documented range from the data dictionary.

#figure(kind: table, caption: [Validation of variable ranges against the data dictionary])[
  #csv-table("/outputs/tables/validation_table.csv",
    header: ("Variable", "Allowed range", "Observed min", "Observed max", "Invalid values"))
]

All values are inside their allowed ranges, so no rows were removed. We noticed that *#val("zero_final_grades") students have a final grade (G3) of 0*. A grade of 0 is valid on the 0–20 scale, so these are real observations; the dataset does not explain why they occurred, so we kept them and discuss their effect where relevant. Unusual values were not deleted just because they are unusual.

== Converting data types
The 17 text columns were converted to *factors* with a `for` loop:
```r
for (column_name in categorical_columns) {
  students[[column_name]] <- factor(students[[column_name]])
}
```
A factor stores a categorical variable together with its fixed list of groups (*levels*). This tells R that, for example, `guardian` has exactly three groups (father, mother, other), so functions such as `table()`, `summary()` and `barplot()` treat it as categories rather than as free text. The numerical columns were kept numerical.

== Before-and-after cleaning summary

#figure(kind: table, caption: [Dataset dimensions before and after preprocessing])[
  #csv-table("/outputs/tables/cleaning_summary.csv", header: ("Item", "Value"), columns: (8cm, 2.5cm))
]

The cleaned dataset (#val("final_rows") rows × #val("final_columns") columns) was saved as `data/cleaned_students.csv`; the original file was not modified. `stopifnot()` checks in the script confirm that the cleaned data still meet every dataset requirement.

*Summary of cleaning techniques used:* missing-value detection (`is.na`, `colSums`, `complete.cases`); duplicate detection (`duplicated`); range validation against the data dictionary using logical conditions; type conversion of categorical variables to factors; and documentation of every decision.

// =====================================================================
// CHAPTER 4: DESCRIPTIVE STATISTICS
// =====================================================================
= Descriptive Statistics

== Summary table for G1, G2 and G3
All measures were calculated by our function `describe_variable()`, which uses `mean()`, `median()`, our own `find_mode()`, `min()`, `max()`, `var()`, `sd()`, `quantile()` and `IQR()`.

#figure(kind: table, caption: [Measures of central tendency and dispersion for the three grades])[
  #csv-table("/outputs/tables/descriptive_statistics.csv",
    header: ("Variable", "Mean", "Median", "Mode", "Mode freq.", "Min", "Max", "Range", "Variance", "SD", "Q1", "Q3", "IQR"),
    size: 8.2pt)
]

For reference, the same measures for the other two numerical variables are:

#figure(kind: table, caption: [Supporting summary for age and absences])[
  #csv-table("/outputs/tables/descriptive_age_absences.csv",
    header: ("Variable", "Mean", "Median", "Mode", "Mode freq.", "Min", "Max", "Range", "Variance", "SD", "Q1", "Q3", "IQR"),
    size: 8.2pt)
]

*Interpretation.* The average grade increases slightly from G1 (11.40) to G2 (11.57) to G3 (11.91), and the median moves from 11 to 12. All three grades have a minimum of 0 and a maximum of 19, so the range is 19 for each. The middle 50% of students scored between 10 and 13 in G1 and G2, and between 10 and 14 in G3. G3 has the largest variance and standard deviation, partly because of the #val("zero_final_grades") zero grades. For G3 the mean is slightly *below* the median, which is a sign of a small left (negative) skew caused by these low values.

== Explanation of each measure (with G3 as the worked example)

#concept(
  [Mean (arithmetic average)],
  [The "balance point" of the data: add all values and divide by how many there are.],
  [It summarises the typical grade in one number and is the parameter we estimate in Part 2.],
  [$ overline(x) = (sum_(i=1)^n x_i) / n $],
  [$x_i$ = the grade of student $i$; $n$ = number of students; $sum$ = "add them all up".],
  [```r
mean_value <- mean(x)                     # built-in
manual_mean <- sum_of_grades / n_students # manual check
```],
  [$overline(x) = #val("g3_sum") / #val("g3_n") = #val("g3_mean")$.],
  [On average, a student's final grade is about 11.9 out of 20 — above the midpoint of the scale. The mean is sensitive to extreme values such as the zero grades.],
)

#concept(
  [Median],
  [The middle value after sorting the data from smallest to largest.],
  [It describes the typical value without being pulled by extreme values.],
  [For odd $n$: median = value at position $(n+1)/2$ of the sorted data.],
  [$n$ = number of observations.],
  [```r
median_value <- median(x)
```],
  [Position $= (#val("g3_n") + 1) / 2 = #val("g3_median_position")$; the 325th sorted G3 value is *#val("g3_median")*.],
  [Half of the students scored 12 or less and half scored 12 or more. Because the median (12) is slightly larger than the mean (11.906), the low grades pull the mean down a little.],
)

#concept(
  [Mode],
  [The value that occurs most often.],
  [It shows the single most common grade.],
  [Mode = value with the largest frequency in `table(x)`.],
  [Frequency = number of times a value appears.],
  [```r
find_mode <- function(x) {
  frequency_table <- table(x)
  highest_frequency <- max(frequency_table)
  mode_values <- names(frequency_table)[frequency_table == highest_frequency]
  return(paste(mode_values, collapse = ", "))   # (simplified)
}
```],
  [The mode of G3 is *#val("g3_mode")* (104 students).],
  [The most common final grade is 11. *Important:* R's built-in `mode()` does not compute the statistical mode — it returns the storage type of an object (e.g. "numeric"). So we wrote our own function. It returns all tied values (e.g. "10, 11") and returns "No mode" when every value occurs equally often; we tested both cases in the script.],
)

#concept(
  [Range],
  [The distance between the largest and the smallest value.],
  [It is the simplest measure of spread.],
  [$ "Range" = x_max - x_min $],
  [$x_max$ = largest value; $x_min$ = smallest value.],
  [```r
range_value <- max(x) - min(x)   # range(x) only returns c(min, max)
```],
  [$19 - 0 = 19$.],
  [Final grades cover almost the whole 0–20 scale. The range depends only on two values, so a single extreme student can change it.],
)

#concept(
  [Variance and standard deviation],
  [Variance is the average squared distance from the mean (dividing by $n-1$ for a sample). The standard deviation is its square root, so it is in the same units as the data (grade points).],
  [They measure how spread out the grades are around the mean; the standard deviation is also needed for the standard error in Part 2.],
  [$ s^2 = (sum_(i=1)^n (x_i - overline(x))^2) / (n - 1) quad quad s = sqrt(s^2) $],
  [$s^2$ = sample variance; $s$ = sample standard deviation; $x_i - overline(x)$ = deviation of student $i$ from the mean; $n - 1$ = degrees of freedom.],
  [```r
variance_value <- var(x)   # divides by n - 1
sd_value <- sd(x)          # square root of var(x)
```],
  [Sum of squared deviations $= #val("g3_ss")$, so $s^2 = #val("g3_ss") / 648 = #val("g3_variance")$ and $s = sqrt(#val("g3_variance")) = #val("g3_sd")$.],
  [A typical final grade is about 3.2 points away from the mean. R's `var()` and `sd()` use the *sample* formula (divide by $n - 1$), which is the standard convention.],
)

#concept(
  [Quartiles (Q1, Q3) and interquartile range (IQR)],
  [Q1 is the value below which 25% of the data lie; Q3 is the value below which 75% lie. The IQR is the width of the middle 50%.],
  [They describe the spread of the central half of the data and are not affected by extreme values; the box in a box plot is drawn from Q1 to Q3.],
  [R's default (type 7) position of the $p$-th quantile: $h = (n - 1) p + 1$; $"IQR" = Q_3 - Q_1$.],
  [$p$ = 0.25 for Q1 and 0.75 for Q3; $h$ = position in the sorted data.],
  [```r
q1_value <- quantile(x, 0.25)
q3_value <- quantile(x, 0.75)
iqr_value <- IQR(x)
```],
  [Q1 position $= 648 times 0.25 + 1 = #val("g3_q1_position")$ → Q1 = #val("g3_q1"); Q3 position $= 648 times 0.75 + 1 = #val("g3_q3_position")$ → Q3 = #val("g3_q3"); IQR $= 14 - 10 = 4$.],
  [The middle half of the students have final grades between 10 and 14. The script checks that IQR = Q3 − Q1 for every grade.],
)

== Frequency distribution of guardian

#concept(
  [Frequency, relative frequency and percentage frequency],
  [How many students fall in each guardian group (frequency), what fraction of all students that is (relative frequency), and the same fraction expressed out of 100 (percentage).],
  [To describe a categorical variable, which has no mean or standard deviation.],
  [$ f_r = f / n quad quad "Percentage" = f_r times 100 $],
  [$f$ = frequency of a category; $n$ = total number of students; $f_r$ = relative frequency.],
  [```r
guardian_frequency <- table(students$guardian)
guardian_relative <- guardian_frequency / sum(guardian_frequency)
guardian_percentage <- guardian_relative * 100
```],
  [For "mother": $f_r = 455 / 649 = 0.7011$, i.e. 70.11%.],
  [See Table 9 and the interpretation below.],
)

#figure(kind: table, caption: [Frequency distribution of the student's guardian])[
  #csv-table("/outputs/tables/guardian_frequency_table.csv",
    header: ("Category", "Frequency", "Relative frequency", "Percentage frequency (%)"),
    columns: (3cm, 2.6cm, 3.4cm, 4.2cm))
]

The frequencies add up to #val("final_rows") (the number of cleaned observations), the relative frequencies add up to 1 and the percentages add up to 100% (all three checked with `stopifnot()`). The *most frequent category is "#val("most_frequent_guardian")"* with #val("most_frequent_count") students (#val("most_frequent_percent")%). About seven in ten students have their mother as guardian, about one in four their father, and only about one in sixteen someone else. This is a description of the sample only; it does not explain *why* guardianship is distributed this way, and it does not imply any effect on grades.

#grid(columns: (1.15fr, 1fr), column-gutter: 10pt,
  [#figure(image("/outputs/figures/fig_guardian_bar_chart.png", width: 100%),
    caption: [Bar chart of students by guardian]) <fig-bar>],
  [#figure(image("/outputs/figures/fig_guardian_pie_chart.png", width: 100%),
    caption: [Pie chart of students by guardian]) <fig-pie>],
)

*Bar chart (@fig-bar):* the x-axis shows the three guardian groups and the y-axis the number of students; the height of each bar equals its frequency (written on top). *Pie chart (@fig-pie):* each slice's angle is proportional to the group's share of all students, and the labels show the percentages. Both charts make it clear that "mother" dominates. The bar chart is better for comparing exact counts; the pie chart is better for seeing each group's share of the whole.

== Histograms

#figure(image("/outputs/figures/fig_hist_G3.png", width: 66%),
  caption: [Histogram of final grades (G3); each bar is one whole grade]) <fig-hist-g3>

*Final grades (@fig-hist-g3).* The x-axis is the final grade (0–20) and the y-axis the number of students with that grade. We used breaks at −0.5, 0.5, 1.5, …, 20.5 so that each bar represents exactly one grade value. Most students scored between 8 and 17, with the tallest bars at 10–11. The main body of the distribution is roughly bell-shaped, but there is a separate cluster of #val("zero_final_grades") students at grade 0, far from the rest. This long left tail is why the mean (dashed red line, 11.91) lies slightly to the left of the median (solid navy line, 12): the distribution is slightly *left-skewed*.

#figure(image("/outputs/figures/fig_hist_absences.png", width: 66%),
  caption: [Histogram of school absences (bins of width 2)]) <fig-hist-abs>

*Absences (@fig-hist-abs).* The x-axis is the number of absences, grouped in bins of 2 (the first bar covers 0–2 absences), and the y-axis is the number of students. Most students have very few absences: #val("absences_zero") students have none at all, and the median is only #val("absences_median"). A small number of students have many absences (up to #val("absences_max")), creating a long tail to the right — the distribution is strongly *right-skewed*. As a result, the mean (#val("absences_mean")) is larger than the median (#val("absences_median")); for skewed data like this, the median is the better "typical" value.

== Box plots

#figure(
  grid(columns: (1fr, 1fr, 1fr), column-gutter: 8pt,
    image("/outputs/figures/fig_box_G1.png", width: 100%),
    image("/outputs/figures/fig_box_G2.png", width: 100%),
    image("/outputs/figures/fig_box_G3.png", width: 100%),
  ),
  caption: [Individual box plots of G1, G2 and G3 (0–20 scale)]) <fig-box-ind>

#figure(image("/outputs/figures/fig_box_grades_combined.png", width: 62%),
  caption: [Side-by-side comparison of G1, G2 and G3 on the same scale]) <fig-box-all>

*How to read a box plot.* The y-axis is the grade. The box runs from Q1 to Q3 (the middle 50% of students), the thick line inside is the median, and the whiskers extend to the most extreme values within 1.5 × IQR of the box. Points beyond the whiskers are drawn as circles and called *outliers*.

#figure(kind: table, caption: [Box plot fences (1.5 × IQR rule) and number of outliers])[
  #csv-table("/outputs/tables/boxplot_outliers.csv",
    header: ("Variable", "Lower fence (Q1 − 1.5·IQR)", "Upper fence (Q3 + 1.5·IQR)", "Outliers"),
    columns: (2.5cm, 4.6cm, 4.6cm, 2.2cm))
]

*Interpretation.* The three boxes are similar: G1 and G2 both run from 10 to 13 and G3 from 10 to 14, with the G3 median one point higher (12). The boxes are fairly symmetric, but all three plots show low outliers near 0 (for G3 these are the #val("zero_final_grades") zero grades plus one grade of 1), while G1 and G2 also have a few high outliers. These outliers are *not automatically errors*: every one of them is inside the valid 0–20 range. They are unusually low or high results of real students, so they were kept.

// =====================================================================
// CHAPTER 5: LARGE SAMPLE
// =====================================================================
= Large Sample Inferential Statistics (n = 100)

== Population, parameter and sampling method
*Population (sampling frame):* the #val("population_size") students in the cleaned dataset. *Parameter of interest:* $mu$, the mean final grade (G3) of this population. In reality we would not know $mu$ and would estimate it from a sample; here, because we hold the whole dataset, we can also check our intervals against the true value $mu = #val("population_mean_g3")$ at the end.

```r
set.seed(42)
large_sample_rows <- sample(1:population_size, size = 100, replace = FALSE)
large_sample <- students[large_sample_rows, ]
```
`set.seed(42)` fixes R's random number generator, so anyone running the script gets exactly the same 100 students. `replace = FALSE` means *sampling without replacement*: once a student is selected, they cannot be selected again, so the sample has 100 different students. The selected row numbers are saved in `outputs/tables/large_sample_rows.csv`.

== Sample statistics

#figure(kind: table, caption: [Statistics of the large sample (G3)])[
  #simple-table(columns: (6.5cm, 3.2cm), header: ("Statistic", "Value"),
    [Population size $N$], val("population_size"),
    [Sample size $n$], val("large_n"),
    [Sample mean $overline(x)$], val("large_mean"),
    [Sample variance $s^2$], val("large_variance"),
    [Sample standard deviation $s$], val("large_sd"),
    [Standard error $s / sqrt(n)$], val("large_se"),
    [Sampling fraction $n / N$], val("large_fraction"),
    [Correction factor $sqrt(1 - n/N)$], val("large_fpc"),
    [Standard error with FPC], val("large_se_fpc"),
  )
]

#concept(
  [Standard error (SE) of the mean],
  [The typical amount by which a sample mean differs from the population mean, if we repeated the sampling many times.],
  [It measures the precision of $overline(x)$ and is the building block of every confidence interval and test statistic.],
  [$ "SE" = s / sqrt(n) $],
  [$s$ = sample standard deviation; $n$ = sample size.],
  [```r
large_se <- large_sd / sqrt(large_n)
```],
  [$"SE" = #val("large_sd") / sqrt(100) = #val("large_sd") / 10 = #val("large_se")$.],
  [Sample means of 100 students typically differ from the true mean by about 0.31 grade points. Because of the $sqrt(n)$, a sample four times larger would halve the SE.],
)

== Finite population correction (FPC)
The usual formula $s / sqrt(n)$ assumes the population is infinitely large (or that we sample with replacement). Here we sample *without replacement* from a finite population of $N = #val("population_size")$ students, and the sample is #val("large_fraction") (about 15%) of that population. When a large share of the population is in the sample, the sample mean is more precise than the usual formula says, and the corrected standard error is

$ "SE"_"FPC" = s / sqrt(n) dot sqrt(1 - n / N) = #val("large_se") times #val("large_fpc") = #val("large_se_fpc"). $

As a rule of thumb, the correction matters when $n/N$ is larger than about 5%. It matters for the large sample (15.4%) but hardly for the small sample (#val("small_fraction"), about 3%). *Which result to use depends on the question:* if the target is the mean of these #val("population_size") students, the FPC version is correct; if the 649 students are viewed as representing a larger population of similar students, the conventional version is used. Below we report the conventional (course-style) results first and the FPC results alongside.

== A. Confidence intervals for the mean (95% and 99%)

#concept(
  [Confidence interval using the normal (z) distribution],
  [A range of plausible values for the population mean $mu$, built around the sample mean.],
  [A single sample mean is almost never exactly equal to $mu$; an interval shows how uncertain the estimate is.],
  [$ overline(x) plus.minus z_(alpha/2) dot "SE" $],
  [$overline(x)$ = sample mean; $z_(alpha/2)$ = critical value from the standard normal distribution (`qnorm`); SE = standard error; $z_(alpha/2) dot "SE"$ = margin of error.],
  [```r
z_95 <- qnorm(0.975)                 # 1.96
margin_95 <- z_95 * large_se
lower_95 <- large_mean - margin_95
upper_95 <- large_mean + margin_95
```],
  [See the step-by-step substitution and Table 13 below.],
  [See the interpretation below.],
)

*Why the normal distribution?* The population standard deviation $sigma$ is unknown, so we replace it with the sample standard deviation $s$. With $n = 100$, the Central Limit Theorem says the sample mean is approximately normally distributed even if the grades themselves are not perfectly normal (and the G3 grades are slightly skewed), and $s$ is a reliable estimate of $sigma$. This is the *large-sample normal approximation*. (The exact t-based interval from `t.test()`, [11.0300, 12.2700], is almost identical.)

*Step by step (95%):* $z_(0.025) = "qnorm"(0.975) = #val("z_95")$; margin of error $= #val("z_95") times #val("large_se") = #val("margin_95")$;
$ "95% CI" = #val("large_mean") plus.minus #val("margin_95") = [#val("lower_95"), #val("upper_95")], quad "width" = #val("width_95"). $

*Step by step (99%):* $z_(0.005) = "qnorm"(0.995) = #val("z_99")$; margin of error $= #val("z_99") times #val("large_se") = #val("margin_99")$;
$ "99% CI" = #val("large_mean") plus.minus #val("margin_99") = [#val("lower_99"), #val("upper_99")], quad "width" = #val("width_99"). $

#figure(kind: table, caption: [Large-sample confidence intervals (conventional standard error)])[
  #csv-table("/outputs/tables/large_ci.csv",
    header: ("Confidence level", "Critical value", "Standard error", "Margin of error", "Lower limit", "Upper limit", "Width"))
]
#figure(kind: table, caption: [Large-sample confidence intervals with the finite population correction])[
  #csv-table("/outputs/tables/large_ci_fpc.csv",
    header: ("Confidence level", "Critical value", "Standard error", "Margin of error", "Lower limit", "Upper limit", "Width"))
]

*Why is the 99% interval wider?* To be more confident that the method captures $mu$, we must use a larger critical value (2.576 instead of 1.960), which makes the margin of error larger. The 99% interval is $2.5758 / 1.9600 = #val("width_ratio")$ times as wide as the 95% interval (#val("width_99") versus #val("width_95")). This is the trade-off between *confidence* and *precision*: more confidence costs a wider, less precise interval.

*Correct interpretation.* We are 95% confident that the mean final grade of the population lies between #val("lower_95") and #val("upper_95"). "95% confident" describes the *method*: if we drew many random samples of 100 students and built an interval from each one in the same way, about 95% of those intervals would contain the true mean. It does *not* mean that there is a 95% probability that $mu$ is inside this particular interval — $mu$ is a fixed number, and this interval either contains it or does not. Here we can check: the true dataset mean #val("population_mean_g3") is inside both the 95% interval (#val("captured_95")) and the 99% interval (#val("captured_99")).

== B. Hypothesis test for one population mean (z-test)

#concept(
  [Large-sample z-test for the mean],
  [A test of whether the sample gives strong evidence that the population mean differs from a stated value.],
  [10 is the midpoint of the 0–20 grading scale, so the test asks: "Is the average final grade really different from the middle of the scale?"],
  [$ z = (overline(x) - mu_0) / "SE", quad "p-value" = 2 dot P(Z >= |z|) $],
  [$mu_0 = 10$ = hypothesized mean; $overline(x)$ = sample mean; SE = standard error; $Z$ = a standard normal variable.],
  [```r
z_statistic <- (large_mean - hypothesized_mean) / large_se
z_p_value <- 2 * pnorm(-abs(z_statistic))
```],
  [$z = #val("z_statistic")$, p-value $= #val("z_p_value")$.],
  [See the full procedure below.],
)

#block(fill: zebra, inset: 10pt, radius: 3pt, width: 100%)[
  *Step 1 — Hypotheses:* $H_0: mu = 10$ (the mean final grade equals 10) versus $H_1: mu != 10$ (it is different from 10). Two-tailed. \
  *Step 2 — Significance level:* $alpha = 0.05$. \
  *Step 3 — Sample statistics:* $n = 100$, $overline(x) = #val("large_mean")$, $s = #val("large_sd")$, $"SE" = #val("large_se")$. \
  *Step 4 — Test statistic:* $ z = (#val("large_mean") - 10) / #val("large_se") = #val("z_statistic") $
  *Step 5 — Critical values:* $plus.minus z_(0.025) = plus.minus #val("z_critical")$. Since $|z| = #val("z_statistic") > 1.96$, $z$ falls in the rejection region. \
  *Step 6 — p-value:* $2 times "pnorm"(-#val("z_statistic")) = #val("z_p_value")$ (about 0.00000013). \
  *Step 7 — Decision:* p-value $< 0.05$ → *#val("z_decision")*. \
  *Step 8 — Conclusion:* At the 5% significance level, there is strong evidence that the mean final grade of the population is different from 10; because $overline(x) > 10$, the evidence shows that it is *above* the scale midpoint.
]

The sample standard deviation was used in place of the unknown $sigma$, so this z-test is a large-sample approximation. Two cross-checks lead to the same decision: with the finite population correction, $z = #val("z_statistic_fpc")$ and p-value $= #val("z_p_value_fpc")$; and the one-sample t-test (`t.test()`, df = 99) gives $t = #val("large_t_statistic")$ and p-value $= #val("large_t_p_value")$ (slightly larger, because the t distribution has heavier tails). Note also that 10 is outside both confidence intervals, which agrees with rejecting $H_0$.

#figure(image("/outputs/figures/fig_z_test.png", width: 68%),
  caption: [Standard normal distribution with the two rejection regions (red) and the observed z statistic (teal)]) <fig-z>

@fig-z shows the decision graphically: the red areas (each 2.5%) are the rejection regions beyond ±1.96, and the observed $z = 5.28$ lies far inside the right rejection region.

// =====================================================================
// CHAPTER 6: SMALL SAMPLE
// =====================================================================
= Small Sample Inferential Statistics (n = 20)

== Sampling and sample statistics
```r
set.seed(123)
small_sample_rows <- sample(1:population_size, size = 20, replace = FALSE)
small_sample <- students[small_sample_rows, ]
```
A separate seed (123) gives an independent sample of 20 different students. Because the two samples were drawn independently, some students may appear in both, which is acceptable. The 20 sampled final grades, sorted, are: #val("small_values").

#figure(kind: table, caption: [Statistics of the small sample (G3)])[
  #simple-table(columns: (6.5cm, 3.2cm), header: ("Statistic", "Value"),
    [Sample size $n$], val("small_n"),
    [Sample mean $overline(x)$], val("small_mean"),
    [Sample variance $s^2$], val("small_variance"),
    [Sample standard deviation $s$], val("small_sd"),
    [Standard error $s / sqrt(n)$], val("small_se"),
    [Degrees of freedom $n - 1$], val("small_df"),
    [Sampling fraction $n / N$], val("small_fraction"),
  )
]

== Checking the assumptions of the one-sample t-test
The t-test and t-interval are valid when: (1) the sample is random; (2) the observations are independent; and (3) the population is approximately normal — this matters most for small samples, where the Central Limit Theorem cannot be relied on, and extreme outliers are especially harmful.

#figure(image("/outputs/figures/fig_small_diagnostics.png", width: 100%),
  caption: [Diagnostic plots for the small sample: histogram, normal Q-Q plot and box plot]) <fig-diag>

- *Random sampling:* satisfied — the students were selected by `sample()` with a fixed seed.
- *Independence:* sampling without replacement creates a tiny dependence, but the sampling fraction is only #val("small_fraction") (about 3%, well below 5%), so the observations are approximately independent and the finite population correction is negligible ($"SE"_"FPC" = #val("small_se_fpc")$ versus #val("small_se")).
- *Shape and outliers:* the histogram has no strong skew, the box plot shows *#val("small_outliers")* outliers, and the points of the Q-Q plot lie close to the straight reference line (small steps appear because grades are whole numbers). None of the zero grades were selected in this sample.
- *Shapiro–Wilk test* (`shapiro.test()`; $H_0$: the data come from a normal distribution): $W = #val("shapiro_w")$, p-value $= #val("shapiro_p")$. Because p > 0.05, *no significant departure from normality was detected*. This does *not* prove that the data are normal — with only 20 values the test has little power — but together with the plots it supports approximate normality.

*Conclusion:* the assumptions are reasonably satisfied, so the one-sample t-test is appropriate and no alternative test is needed (the script would automatically run a Wilcoxon signed-rank test — which tests the median, not the mean — only if the Shapiro–Wilk p-value were below 0.05; here it reports "#val("wilcox_p")").

== 95% confidence interval using Student's t distribution

#concept(
  [Confidence interval using Student's t distribution],
  [A range of plausible values for $mu$, built with the t distribution instead of the normal distribution.],
  [With only 20 observations, the sample standard deviation $s$ is an uncertain estimate of the unknown population standard deviation $sigma$. The t distribution has heavier tails than the normal distribution, which widens the interval to account for this extra uncertainty.],
  [$ overline(x) plus.minus t_(alpha/2, n-1) dot s / sqrt(n) $],
  [$t_(alpha/2, n-1)$ = critical value of the t distribution with $n - 1$ degrees of freedom (`qt`); the other symbols are as before.],
  [```r
small_df <- small_n - 1                 # 19
t_critical <- qt(0.975, df = small_df)  # 2.093
margin_t <- t_critical * small_se
lower_t <- small_mean - margin_t
upper_t <- small_mean + margin_t
```],
  [$"SE" = #val("small_sd") / sqrt(20) = #val("small_se")$; $t_(0.025, 19) = #val("t_critical")$; margin $= #val("t_critical") times #val("small_se") = #val("margin_t")$; CI $= #val("small_mean") plus.minus #val("margin_t") = [#val("lower_t"), #val("upper_t")]$.],
  [We are 95% confident that the population mean final grade lies between #val("lower_t") and #val("upper_t"). In repeated sampling, 95% of intervals built this way would contain $mu$. The true dataset mean (#val("population_mean_g3")) is inside this interval (#val("captured_t")).],
)

*Degrees of freedom* are the number of values that are free to vary once the sample mean is known. After computing $overline(x)$ from 20 values, only 19 of them can be chosen freely (the last one is forced by the mean), so df = $n - 1 = 19$. The fewer degrees of freedom, the heavier the tails of the t distribution and the larger the critical value: here 2.093, compared with 1.960 for the normal distribution. The *margin of error* (#val("margin_t")) is the maximum likely distance between our sample mean and the population mean, at 95% confidence.

#figure(kind: table, caption: [Manual calculation compared with the built-in `t.test()` result])[
  #csv-table("/outputs/tables/small_ci.csv", header: ("Item", "Manual calculation", "t.test() output"), columns: (5.5cm, 3.5cm, 3.5cm))
]

The manual interval and the `t.test()` interval agree exactly (checked in the script to within $10^(-8)$).

== One-sample t-test

#concept(
  [One-sample t-test],
  [A test of whether the population mean differs from a stated value, when $sigma$ is unknown and the sample is small.],
  [To test the same question as in Chapter 5 — is the mean final grade different from 10? — with a small sample.],
  [$ t = (overline(x) - mu_0) / (s / sqrt(n)), quad "p-value" = 2 dot P(T_(n-1) >= |t|) $],
  [$T_(n-1)$ = a variable following the t distribution with $n - 1$ degrees of freedom.],
  [```r
t_statistic <- (small_mean - hypothesized_mean) / small_se
t_p_value <- 2 * pt(-abs(t_statistic), df = small_df)
test_result <- t.test(small_sample$G3, mu = 10, conf.level = 0.95)
```],
  [$t = #val("t_statistic")$, df = 19, p-value $= #val("t_p_value")$.],
  [See the full procedure below.],
)

#block(fill: zebra, inset: 10pt, radius: 3pt, width: 100%)[
  *Step 1 — Hypotheses:* $H_0: mu = 10$ versus $H_1: mu != 10$ (two-tailed). \
  *Step 2 — Significance level:* $alpha = 0.05$. \
  *Step 3 — Sample statistics:* $n = 20$, $overline(x) = #val("small_mean")$, $s = #val("small_sd")$, $"SE" = #val("small_se")$, df = 19. \
  *Step 4 — Test statistic:* $ t = (#val("small_mean") - 10) / #val("small_se") = #val("t_statistic") $
  *Step 5 — Critical values:* $plus.minus t_(0.025, 19) = plus.minus #val("t_critical")$; since $|t| = #val("t_statistic") > 2.093$, $t$ is in the rejection region. \
  *Step 6 — p-value:* $2 times "pt"(-#val("t_statistic"), 19) = #val("t_p_value")$. \
  *Step 7 — Decision:* p-value $< 0.05$ → *#val("t_decision")*. \
  *Step 8 — Conclusion:* At the 5% level, the small sample also gives significant evidence that the mean final grade differs from 10 — and, since $overline(x) = 12.1$, that it is above 10. If $H_0$ were true, a result this far from 10 would happen only about 2 times in 1,000.
]

#figure(kind: table, caption: [Manual t-test compared with the built-in `t.test()`])[
  #csv-table("/outputs/tables/small_sample_t_test.csv", header: ("Method", "t statistic", "df", "p-value", "Decision"))
]

#figure(image("/outputs/figures/fig_t_test.png", width: 68%),
  caption: [Student's t distribution (df = 19) with rejection regions, the observed t statistic, and the normal curve for comparison]) <fig-t>

In @fig-t the dotted grey curve is the standard normal distribution: the t curve is slightly lower in the centre and higher in the tails (heavier tails), which is why its critical values (±2.093) are further out than ±1.96. The observed $t = 3.57$ lies in the right rejection region.

// =====================================================================
// CHAPTER 7: COMPARISON AND DISCUSSION
// =====================================================================
= Comparison and Discussion

== Large sample versus small sample

#figure(kind: table, caption: [Comparison of the large-sample and small-sample analyses of G3])[
  #csv-table("/outputs/tables/comparison.csv", header: ("Measure", "Large sample (n = 100)", "Small sample (n = 20)"), columns: (5.5cm, 4.5cm, 4.5cm))
]

#figure(image("/outputs/figures/fig_ci_comparison.png", width: 80%),
  caption: [Confidence intervals from both samples, with the true dataset mean and the hypothesized value of 10]) <fig-ci>

== Explanation of the differences
- *Standard error and sample size.* $"SE" = s/sqrt(n)$, so the SE shrinks as $n$ grows. The large sample's SE (#val("large_se")) is about half the small sample's (#val("small_se")), even though the small sample happened to have a *smaller* standard deviation (#val("small_sd") vs #val("large_sd")). The effect of $sqrt(100) = 10$ versus $sqrt(20) approx 4.47$ outweighs this.
- *Precision.* The 95% interval from the small sample is #val("width_t") points wide — about #val("width_ratio_small_large") times the width of the large-sample interval (#val("width_95")). Two things widen it: the larger SE and the larger critical value (2.093 from the t distribution vs 1.960). Larger samples therefore give more precise estimates — *usually*. A large sample with a much larger standard deviation could still produce a wide interval, so this is a tendency, not a guarantee.
- *Heavier tails of the t distribution.* With a small sample, $s$ itself varies a lot from sample to sample. The t distribution accounts for this extra uncertainty with heavier tails; as $n$ grows, the t distribution approaches the normal distribution.
- *95% vs 99%.* Within the same sample, a higher confidence level requires a larger critical value, so the 99% interval is always wider (here #val("width_ratio") times).
- *Different sample means.* The two samples contain different students, so their means differ (#val("large_mean") vs #val("small_mean")). This is normal *sampling variability*: every random sample gives a slightly different estimate. Both intervals contain the true dataset mean of #val("population_mean_g3") (@fig-ci).
- *Test statistics, p-values and power.* Both tests reject $H_0$, but the large sample gives much stronger evidence ($z = #val("z_statistic")$, p = #val("z_p_value")) than the small sample ($t = #val("t_statistic")$, p = #val("t_p_value")). For the same true difference, a larger sample has a smaller SE and so a larger test statistic: larger samples have more *statistical power* — a higher chance of detecting a real difference.
- *Statistical vs practical significance.* "Statistically significant" only means the difference from 10 is unlikely to be due to chance. Whether the difference is *important* is a separate question. Here the mean is about 1.7–2.1 points above 10 on a 20-point scale, which is a meaningful but moderate difference. With very large samples, even tiny, unimportant differences can become statistically significant.

== Practical implications
On average, students in this dataset perform above the midpoint of the grading scale in Portuguese, and both small and large random samples were enough to show this. The small number of students with a final grade of 0 deserves attention because they strongly affect the left tail of the distribution, though the dataset does not tell us their circumstances.

== Limitations
- *Scope of the population.* The data come from two schools in Portugal in one school year (2005–2006). Our conclusions apply to these #val("population_size") students or to similar students; they should not be generalised to all students in Portugal or worldwide.
- *Finite population.* We sampled from a known, finite dataset. For the large sample (15% of the population), the finite population correction narrows the intervals slightly; both versions are reported.
- *Zero grades and skewness.* The #val("zero_final_grades") zero grades make the distribution of G3 slightly left-skewed. The large-sample method is robust to this (Central Limit Theorem); the small sample happened to contain no zeros, so a different small sample containing zeros might not satisfy the normality assumption as well.
- *Discrete data.* Grades are whole numbers, so they can only approximately follow a normal distribution.
- *One sample each.* Each analysis is based on one random sample; another seed would give slightly different numbers (this is expected and is what the confidence level describes).
- *Descriptive, not causal.* The frequency analysis describes guardianship; it does not explain grades or imply cause and effect.

// =====================================================================
// CHAPTER 8: CONCLUSION
// =====================================================================
= Conclusion

This project applied the full workflow of a basic statistical analysis in R to a real dataset of #val("final_rows") Portuguese secondary-school students. The data required no removal of rows: there were no missing values, no duplicates and no impossible values, and the unusual zero grades were kept as valid observations.

*Answers to the research questions:*
+ *Typical value and spread of grades:* the mean grades were 11.40 (G1), 11.57 (G2) and 11.91 (G3), with standard deviations of about 2.7–3.2 points; the middle 50% of final grades lies between 10 and 14.
+ *Guardians:* "#val("most_frequent_guardian")" is by far the most common guardian (#val("most_frequent_percent")%), followed by father (23.57%) and other (6.32%).
+ *Distribution shapes:* final grades are roughly bell-shaped with a small cluster at 0 (slight left skew); absences are strongly right-skewed, with most students having very few absences.
+ *Plausible range for the mean final grade:* the large sample gives a 95% CI of [#val("lower_95"), #val("upper_95")] and a 99% CI of [#val("lower_99"), #val("upper_99")]; the small sample gives a 95% t-interval of [#val("lower_t"), #val("upper_t")]. All three contain the true dataset mean of #val("population_mean_g3").
+ *Is the mean different from 10?* Yes. Both the z-test (p = #val("z_p_value")) and the t-test (p = #val("t_p_value")) reject $H_0: mu = 10$ at the 5% level; the mean final grade is above the scale midpoint.
+ *Large vs small sample:* both samples reach the same conclusion, but the larger sample gives a standard error about half as large, a confidence interval about half as wide, and much stronger evidence — illustrating why sample size matters.

Overall, the project shows how descriptive statistics summarise what the data look like, and how inferential statistics allow us to make careful, quantified statements about a population from a random sample.

// =====================================================================
// REFERENCES
// =====================================================================
#heading(numbering: none)[References]
#set par(hanging-indent: 1.2em, justify: false)

Cortez, P. (2008). _Student Performance_ [Dataset]. UCI Machine Learning Repository. https://doi.org/10.24432/C5TG7T

Cortez, P., & Silva, A. (2008). Using data mining to predict secondary school student performance. In A. Brito & J. Teixeira (Eds.), _Proceedings of 5th FUture BUsiness TEChnology Conference (FUBUTEC 2008)_ (pp. 5–12). Porto, Portugal: EUROSIS.

R Core Team (2026). _R: A Language and Environment for Statistical Computing_ (Version 4.6.2). R Foundation for Statistical Computing, Vienna, Austria. https://www.R-project.org/

Saad, M. _Lecture 05: Introduction to R_. Statistics for Data Science course slides, College of Artificial Intelligence, Arab Academy for Science, Technology and Maritime Transport.

Cochran, W. G. (1977). _Sampling Techniques_ (3rd ed.). New York: John Wiley & Sons. (Finite population correction.)

Shapiro, S. S., & Wilk, M. B. (1965). An analysis of variance test for normality (complete samples). _Biometrika_, 52(3–4), 591–611.

#set par(hanging-indent: 0em, justify: true)

// =====================================================================
// APPENDIX
// =====================================================================
#heading(numbering: none)[Appendix: Reproducing the Analysis]

#heading(level: 2, numbering: none)[A.1 Files]
#simple-table(columns: (6.2cm, 1fr), header: ("File", "Content"),
  [`statistics_project.R`], [Complete, fully commented R script (all calculations and figures).],
  [`data/student-por.csv`], [Original dataset, unchanged.],
  [`data/cleaned_students.csv`], [Cleaned dataset written by the script.],
  [`outputs/analysis_results.txt`], [Everything the script prints (console log).],
  [`outputs/tables/*.csv`], [All result tables used in this report.],
  [`outputs/figures/*.png`], [All figures (300 dpi).],
  [`outputs/report_values.csv`], [Key numbers read automatically by this report.],
  [`report/report_source/…typ`], [Source of this PDF report (Typst).],
)

#heading(level: 2, numbering: none)[A.2 Steps]
+ Open the project folder in RStudio (double-click `Student_Performance_Statistics_R.Rproj`), or set the working directory to the project folder.
+ Run `source("statistics_project.R")`. The script ends with "ALL VERIFICATION CHECKS PASSED".
+ Rebuild this PDF from the project folder with the Typst program that ships with RStudio's Quarto (exact command in `README.md`).

#heading(level: 2, numbering: none)[A.3 Key formulas]
#simple-table(columns: (5.2cm, 1fr), header: ("Quantity", "Formula"),
  [Sample mean], [$overline(x) = sum x_i \/ n$],
  [Sample variance / SD], [$s^2 = sum (x_i - overline(x))^2 \/ (n-1)$, #h(0.5em) $s = sqrt(s^2)$],
  [Relative / percentage frequency], [$f \/ n$, #h(0.5em) $(f \/ n) times 100$],
  [Standard error (with FPC)], [$s \/ sqrt(n)$ #h(0.5em) $( times sqrt(1 - n \/ N))$],
  [Large-sample CI], [$overline(x) plus.minus z_(alpha\/2) dot "SE"$],
  [Small-sample CI], [$overline(x) plus.minus t_(alpha\/2, n-1) dot "SE"$],
  [z statistic / p-value], [$z = (overline(x) - mu_0) \/ "SE"$, #h(0.5em) $p = 2 dot "pnorm"(-|z|)$],
  [t statistic / p-value], [$t = (overline(x) - mu_0) \/ "SE"$, #h(0.5em) $p = 2 dot "pt"(-|t|, n-1)$],
)

#heading(level: 2, numbering: none)[A.4 Key R code (excerpt; full code in `statistics_project.R`)]
```r
set.seed(123)
# Fixes the random number generator so the same small sample is drawn every time.
small_sample_rows <- sample(1:population_size, size = 20, replace = FALSE)
# Randomly picks 20 different row numbers without replacement.
small_g3 <- students[small_sample_rows, ]$G3
# Final grades of the 20 sampled students.
small_se <- sd(small_g3) / sqrt(length(small_g3))
# Standard error SE = s / sqrt(n).
t_critical <- qt(0.975, df = 19)
# Critical t value with 19 degrees of freedom.
test_result <- t.test(small_g3, mu = 10, conf.level = 0.95)
# Built-in two-tailed one-sample t-test against 10.
```
