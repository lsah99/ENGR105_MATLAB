# Lab 12: Mini Project — Student Grade Analyzer

**Estimated Time:** 90–120 minutes | **Points:** 20

---

## A. Overview

Welcome to the capstone lab. Unlike the previous eleven labs, which each focused on one or two MATLAB concepts in isolation, this project requires you to integrate everything you have learned into a single complete program. You will build a **Student Grade Analyzer** — a realistic data pipeline that loads a CSV dataset, computes statistics, formats a professional report, generates four visualizations, and saves the results to a new CSV file.

This is the kind of program that an engineer, data analyst, or researcher might actually write: it reads real data, applies calculations, produces output that others can use, and handles edge cases gracefully.

There is no new MATLAB syntax in this lab. Every tool you need appeared in Labs 01–11. What is new is the challenge of combining them all, making design decisions, and building something that works end-to-end.

Work through the seven tasks in order. Each task builds on the previous one. The reference solution is in `starter_code/grade_analyzer.m` — but try to build your own version in `starter_code/grade_analyzer_template.m` before consulting it.

---

## B. Project Description

Given a CSV file containing student records, your program will:

1. **Load** the data from `data/class_grades.csv` using `readtable`
2. **Compute** a weighted average for each student using weights `[0.15, 0.15, 0.30, 0.40]` for Quiz1, Quiz2, Midterm, and Final
3. **Assign** letter grades (A/B/C/D/F) based on the weighted average
4. **Print** a formatted grade report table with aligned columns
5. **Compute** class summary statistics: mean, max, min, standard deviation, pass rate, and grade distribution
6. **Generate** four figures: bar chart of averages, pie chart of grade distribution, per-student score profile lines, and a histogram of averages
7. **Save** the results to `grade_report.csv`

The dataset has 10 students: Alice, Bob, Carol, Dave, Eve, Frank, Grace, Henry, Iris, and Jack. You can see the expected output in `expected_output/console_output.txt` and `expected_output/grade_report_expected.csv`.

---

## C. Learning Objectives

By completing this project you will demonstrate mastery of:

- [ ] Reading structured data from CSV with `readtable` (Lab 10)
- [ ] Accessing table columns by name (Lab 10)
- [ ] Computing dot products with `dot()` for weighted averages (Lab 02)
- [ ] Loops over table rows (Lab 03)
- [ ] Cell arrays to store mixed text/numeric results (Lab 07)
- [ ] `fprintf` with column-aligned format strings (Lab 01)
- [ ] `mean`, `max`, `min`, `std` on vectors (Lab 02)
- [ ] Logical indexing and counting (Lab 03)
- [ ] `bar`, `pie`, `plot`, `histogram` figure commands (Labs 04, 08)
- [ ] `xlabel`, `ylabel`, `title`, `legend`, `grid` for professional figures (Lab 04)
- [ ] Writing CSV output with `fprintf` and `fclose` (Lab 10)
- [ ] Local functions defined at the end of a script (Lab 05)
- [ ] Conditional logic for grade assignment (Lab 03)

---

## D. Prerequisites

This capstone lab assumes you have completed all prior labs:

| Lab | Topic | Skills Used in This Project |
|---|---|---|
| Lab 01 | Introduction | `fprintf`, script structure |
| Lab 02 | Vectors and Arrays | `dot`, `mean`, `std`, `max`, `min` |
| Lab 03 | Control Flow | `for` loops, `if/elseif/else` |
| Lab 04 | Plotting Basics | `figure`, `bar`, `pie`, `histogram`, axis labels |
| Lab 05 | Functions | Local function definitions, calling conventions |
| Lab 06 | Matrices | Indexing, row extraction |
| Lab 07 | Cell Arrays | Cell array of strings, `{}` indexing |
| Lab 08 | Structs | Optional: struct for grade thresholds |
| Lab 09 | Advanced Plotting | `subplot`, `yline`, figure formatting |
| Lab 10 | Strings and File I/O | `readtable`, `fopen`, `fprintf(fid,...)`, `fclose` |
| Lab 11 | Numerical Methods | Not required directly, but logical reasoning skills |

---

## E. Setup

1. Navigate to the project directory:

   ```matlab
   cd /root/MATLAB_LABS/lab12_mini_project
   ```

2. Verify the data file exists:

   ```matlab
   type data/class_grades.csv
   ```

   You should see 11 lines (1 header + 10 students).

3. Create a working directory:

   ```matlab
   mkdir working
   cd working
   ```

4. Open the template to start your implementation:

   ```matlab
   edit ../starter_code/grade_analyzer_template.m
   ```

5. Optionally, open the reference solution in a second editor tab:

   ```matlab
   edit ../starter_code/grade_analyzer.m
   ```

