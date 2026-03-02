---
marp: true
theme: default
paginate: true
backgroundColor: #ffffff
---

# Week 12: Mini Project
# Student Grade Analyzer

**MATLAB Introductory Labs — Lab 12 (Capstone)**

Build a complete grade analysis system integrating all skills from Weeks 1–11.

---

## Agenda

1. Project overview
2. Skills integration map
3. The input data format
4. Weighting scheme
5. Step 1 — Load data with `readtable`
6. Step 2 — Compute weighted averages
7. Step 3 — Assign letter grades (`assignGrade` function)
8. Step 4 — Print formatted report
9. Step 5 — Summary statistics
10. Step 5 (cont.) — Grade distribution count
11. Step 6 — Figure 1: bar chart of averages
12. Step 6 (cont.) — Figures 2–4
13. Step 7 — Save results to CSV
14. Expected console output
15. Extension challenges A–D
16. What to submit
17. Reflection questions
18. Common mistakes
19. Quick reference — all 7 steps
20. Key takeaways across 12 weeks
21. What's next? / Thank you

---

## Project Overview

**Goal:** Build a complete, working grade analysis system from scratch.

**Input:** A CSV file containing student names and assessment scores.
**Output:**
- Formatted report printed to the Command Window
- Summary statistics (mean, max, min, std, pass rate, grade distribution)
- Four publication-quality figures
- Output CSV containing computed averages and letter grades

**Why this project?**
This is a **capstone** — it deliberately uses every major concept from Weeks 1–11. There are no new MATLAB functions to learn. The challenge is designing, combining, and debugging a multi-step program.

**Estimated time:** 2–3 hours for all 7 steps.
**Extension challenges:** 1–2 additional hours.

---

## Skills Integration Map

| Week | Skill | Used in Project Step |
|------|-------|---------------------|
| 1 | Variables, `fprintf` | All steps — output and computation |
| 2 | Data types, logical indexing | Steps 3 and 5 |
| 3 | Vectors, indexing | Steps 2, 5 |
| 4 | Matrices | Step 2 (score matrix) |
| 5 | Control flow (`if`/`elseif`) | Steps 3, 5 |
| 6 | Loops (`for`) | Steps 2, 3, 4, 5, 7 |
| 7 | Functions (`assignGrade`) | Step 3 |
| 8–9 | Plotting, formatting | Step 6 (4 figures) |
| 10 | File I/O, `readtable` | Steps 1 and 7 |
| 11 | Numerical methods (`dot`) | Step 2 (weighted average) |

If any step feels unfamiliar, revisit the corresponding lab slides before continuing.

---

## The Input Data

File location: `data/class_grades.csv`

```
Name,Quiz1,Quiz2,Midterm,Final
Alice,88,91,85,90
Bob,72,68,75,70
Carol,95,93,92,97
David,61,55,63,58
Emma,84,79,80,82
Frank,77,81,74,78
Grace,90,88,93,91
Henry,53,60,58,55
Isabel,86,84,87,89
James,70,73,68,72
```

10 students × 4 assessments. The first row is a header.
`readtable` will parse the header automatically.
Create this file before running the analyzer (or use the provided copy).

---

## Weighting Scheme

Each assessment contributes a different fraction of the final average:

| Assessment | Weight | Rationale |
|------------|--------|-----------|
| Quiz 1 | 15% | Early practice |
| Quiz 2 | 15% | Mid-term practice |
| Midterm | 30% | Major examination |
| Final | 40% | Comprehensive examination |
| **Total** | **100%** | |

```matlab
weights = [0.15, 0.15, 0.30, 0.40];

% Verify weights sum to 1.0:
fprintf('Weight sum: %.2f\n', sum(weights))   % must be 1.00
```

The weighted average is computed using the **dot product** of the scores
vector and the weights vector: average = scores · weights.

---

## Step 1 — Load Data

