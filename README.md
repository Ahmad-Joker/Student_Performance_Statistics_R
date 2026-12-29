# Statistical Analysis of Student Academic Performance Using R

Statistics for Data Science course project (AAST, College of Artificial Intelligence).
It applies descriptive and inferential statistics to a real dataset using **base R only**.

## Files to submit on Google Classroom

1. `report/Statistics_Project_Report.pdf` (the report)
2. `statistics_project.R` (the R code)

Before you submit, put your name, ID and submission date into the report (see "Regenerate the report" below).

## Dataset

- **UCI Student Performance**, Portuguese language course file `student-por.csv`
- Source: https://archive.ics.uci.edu/dataset/320/student+performance
- DOI: https://doi.org/10.24432/C5TG7T
- 649 students × 33 variables. Values are separated by semicolons.
- The original file is in `data/student-por.csv` and is never modified. The official variable descriptions are in `data/student_data_dictionary.txt`.

## Software

- **R** (tested with R 4.6.2). No extra packages are needed.
- **RStudio** (recommended).
- To rebuild the PDF: the **Quarto** that ships with RStudio. It includes the Typst typesetter, so you do **not** need LaTeX.

## Folder structure

```text
Student_Performance_Statistics_R/
├── Project_Requirements.txt            assignment text
├── Lec. 05 Introduction to R(2).pdf    lecture (a copy)
├── Student_Performance_Statistics_R.Rproj
├── statistics_project.R                THE R SCRIPT (all analysis)
├── data/
│   ├── student-por.csv                 original dataset
│   ├── student_data_dictionary.txt     official variable descriptions
│   └── cleaned_students.csv            written by the script
├── outputs/
│   ├── analysis_results.txt            everything the script prints
│   ├── report_values.csv               key numbers read by the report
│   ├── tables/                         all result tables (CSV)
│   └── figures/                        all graphs (PNG, 300 dpi)
├── report/
│   ├── Statistics_Project_Report.pdf   THE REPORT
│   └── report_source/Statistics_Project_Report.typ   report source
├── STUDY_GUIDE.md                      revision notes and discussion questions
├── REQUIREMENTS_CHECKLIST.md           every requirement → where it is done
└── README.md
```

## Run the analysis in RStudio

1. Double-click `Student_Performance_Statistics_R.Rproj`. RStudio opens with the project folder as the working directory.
   (Or open `statistics_project.R` and choose **Session > Set Working Directory > To Source File Location**.)
2. Open `statistics_project.R` and click **Source**, or type `source("statistics_project.R")` in the Console.
3. The last line printed should be `ALL VERIFICATION CHECKS PASSED.`

From a terminal in the project folder you can also run `Rscript statistics_project.R`.

The script uses only relative paths, so it works wherever you put the folder.

## Where the results are

- Console log: `outputs/analysis_results.txt`
- Tables: `outputs/tables/` (for example `descriptive_statistics.csv`, `guardian_frequency_table.csv`, `large_ci.csv`, `small_sample_t_test.csv`, `comparison.csv`)
- Figures: `outputs/figures/`
- Cleaned data: `data/cleaned_students.csv`

## Regenerate the report

1. Open `report/report_source/Statistics_Project_Report.typ` in RStudio (or any text editor). At the top, replace:
   ```
   #let student-name = "[Student Name]"
   #let student-id = "[Student ID]"
   #let submission-date = "[Submission Date]"
   ```
2. Run the R script first (the report reads `outputs/report_values.csv`, `outputs/tables/*.csv` and `outputs/figures/*.png`).
3. In RStudio's **Terminal** tab (it opens in the project folder), run:
   ```
   quarto typst compile --root . report/report_source/Statistics_Project_Report.typ report/Statistics_Project_Report.pdf
   ```
   If `quarto` is not found, use the full path:
   ```
   "C:\Program Files\RStudio\resources\app\bin\quarto\bin\quarto.exe" typst compile --root . report/report_source/Statistics_Project_Report.typ report/Statistics_Project_Report.pdf
   ```

## Notes and limitations

- All numbers in the report tables and formulas are read automatically from the files the R script writes. A few sentences of explanation also mention rounded values (for example "11.40, 11.57, 11.91"). If you change the seed, sample size, variable or hypothesized mean, the tables and formulas update by themselves, but **reread the explanation text** and adjust any sentence whose meaning changed.
- The report is about 28 pages, a little longer than the 15–22 page target, because every procedure is explained step by step.
- The dataset had no missing values and no duplicates. The cleaning code still checks for both and documents the result.