6. Run the reference solution once to see what finished output looks like:

   ```matlab
   run('../starter_code/grade_analyzer.m')
   ```

   Compare the console output to `../expected_output/console_output.txt`.

---

## F. Project Tasks

Work through the seven tasks below in order. Each task description includes:
- What to implement
- The relevant MATLAB commands
- An expected output snippet

---

### Task 1: Load Data from CSV

#### What to Implement

Use `readtable` to load `data/class_grades.csv`. Display the table so you can verify it loaded correctly. The CSV has these columns: `Name`, `Quiz1`, `Quiz2`, `Midterm`, `Final`.

#### Implementation Guide

```matlab
% Load the data
T = readtable('../data/class_grades.csv');

% Verify it loaded correctly
fprintf('Loaded %d students with %d columns.\n', height(T), width(T));
fprintf('Columns: ');
fprintf('%s  ', T.Properties.VariableNames{:});
fprintf('\n\n');
disp(T);
```

#### Expected Output Snippet

```
Loaded 10 students with 5 columns.
Columns: Name  Quiz1  Quiz2  Midterm  Final

    Name      Quiz1    Quiz2    Midterm    Final
    _____     _____    _____    _______    _____
    Alice      88       91        85        90
    Bob        72       68        75        70
    ...
```

#### Key Points

- `readtable` automatically infers column types (text vs numeric).
- `T.Name` is a cell array of char vectors; `T.Quiz1` is a numeric column vector.
- `height(T)` gives the number of rows; `width(T)` gives the number of columns.

---

### Task 2: Compute Weighted Averages

#### What to Implement

For each student, compute a weighted average of their four scores using:

```
average = 0.15 * Quiz1 + 0.15 * Quiz2 + 0.30 * Midterm + 0.40 * Final
```

Store all averages in a numeric vector `averages` of length `n` (where `n = height(T)`).

#### Implementation Guide

```matlab
weights = [0.15, 0.15, 0.30, 0.40];
n = height(T);
averages = zeros(n, 1);

for i = 1:n
    scores = [T.Quiz1(i), T.Quiz2(i), T.Midterm(i), T.Final(i)];
    averages(i) = dot(scores, weights);
end
```

#### Expected Averages

| Student | Quiz1 | Quiz2 | Midterm | Final | Weighted Average |
|---|---|---|---|---|---|
| Alice | 88 | 91 | 85 | 90 | 88.25 |
| Bob | 72 | 68 | 75 | 70 | 71.40 |
| Carol | 95 | 98 | 92 | 96 | 94.55 |
| Dave | 60 | 55 | 62 | 58 | 59.35 |
| Eve | 80 | 83 | 78 | 85 | 81.65 |
| Frank | 45 | 50 | 48 | 52 | 49.10 |
| Grace | 91 | 89 | 94 | 93 | 92.30 |
| Henry | 76 | 74 | 80 | 77 | 77.60 |
| Iris | 65 | 70 | 68 | 72 | 69.30 |
| Jack | 55 | 60 | 58 | 55 | 57.05 |

#### Verification

```matlab
% Quick check: averages should sum to about 740.5
fprintf('Sum of averages: %.2f  (expected ~740.5)\n', sum(averages));
```

---

### Task 3: Assign Letter Grades

#### What to Implement

Write a local function `assignGrade(avg)` that converts a numeric average to a letter grade using these thresholds:

| Average | Grade |
|---|---|
| >= 90 | A |
| >= 80 | B |
| >= 70 | C |
| >= 60 | D |
| < 60 | F |

Call this function for each student and store the results in a cell array `letter_grades`.

#### Implementation Guide

```matlab
% Call assignGrade for each student
letter_grades = cell(n, 1);
for i = 1:n
    letter_grades{i} = assignGrade(averages(i));
end

% The local function (at the bottom of the script file):
function grade = assignGrade(avg)
    if avg >= 90
        grade = 'A';
    elseif avg >= 80
        grade = 'B';
    elseif avg >= 70
        grade = 'C';
    elseif avg >= 60
        grade = 'D';
    else
        grade = 'F';
    end
end
```

#### Expected Letter Grades

Alice → A, Bob → C, Carol → A, Dave → F, Eve → B, Frank → F, Grace → A, Henry → C, Iris → D, Jack → F

---

### Task 4: Print Formatted Report

#### What to Implement

Print a formatted table to the console. Use `fprintf` with carefully chosen format specifiers to align the columns. The report should look professional — columns aligned, a separator line, and clear headings.

#### Implementation Guide