```matlab
%% Step 1: Load the grade data
fprintf('Loading data...\n')

T = readtable('data/class_grades.csv');

% Verify it loaded correctly:
disp(T)
fprintf('Loaded %d students, %d columns\n', height(T), width(T))

% Number of students:
n = height(T);   % 10

% Quick sanity check — print column names:
fprintf('Columns: ');
fprintf('%s  ', T.Properties.VariableNames{:})
fprintf('\n')
```

Expected output from `disp(T)`:
```
    Name      Quiz1    Quiz2    Midterm    Final
    _____     _____    _____    _______    _____
    Alice       88       91        85        90
    Bob         72       68        75        70
    ...
```

---

## Step 2 — Compute Weighted Averages

Use `dot()` to compute the weighted average for each student:

```matlab
%% Step 2: Compute weighted averages
weights  = [0.15, 0.15, 0.30, 0.40];
averages = zeros(n, 1);     % pre-allocate column vector

for i = 1:n
    scores       = [T.Quiz1(i), T.Quiz2(i), T.Midterm(i), T.Final(i)];
    averages(i)  = dot(scores, weights);
    % dot(scores, weights) = 0.15*Q1 + 0.15*Q2 + 0.30*Mid + 0.40*Final
end

fprintf('Averages computed:\n')
for i = 1:n
    fprintf('  %-10s  %.2f\n', T.Name{i}, averages(i))
end
```

**Alternative — vectorised (no loop):**
```matlab
score_matrix = [T.Quiz1, T.Quiz2, T.Midterm, T.Final];  % n×4 matrix
averages     = score_matrix * weights';                   % n×1 vector
```

Both approaches give the same result. The loop is easier to read; the matrix form is faster for large datasets.

---

## Step 3 — Assign Letter Grades

Define a helper function, then call it in a loop:

```matlab
%% Step 3: Assign letter grades
letter_grades = cell(n, 1);      % cell array to hold strings

for i = 1:n
    letter_grades{i} = assignGrade(averages(i));
end

% ---- helper function (place at end of file or in separate .m) ----
function grade = assignGrade(avg)
    % Returns letter grade string for a numeric average.
    if     avg >= 90;  grade = 'A';
    elseif avg >= 80;  grade = 'B';
    elseif avg >= 70;  grade = 'C';
    elseif avg >= 60;  grade = 'D';
    else;              grade = 'F';
    end
end
```

Verify a few results manually:
```matlab
fprintf('%s → %.2f → %s\n', T.Name{1}, averages(1), letter_grades{1})
% Alice → 88.25 → B  (expected)
```

---

## Step 4 — Print Formatted Report

Use `fprintf` with format specifiers to align columns:

```matlab
%% Step 4: Print formatted report
fprintf('\n')
fprintf('%s\n', repmat('=', 1, 54))
fprintf('%20s\n', 'STUDENT GRADE REPORT')
fprintf('%s\n', repmat('=', 1, 54))

% Header row:
fprintf('%-10s %5s %5s %7s %6s %7s %5s\n', ...
        'Name','Q1','Q2','Mid','Final','Avg','Grade')
fprintf('%s\n', repmat('-', 1, 54))

% One row per student:
for i = 1:n
    fprintf('%-10s %5d %5d %7d %6d %7.2f %5s\n', ...
            T.Name{i}, T.Quiz1(i), T.Quiz2(i), ...
            T.Midterm(i), T.Final(i), ...
            averages(i), letter_grades{i})
end
fprintf('%s\n', repmat('=', 1, 54))
```

`%-10s` = left-align string in 10-char field. `%7.2f` = 7-wide, 2 decimal places.

---

## Step 5 — Summary Statistics

