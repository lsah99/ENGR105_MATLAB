# Rubric — Lab 09: Advanced Plotting in MATLAB

**Total Points: 10**

Figures are assessed visually. The grader will open each submitted PNG file
and compare it against the descriptions in `expected_output/README.md`.

---

## Grading Breakdown

### Part 1 — Demo Script (1 point)

| Criterion | Points |
|-----------|--------|
| `adv_plotting_demo.m` runs without errors (all 7 figure windows appear) | 0.5 |
| Terminal fprintf output matches demo expectations (all sections print) | 0.5 |

**Deductions:**
- −0.25 per figure window that fails to appear or throws an error
- −0.5 if `sgtitle` causes an unhandled error without a workaround

---

### Part 2 — Exercise Figures (7 points)

#### Exercise 1: 3-Panel Subplot (2.5 points)

| Criterion | Points | Details |
|-----------|--------|---------|
| Figure created and saved as `exercise1_subplot.png` | 0.25 | File present in submission |
| Panel 1: bar chart of [10,25,18,30,22] with labels A–E | 0.75 | Correct data; all 5 labels visible |
| Panel 2: stem plot of sin(n*pi/8) for n=0:16 | 0.75 | 17 stems; correct waveform shape |
| Panel 3: pie chart of [40,30,20,10] with labels | 0.5 | Labels North/South/East/West |
| sgtitle 'Regional Summary' present | 0.25 | Text visible at top of figure |

**Common mistakes:**
- Using the wrong data for the bar chart (e.g., swapping order)
- Stem plot with only n=0:15 (16 points) instead of n=0:16 (17 points)
- Pie chart labels misspelled or missing
- sgtitle omitted

#### Exercise 2: Surface Plot (2.5 points)

| Criterion | Points | Details |
|-----------|--------|---------|
| Figure created and saved as `exercise2_surface.png` | 0.25 | File present in submission |
| Correct function: `z = x .* exp(-x^2 - y^2)` | 0.75 | Shape is saddle/Gaussian, not ripple |
| Grid size: 50×50 using linspace(-2,2,50) | 0.25 | Check mesh resolution in figure |
| `shading interp` applied (smooth, no mesh lines) | 0.5 | Faceted rendering loses this point |
| `colorbar` present | 0.25 | Must be visible on the right side |
| All three axis labels (x, y, z) and title present | 0.5 | Title text checked |

**Common mistakes:**
- Using `z = sin(sqrt(x^2+y^2))` (the demo function) instead of the exercise function
- Forgetting `shading interp` after `surf()`
- Omitting `zlabel`

#### Exercise 3: 3D Expanding Spiral (2 points)

| Criterion | Points | Details |
|-----------|--------|---------|
| Figure created and saved as `exercise3_spiral.png` | 0.25 | File present |
| Correct parametric equations: x=t*cos(t), y=t*sin(t), z=t | 0.75 | Expanding radius visible |
| t range: linspace(0, 10*pi, 1000) | 0.25 | Must span 0 to 10π |
| Magenta line, LineWidth = 2 | 0.25 | Grader checks colour |
| Axis labels (x, y, z) and title 'Expanding 3D Spiral' | 0.5 | All present |

**Common mistakes:**
- Using a helix `[cos(t), sin(t), t]` (constant radius) instead of expanding spiral
- Choosing wrong colour (blue, red, etc. instead of magenta `'m'`)
- t range stopping at 2*pi instead of 10*pi (only one turn instead of 5)

---

### Part 3 — Analysis Questions (2 points)

| Criterion | Points |
|-----------|--------|
| Answers provided for at least 3 questions from different tasks | 1.5 |
| Answers are technically accurate | 0.5 |

**Sample full-credit answers:**

*"What are the three arguments to `subplot()` and what does each control?"*

> The three arguments are rows, columns, and index. `subplot(2, 3, 4)` creates
> a 2×3 grid of panels (2 rows, 3 columns) and activates panel 4. Panels are
> numbered left to right, top to bottom, so panel 4 is the first panel of the
> second row. If you call `subplot(2,2,5)`, MATLAB throws an error because
> there is no 5th panel in a 2×2 grid.

*"What is `meshgrid()` doing and why is it needed for `surf()`?"*

> `meshgrid(x, y)` takes two 1D vectors and creates two 2D matrices that
> represent every (x, y) coordinate pair on a grid. For a 50-element x-vector
> and 50-element y-vector, `meshgrid` produces two 50×50 matrices. `surf(X,Y,Z)`
> requires matrices (not vectors) because it needs to know the z-value at
> every grid point. If x and y were 1D vectors, you could not write
> `Z = f(X,Y)` as a matrix operation.

*"What does `view(45, 30)` mean — what are the two angles?"*

> The two arguments to `view` are azimuth and elevation. Azimuth is the
> horizontal rotation angle in degrees, measured clockwise from the negative
> y-axis. Elevation is the vertical angle above the xy-plane. So `view(45, 30)`
> means: rotate 45° around the vertical axis and look down at 30° above
> horizontal. `view(0, 90)` gives a top-down plan view; `view(0, 0)` gives a
> front-on side view.

---

## Late Policy

- Within 24 hours of deadline: −2 points
- 24–48 hours late: −5 points
- More than 48 hours late: 0 points

## Submission Checklist

- [ ] `submission/terminal_output.txt` — fprintf output from exercises.m
- [ ] `submission/exercise1_subplot.png` — 3-panel subplot
- [ ] `submission/exercise2_surface.png` — surface plot
- [ ] `submission/exercise3_spiral.png` — 3D expanding spiral
- [ ] `submission/exercises.m` — completed exercise code
- [ ] `submission/analysis_answers.txt` — answers to at least 3 questions
- [ ] All three PNG files open correctly in an image viewer
- [ ] No blank/empty figure panels (check that YOUR CODE HERE was replaced)