```matlab
% Header
fprintf('\n');
fprintf('%s\n', repmat('=', 1, 54));
fprintf('%s\n', '           STUDENT GRADE REPORT');
fprintf('%s\n', repmat('=', 1, 54));
fprintf('%-10s %6s %6s %8s %6s %8s %6s\n', ...
    'Name', 'Quiz1', 'Quiz2', 'Midterm', 'Final', 'Average', 'Grade');
fprintf('%s\n', repmat('-', 1, 54));

% Data rows
for i = 1:n
    fprintf('%-10s %6d %6d %8d %6d %8.2f %6s\n', ...
        T.Name{i}, T.Quiz1(i), T.Quiz2(i), T.Midterm(i), T.Final(i), ...
        averages(i), letter_grades{i});
end
fprintf('%s\n\n', repmat('-', 1, 54));
```

#### Format Specifier Reference

| Specifier | Meaning | Example |
|---|---|---|
| `%-10s` | Left-aligned string, 10 chars wide | `'Alice     '` |
| `%6d` | Right-aligned integer, 6 chars wide | `'    88'` |
| `%8.2f` | Right-aligned float with 2 decimals, 8 wide | `'   88.25'` |
| `%6s` | Right-aligned string, 6 chars wide | `'     A'` |

#### Expected Output Snippet

```
======================================================
           STUDENT GRADE REPORT
======================================================
Name        Quiz1  Quiz2  Midterm  Final  Average  Grade
------------------------------------------------------
Alice          88     91       85     90    88.25      A
Bob            72     68       75     70    71.40      C
...
```

---

### Task 5: Summary Statistics

#### What to Implement

After the report table, print class-wide statistics. Compute and display:
- Class average (mean of all weighted averages)
- Highest and lowest scoring students (with names)
- Standard deviation
- Pass rate (percentage of students with average >= 60)
- Grade distribution (count of A, B, C, D, F)

#### Implementation Guide

```matlab
fprintf('--- CLASS STATISTICS ---\n');
class_avg = mean(averages);
[max_avg, max_idx] = max(averages);
[min_avg, min_idx] = min(averages);

fprintf('Class average:  %.2f\n', class_avg);
fprintf('Highest score:  %.2f  (%s)\n', max_avg, T.Name{max_idx});
fprintf('Lowest score:   %.2f  (%s)\n', min_avg, T.Name{min_idx});
fprintf('Std deviation:  %.2f\n', std(averages));

n_pass = sum(averages >= 60);
fprintf('Pass rate:      %d%%\n\n', round(100 * n_pass / n));

% Grade distribution
fprintf('Grade Distribution:\n');
for g = {'A', 'B', 'C', 'D', 'F'}
    count = sum(strcmp(letter_grades, g{1}));
    fprintf('  %s: %d student(s)\n', g{1}, count);
end
```

#### Expected Statistics Output

```
--- CLASS STATISTICS ---
Class average:  74.05
Highest score:  94.55  (Carol)
Lowest score:   49.10  (Frank)
Std deviation:  15.58
Pass rate:      70%

Grade Distribution:
  A: 3 student(s)
  B: 1 student(s)
  C: 2 student(s)
  D: 1 student(s)
  F: 3 student(s)
```

---

### Task 6: Visualizations

#### What to Implement

Create four figures. Each should have a title, labeled axes, and a grid where appropriate.

#### Figure 1: Bar Chart of Averages

```matlab
figure(1);
bar_colors = [0.2, 0.6, 0.9];
b = bar(averages, 'FaceColor', bar_colors);
set(gca, 'XTickLabel', T.Name, 'XTick', 1:n);
xtickangle(45);
yline(90, 'g--', 'LineWidth', 1.5, 'Label', 'A (90)');
yline(80, 'b--', 'LineWidth', 1.5, 'Label', 'B (80)');
yline(70, 'y--', 'LineWidth', 1.5, 'Label', 'C (70)');
yline(60, 'r--', 'LineWidth', 1.5, 'Label', 'D (60)');
grid on;
xlabel('Student');
ylabel('Weighted Average');
title('Class Weighted Averages');
ylim([0, 110]);
```

#### Figure 2: Pie Chart of Grade Distribution

```matlab
figure(2);
grade_labels = {'A', 'B', 'C', 'D', 'F'};
grade_counts = zeros(1, 5);
for k = 1:5
    grade_counts(k) = sum(strcmp(letter_grades, grade_labels{k}));
end
% Only include grades with at least one student
mask = grade_counts > 0;
pie(grade_counts(mask), grade_labels(mask));
title('Grade Distribution');
colormap(parula);
```

#### Figure 3: Score Profiles per Student