```matlab
%% Step 5: Summary statistics
fprintf('\nSUMMARY STATISTICS\n')
fprintf('%s\n', repmat('-', 1, 30))
fprintf('Class average:   %6.2f\n', mean(averages))
fprintf('Highest score:   %6.2f\n', max(averages))
fprintf('Lowest score:    %6.2f\n', min(averages))
fprintf('Std deviation:   %6.2f\n', std(averages))
fprintf('Median score:    %6.2f\n', median(averages))

pass_rate = 100 * sum(averages >= 60) / n;
fprintf('Pass rate:       %5.0f%%\n', pass_rate)

% Identify top and bottom students:
[~, top_idx] = max(averages);
[~, bot_idx] = min(averages);
fprintf('Top student:     %s (%.2f)\n', T.Name{top_idx}, averages(top_idx))
fprintf('Bottom student:  %s (%.2f)\n', T.Name{bot_idx}, averages(bot_idx))
```

---

## Step 5 (cont.) — Grade Distribution

Count and display how many students received each letter grade:

```matlab
%% Grade distribution
grade_labels = {'A', 'B', 'C', 'D', 'F'};
grade_bounds = [90, 80, 70, 60, 0];
grade_counts = zeros(1, 5);

for g = 1:5
    if g < 5
        grade_counts(g) = sum(averages >= grade_bounds(g) & ...
                              averages <  grade_bounds(g-1+1));
    else
        grade_counts(g) = sum(averages < 60);
    end
end

fprintf('\nGRADE DISTRIBUTION\n')
fprintf('%s\n', repmat('-', 1, 20))
for g = 1:5
    bar_str = repmat('*', 1, grade_counts(g));
    fprintf('  %s: %2d student(s)  %s\n', ...
            grade_labels{g}, grade_counts(g), bar_str)
end
```

---

## Step 6 — Figure 1: Bar Chart of Averages

```matlab
%% Step 6: Visualisations
figure(1); clf
bar(averages, 'FaceColor', [0.2, 0.5, 0.8], 'EdgeColor', 'none')

% X-axis labels:
set(gca, 'XTick', 1:n, 'XTickLabel', T.Name, ...
         'XTickLabelRotation', 45, 'FontSize', 10)

% Reference lines:
yline(mean(averages), 'r--', 'LineWidth', 1.5, ...
      'Label', sprintf('Class avg: %.1f', mean(averages)))
yline(60, 'k:', 'LineWidth', 1.5, 'Label', 'Pass line')
yline(90, 'g:', 'LineWidth', 1.5, 'Label', 'A threshold')

% Labels and formatting:
title('Weighted Average by Student', 'FontSize', 14)
ylabel('Score (%)', 'FontSize', 12)
ylim([0, 105])
grid on; box off

% Save:
saveas(gcf, 'figure1_bar.png')
```

---

## Step 6 (cont.) — Figures 2–4

```matlab
% Figure 2: Grade distribution pie chart
figure(2); clf
non_zero = grade_counts > 0;
pie(grade_counts(non_zero), grade_labels(non_zero))
title('Grade Distribution', 'FontSize', 14)
saveas(gcf, 'figure2_pie.png')

% Figure 3: Score profiles — one line per student
figure(3); clf; hold on
colors = lines(n);
for i = 1:n
    plot(1:4, [T.Quiz1(i), T.Quiz2(i), T.Midterm(i), T.Final(i)], ...
         'o-', 'Color', colors(i,:), 'LineWidth', 1.5)
end
set(gca, 'XTick', 1:4, 'XTickLabel', {'Q1','Q2','Midterm','Final'})
ylabel('Score'); title('Score Profiles Per Student'); grid on
legend(T.Name, 'Location', 'best', 'FontSize', 7)
saveas(gcf, 'figure3_profiles.png')

% Figure 4: Histogram of averages
figure(4); clf
histogram(averages, 'BinEdges', 50:5:100, 'FaceColor', [0.8, 0.3, 0.3])
xlabel('Weighted Average (%)'); ylabel('Number of Students')
title('Distribution of Weighted Averages'); grid on
saveas(gcf, 'figure4_histogram.png')
```

