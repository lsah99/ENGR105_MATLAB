# Rubric — Lab 08: 2D Plotting in MATLAB

**Total Points: 10**

Note: Figures are assessed visually by the grader. There is no automated
pixel-level comparison. The grader will open each PNG file and check it
against the criteria listed below.

---

## Grading Breakdown

### Part 1 — Demo Script (1 point)

| Criterion | Points |
|-----------|--------|
| `plotting_demo.m` runs without errors (all 8 figures created) | 0.5 |
| Terminal output matches `demo_output.txt` (fprintf lines correct) | 0.5 |

---

### Part 2 — Exercise Figures (7 points)

#### Exercise 1: Damped Oscillation (2 points)

| Criterion | Points | Details |
|-----------|--------|---------|
| Figure created and saved as `exercise1_damped.png` | 0.5 | File must exist in submission folder |
| Correct function plotted: `exp(-x) .* cos(4*x)` for x in [0, 3π] | 0.5 | Curve shows decaying oscillation |
| Red dashed line, LineWidth = 2 | 0.5 | Grader checks colour and style visually |
| Title, xlabel, ylabel present; grid on | 0.5 | All four elements must be present |

#### Exercise 2: Three Functions on One Plot (2.5 points)

| Criterion | Points | Details |
|-----------|--------|---------|
| Figure created and saved as `exercise2_three_funcs.png` | 0.25 | File must exist |
| All three functions plotted: x^2, x^3, sqrt(x) | 0.75 | Each function must be correct |
| Three distinct line styles: solid-circles, dashed-squares, dotted-triangles | 0.5 | Per specification |
| Legend present with correct labels | 0.5 | All three labels visible |
| Title, xlabel, ylabel, grid on | 0.5 | All elements present |

#### Exercise 3: Monthly Temperature Bar Chart (2.5 points)

| Criterion | Points | Details |
|-----------|--------|---------|
| Figure created and saved as `exercise3_monthly_temp.png` | 0.25 | File must exist |
| Correct data: [5,7,11,15,20,25,28,27,22,16,10,6] | 0.75 | 12 bars, correct heights |
| X-axis labels Jan through Dec | 0.75 | All 12 month abbreviations visible |
| Title "Average Monthly Temperature", ylabel labelled | 0.5 | Exact title match checked |
| Grid on | 0.25 | Grid lines visible |

---

### Part 3 — Analysis Questions (2 points)

| Criterion | Points |
|-----------|--------|
| At least 3 analysis questions answered, one from different tasks | 1.5 |
| Answers are technically correct and demonstrate understanding | 0.5 |

**Sample full-credit answers:**

*"What does `hold on` do and what happens if you forget it?"*

> `hold on` tells MATLAB to keep the current plot contents when a new
> `plot()` call is made. Without it, each new `plot()` call clears the axes
> first, so only the most recently plotted curve would be visible. If you
> forget `hold on` when plotting the second curve, you will see only that
> second curve and the first will disappear.

*"When would you choose a histogram over a bar chart?"*

> A histogram is for continuous, numeric data — it shows how many values
> fall within each numeric interval (bin). A bar chart is for categorical
> data where each bar represents a named category. For example: exam scores
> (continuous) → histogram; number of students per major (categories) → bar chart.

*"What does `rng(42)` do and why is it useful in coursework?"*

> `rng(42)` seeds MATLAB's random number generator to a specific state. This
> means every time you run the script, functions like `randn` will produce
> the exact same sequence of numbers. It is useful in coursework because it
> makes results reproducible — you and your instructor see the same scatter
> plot even though the data is random.

---

## Late Policy

- Within 24 hours of deadline: −2 points
- 24–48 hours late: −5 points
- More than 48 hours late: 0 points

## Submission Checklist

Before submitting, confirm:

- [ ] `submission/terminal_output.txt` — fprintf output from exercises.m
- [ ] `submission/exercise1_damped.png` — Exercise 1 figure
- [ ] `submission/exercise2_three_funcs.png` — Exercise 2 figure
- [ ] `submission/exercise3_monthly_temp.png` — Exercise 3 figure
- [ ] `submission/exercises.m` — your completed exercise code
- [ ] `submission/analysis_answers.txt` — answers to at least 3 questions
- [ ] All three PNG files open correctly in an image viewer
- [ ] Figure titles match the specification exactly