```matlab
figure(3);
score_labels = {'Quiz1', 'Quiz2', 'Midterm', 'Final'};
score_matrix = [T.Quiz1, T.Quiz2, T.Midterm, T.Final];
hold on;
colors = lines(n);
for i = 1:n
    plot(1:4, score_matrix(i,:), '-o', 'Color', colors(i,:), ...
         'LineWidth', 1.5, 'DisplayName', T.Name{i});
end
xticks(1:4);
xticklabels(score_labels);
grid on;
legend('Location', 'best', 'FontSize', 8);
xlabel('Assessment');
ylabel('Score');
title('Individual Score Profiles');
ylim([30, 110]);
```

#### Figure 4: Histogram of Averages

```matlab
figure(4);
histogram(averages, 'BinEdges', 0:10:100, 'FaceColor', [0.3, 0.7, 0.4]);
grid on;
xlabel('Weighted Average Score');
ylabel('Number of Students');
title('Distribution of Weighted Averages');
xline(mean(averages), 'r--', 'LineWidth', 2, 'Label', ...
      sprintf('Mean = %.1f', mean(averages)));
```

---

### Task 7: Save Results to CSV

#### What to Implement

Write the grade report to a CSV file named `grade_report.csv`. Include a header row and one data row per student.

#### Implementation Guide

```matlab
outfile = 'grade_report.csv';
fid = fopen(outfile, 'w');
if fid == -1
    error('grade_analyzer:fileOpen', 'Cannot create %s', outfile);
end

fprintf(fid, 'Name,Quiz1,Quiz2,Midterm,Final,Average,Grade\n');
for i = 1:n
    fprintf(fid, '%s,%d,%d,%d,%d,%.2f,%s\n', ...
        T.Name{i}, T.Quiz1(i), T.Quiz2(i), T.Midterm(i), T.Final(i), ...
        averages(i), letter_grades{i});
end
fclose(fid);
fprintf('\nResults saved to: %s\n', outfile);
```

#### Expected CSV Output

See `expected_output/grade_report_expected.csv` for the exact expected content.

---

## G. Extension Challenges

These are optional bonus tasks for students who finish early or want a deeper challenge. Extension work does not affect the base 20-point score but may earn bonus points as noted in the rubric.

**Challenge A: Curve the Grades**
Add a function `applyCurve(averages, curvePoints)` that adds a fixed number of points to all averages before assigning letter grades. Compare the grade distribution before and after the curve.

**Challenge B: Best and Worst Quiz**
For each student, identify which of their four assessments is furthest below their own average. Print a recommendation: `"Alice: focus on Midterm (85 vs avg 88.25)"`.

**Challenge C: Custom Grade Thresholds**
Modify `assignGrade` to accept the threshold vector as a second argument instead of hardcoding 90/80/70/60. Call it with a struct or vector of thresholds and re-generate the report.

**Challenge D: Export to LaTeX Table**
Write a function `exportLatex(T, averages, letter_grades, filename)` that writes a LaTeX-formatted table to a `.tex` file that could be pasted into a paper or report.

**Challenge E: Interactive Mode**
Use `input()` to ask the user for the weights interactively (rather than hardcoding `[0.15, 0.15, 0.30, 0.40]`). Validate that the weights sum to 1.0 before proceeding.

---

## H. Check-off Criteria

Your project is complete when you can demonstrate:

- [ ] `grade_analyzer_template.m` runs without errors from Step 1 through Step 7
- [ ] Console output matches `expected_output/console_output.txt`
- [ ] `grade_report.csv` is generated and matches `expected_output/grade_report_expected.csv`
- [ ] All four figures are generated with titles and axis labels
- [ ] `assignGrade` function is defined as a local function (not hardcoded in the main body)
- [ ] File I/O uses `fopen` with an `fid == -1` check
- [ ] You can explain the `dot(scores, weights)` computation and verify one average manually

---

## I. What to Submit

| File | Description |
|---|---|
| `grade_analyzer_template.m` | Your completed implementation (the main deliverable) |
| `grade_report.csv` | Generated CSV file from your program |
| Lab notebook | Brief reflection (3–5 sentences) on what was most challenging |

Submit all files in a single ZIP archive named `Lab12_YourName.zip`.

---

## J. Grading Rubric

See `submission/rubric.md` for the full 20-point breakdown. Summary:

| Task | Points |
|---|---|
| Task 1: Load Data | 2 |
| Task 2: Weighted Averages | 3 |
| Task 3: Assign Grades | 2 |
| Task 4: Formatted Report | 3 |
| Task 5: Summary Statistics | 3 |
| Task 6: Visualizations | 4 |
| Task 7: Save to CSV | 2 |
| Extension Challenges (A–E) | Up to +5 bonus |
| **Total** | **20 (+5 bonus)** |