---

## Step 7 — Save Results to CSV

Write the computed averages and letter grades to an output CSV file:

```matlab
%% Step 7: Save results to grade_report.csv
output_file = 'grade_report.csv';
fid = fopen(output_file, 'w');
if fid == -1
    error('Cannot open %s for writing', output_file)
end

% Header:
fprintf(fid, 'Name,Quiz1,Quiz2,Midterm,Final,Average,Grade\n');

% One data row per student:
for i = 1:n
    fprintf(fid, '%s,%d,%d,%d,%d,%.2f,%s\n', ...
            T.Name{i}, T.Quiz1(i), T.Quiz2(i), ...
            T.Midterm(i), T.Final(i), ...
            averages(i), letter_grades{i});
end

fclose(fid);
fprintf('Saved results to %s\n', output_file)

% Verify by reading back:
T_out = readtable(output_file);
disp(T_out)
```

---

## Expected Console Output

```
======================================================
              STUDENT GRADE REPORT
======================================================
Name        Q1    Q2     Mid  Final     Avg  Grade
------------------------------------------------------
Alice        88    91      85     90   88.25     B
Bob          72    68      75     70   71.40     C
Carol        95    93      92     97   94.10     A
David        61    55      63     58   59.45     F
Emma         84    79      80     82   81.50     B
Frank        77    81      74     78   77.15     C
Grace        90    88      93     91   91.00     A
Henry        53    60      58     55   56.45     F
Isabel       86    84      87     89   87.00     B
James        70    73      68     72   70.90     C

SUMMARY STATISTICS
------------------------------
Class average:    77.72
Highest score:    94.10
Lowest score:     56.45
Std deviation:    13.04
Pass rate:          80%
Top student:     Carol (94.10)
```

---

## Extension Challenge A — Curve Grades

Add a grading curve: shift all averages up by a fixed number of points.

```matlab
function analyze_with_curve(curve_points)
    % curve_points: number of points to add to each average (e.g., 5)

    % ... (run Steps 1–3 as before) ...
    averages_curved = min(averages + curve_points, 100);  % cap at 100

    % Reassign grades with curved averages:
    for i = 1:n
        curved_grades{i} = assignGrade(averages_curved(i));
    end

    % Compare distributions:
    fprintf('\nGrade distribution comparison:\n')
    fprintf('%-5s  %-10s  %-10s\n', 'Grade', 'Original', 'Curved')
    for g = 1:5
        orig   = sum(strcmp(letter_grades, grade_labels{g}));
        curved = sum(strcmp(curved_grades,  grade_labels{g}));
        fprintf('%-5s  %-10d  %-10d\n', grade_labels{g}, orig, curved)
    end
end
```

Try a 5-point curve. How many students change grade?

---

## Extension Challenge B — Best and Worst Assessment

For each student, identify their strongest and weakest assessment.

```matlab
%% Extension B: Strength/weakness analysis
assess_names = {'Quiz1', 'Quiz2', 'Midterm', 'Final'};

fprintf('\n%-10s  %-12s  %-12s\n', 'Name', 'Strength', 'Weakness')
fprintf('%s\n', repmat('-', 1, 38))

for i = 1:n
    scores = [T.Quiz1(i), T.Quiz2(i), T.Midterm(i), T.Final(i)];
    [~, best_idx]  = max(scores);
    [~, worst_idx] = min(scores);
    fprintf('%-10s  %-12s  %-12s\n', T.Name{i}, ...
            assess_names{best_idx}, assess_names{worst_idx})
end
```

**Discussion question:** If a student's best assessment is the Final,
what does that suggest about their preparation strategy?

---

## Extension Challenge C — Sort by Average

Reprint the report with students ranked from highest to lowest average.

