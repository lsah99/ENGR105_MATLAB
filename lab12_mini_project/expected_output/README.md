# Lab 12: Expected Output

This directory contains the expected output files for Lab 12: Mini Project — Student Grade Analyzer.

## Files

| File | Description |
|---|---|
| `console_output.txt` | Full console output from running `starter_code/grade_analyzer.m` |
| `grade_report_expected.csv` | The correct CSV output file that your program should produce |

## How to Use

1. Run the reference solution to see complete expected output:

   ```matlab
   cd /root/MATLAB_LABS/lab12_mini_project/working
   run('../starter_code/grade_analyzer.m')
   ```

2. Compare your `grade_report.csv` against `grade_report_expected.csv`:

   ```matlab
   type grade_report.csv
   type ../expected_output/grade_report_expected.csv
   ```

3. The console output should match `console_output.txt` exactly (all numeric values, formatting, and grade counts).

## Figures Expected

Four figure windows should appear when the program runs:

| Figure | Title | Description |
|---|---|---|
| 1 | Student Weighted Averages | Bar chart with grade threshold lines |
| 2 | Grade Distribution | Pie chart with labeled slices |
| 3 | Individual Score Profiles | Multi-line plot, one line per student |
| 4 | Distribution of Weighted Averages | Histogram with mean marker |

## Verifying Your CSV

The `grade_report_expected.csv` file contains the exact output. Key values to verify:

- Alice: average = 88.25, Grade = A
- Dave: average = 59.35, Grade = F (just below passing)
- Carol: average = 94.55, Grade = A (highest)
- Frank: average = 49.10, Grade = F (lowest)

Note: Dave's average is 59.35, which is below 60, so the grade is F (not D). This is a common off-by-one error — make sure your `assignGrade` function uses `>= 60` for D, not `> 60`.