```matlab
%% Extension C: Rank order report
[sorted_avgs, idx] = sort(averages, 'descend');
sorted_names  = T.Name(idx);
sorted_grades = letter_grades(idx);

fprintf('\nRANK ORDER REPORT\n')
fprintf('%s\n', repmat('-', 1, 45))
fprintf('%-4s  %-10s  %7s  %5s\n', 'Rank', 'Name', 'Average', 'Grade')
fprintf('%s\n', repmat('-', 1, 45))

for rank = 1:n
    fprintf('%-4d  %-10s  %7.2f  %5s\n', rank, ...
            sorted_names{rank}, sorted_avgs(rank), sorted_grades{rank})
end
```

**Note:** `sort` on a numeric vector returns the sorted values and the
original indices. Use those indices to reorder the name and grade cell arrays.

---

## Extension Challenge D — Custom Grade Thresholds

Allow the instructor to specify grade cutoffs as an input parameter.

```matlab
function run_analyzer(thresholds)
    % thresholds: struct with fields A, B, C, D (default: 90,80,70,60)
    %
    % Example:
    %   t.A = 93; t.B = 83; t.C = 73; t.D = 63;
    %   run_analyzer(t)

    if nargin < 1
        thresholds.A = 90;  thresholds.B = 80;
        thresholds.C = 70;  thresholds.D = 60;
    end

    % ... Steps 1–2 (load and compute averages) ...

    % Step 3 with custom thresholds:
    for i = 1:n
        letter_grades{i} = assignGradeCustom(averages(i), thresholds);
    end
end

function grade = assignGradeCustom(avg, t)
    if     avg >= t.A;  grade = 'A';
    elseif avg >= t.B;  grade = 'B';
    elseif avg >= t.C;  grade = 'C';
    elseif avg >= t.D;  grade = 'D';
    else;               grade = 'F'; end
end
```

---

## What to Submit

| File | Description |
|------|-------------|
| `grade_analyzer_template.m` | Completed script with all 7 steps |
| `data/class_grades.csv` | Input data file |
| `grade_report.csv` | Output CSV with computed averages and grades |
| `figure1_bar.png` | Bar chart of weighted averages |
| `figure2_pie.png` | Pie chart of grade distribution |
| `figure3_profiles.png` | Line plot of score profiles per student |
| `figure4_histogram.png` | Histogram of weighted averages |
| `analysis.md` | Written answers to the three reflection questions |

Make sure all figures are saved as PNG before submitting.
Verify `grade_report.csv` opens correctly in a spreadsheet application.

---

## Reflection Questions

Include written answers to these questions in `analysis.md`:

**Question 1 — Improvement:**
Which student improved the most from Quiz 1 to Quiz 2?
Compute Q2 − Q1 for each student. Who has the largest positive difference?

**Question 2 — Threshold sensitivity:**
What would the pass rate be if the pass threshold were 65 instead of 60?
How many students fall in the 60–64 range?

**Question 3 — Weight sensitivity:**
How would the grade distribution change if Quiz weights were doubled
(Quiz 1 = 30%, Quiz 2 = 30%, Midterm = 20%, Final = 20%)?
Re-run Step 2 with the modified weights and compare.

These questions require no new MATLAB — only modifying the values
in your existing script and observing the output.

---

## Common Mistakes in the Project

**1. Not verifying `readtable` output**
Always `disp(T)` immediately after loading. Check that column names and types are correct before computing.

**2. Using column indices instead of names**
`T{:,2}` is fragile — if columns are reordered, it breaks. Use `T.Quiz1` instead.

**3. `dot()` dimension mismatch**
`dot` requires both inputs to have the same size. `scores` must be `1×4` (row) and `weights` must be `1×4` (row), or both column vectors.

**4. Bar chart x-labels overlap**
Long names overlap at default rotation. Always add `'XTickLabelRotation', 45` or use abbreviations.

**5. Pie chart with zero-count categories**
`pie([0, 3, 5, 0, 2], {'A','B','C','D','F'})` errors on zero slices. Filter with `non_zero = grade_counts > 0`.

**6. Not saving figures before clearing them**
Call `saveas(gcf, 'figureN.png')` before moving to the next `figure()` call.

---

## Quick Reference — All 7 Steps

| Step | Task | Key Functions |
|------|------|---------------|
| 1 | Load CSV | `readtable`, `height`, `width` |
| 2 | Weighted averages | `dot`, `zeros`, `for` loop |
| 3 | Letter grades | `assignGrade` function, `if/elseif` |
| 4 | Print report | `fprintf` with format strings, `repmat` |
| 5 | Statistics | `mean`, `max`, `min`, `std`, `median`, `sum` |
| 6 | Figures | `bar`, `pie`, `plot`, `histogram`, `saveas` |
| 7 | Save CSV | `fopen('w')`, `fprintf(fid,…)`, `fclose` |

**Suggested development order:**
1. Get Step 1 working and verified before writing Step 2.
2. Print `averages` after Step 2 and check manually against expected values.
3. Verify `letter_grades` after Step 3 for 2–3 students.
4. Build figures one at a time.
5. Write the output CSV last.

---

## Key Takeaways — 12 Weeks of MATLAB

Over this course you have built the following skills:

- **Week 1:** Variables, expressions, `fprintf` for formatted output
- **Week 2:** Data types — double, char, logical, int; type conversion
- **Week 3:** Vectors — creation, indexing, slicing, vectorised operations
- **Week 4:** Matrices — 2-D arrays, linear algebra, `magic`, `eye`, `inv`
- **Week 5:** Control flow — `if/elseif/else`, `switch`, short-circuit logic
- **Week 6:** Loops — `for`, `while`, `break`, `continue`, pre-allocation
- **Week 7:** Functions — arguments, return values, scope, anonymous functions
- **Week 8:** 2-D plotting — `plot`, `scatter`, `bar`, formatting, subplots
- **Week 9:** Advanced plotting — 3-D plots, `contour`, colormaps, `tiledlayout`
- **Week 10:** Strings and file I/O — `readtable`, `fopen`/`fprintf`/`fclose`, `.mat`
- **Week 11:** Numerical methods — `fzero`, `integral`, `interp1`, `ode45`
- **Week 12:** Mini project — integrating everything into a real application

---

## What's Next?

You now have a solid foundation in MATLAB. Here are paths to go deeper:

**Free resources:**
- **MATLAB Onramp** — free interactive course at MathWorks (mathworks.com/learn/tutorials/matlab-onramp.html)
- **MATLAB documentation** — type `doc functionname` in the Command Window
- **MATLAB Answers** — community Q&A (answers.mathworks.com)

**Toolboxes to explore:**
- **Signal Processing Toolbox** — filter design, FFT, spectrograms
- **Image Processing Toolbox** — image filtering, segmentation, analysis
- **Statistics and Machine Learning Toolbox** — regression, classification, clustering
- **Optimization Toolbox** — constrained and unconstrained optimization
- **Simulink** — block-diagram simulation of dynamic systems

**Other languages to learn next:**
- **Python** (NumPy, SciPy, Matplotlib) — open-source MATLAB alternative
- **Julia** — high-performance scientific computing

---

## Thank You

# MATLAB Introductory Labs Complete

## 12 Weeks — 12 Labs

| Module | Topics |
|--------|--------|
| Labs 1–4 | Fundamentals: variables, data types, vectors, matrices |
| Labs 5–7 | Programming: control flow, loops, functions |
| Labs 8–9 | Visualisation: 2-D and 3-D plotting |
| Lab 10 | Data: strings and file I/O |
| Lab 11 | Mathematics: numerical methods |
| Lab 12 | Capstone: Student Grade Analyzer |

You have written hundreds of lines of MATLAB code, debugged real errors,
and built a complete data analysis application. Well done.

**Keep coding. Keep building. Keep asking "what if I tried..."**
