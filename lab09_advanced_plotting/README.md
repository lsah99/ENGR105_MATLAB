# Lab 09: Advanced Plotting in MATLAB

**Estimated Time:** 60–90 minutes | **Points:** 10

---

## A. Overview

Lab 08 covered the fundamental 2D plot types used in everyday data analysis.
This lab builds on that foundation with more specialised and powerful
visualisation techniques. You will learn how to arrange multiple plots in a
single figure using `subplot`, create plots for discrete signals (`stem`) and
step functions (`stairs`), visualise proportions with pie charts, quantify
uncertainty with error bars, and move into three dimensions with `plot3`,
`surf`, and `contourf`.

By the end of this lab you will be able to produce the kinds of figures that
appear in engineering reports, scientific papers, and textbooks.

Topics covered:

- `subplot(rows, cols, index)` — multi-panel figures
- `sgtitle()` — super-title spanning all panels
- `stem()` — discrete-time signal visualisation
- `stairs()` — step/staircase plots for piecewise-constant functions
- `pie()` — proportional composition
- `errorbar()` — data with uncertainty (standard deviation)
- `plot3()` — 3D line plots
- `view()`, `zlabel()` — 3D perspective control
- `meshgrid()` — creating 2D grids for surface evaluation
- `surf()` and `shading interp` — smooth 3D surface plots
- `colorbar()` — colour-scale legend for surfaces
- `contourf()` — filled contour maps (top-down view of surfaces)

---

## B. Learning Objectives

By the end of this lab you will be able to:

- [ ] Use `subplot(r,c,k)` to create a grid of plots in one figure
- [ ] Add a super-title with `sgtitle()` and individual titles with `title()`
- [ ] Create a `stem` plot for discrete signals
- [ ] Create a `stairs` plot for step/piecewise-constant data
- [ ] Build a `pie` chart with labels and an exploded slice
- [ ] Plot data with error bars using `errorbar()`
- [ ] Create a 3D line plot with `plot3()` and adjust the view angle
- [ ] Generate a surface plot using `meshgrid()` and `surf()`
- [ ] Apply `shading interp` and `colorbar()` to a surface
- [ ] Produce a filled contour plot with `contourf()`
- [ ] Complete the three exercise figures matching the given specifications

---

## C. Prerequisites

| Topic | Where covered |
|-------|---------------|
| Basic `plot()`, `figure()`, `title()`, `xlabel()`, `ylabel()` | Lab 08 |
| `hold on` / `hold off` | Lab 08 |
| `linspace()`, vector arithmetic with `.` operators | Lab 03 |
| `for` loops | Lab 05 |
| `subplot` at the introductory level | Lab 08, Task 7 |

---

## D. Setup

1. Open MATLAB.
2. Navigate to the starter code:
   ```matlab
   cd /root/MATLAB_LABS/lab09_advanced_plotting/starter_code
   ```
3. Open `adv_plotting_demo.m` and `exercises.m` in the Editor.
4. Type `close all` in the Command Window to close any leftover figures.

---

## E. Tasks

---

### Task 1: subplot — Multi-Panel Figures

#### Concept

`subplot(rows, cols, index)` divides the current figure into a grid of
`rows × cols` panels and makes panel number `index` the active one. Subsequent
plot commands draw into that panel.

```
subplot(2, 3, 1)   % 2 rows, 3 cols — activate panel 1 (top-left)
subplot(2, 3, 4)   % activate panel 4 (bottom-left)
```

Panel numbering goes left-to-right, top-to-bottom:

```
+---+---+---+
| 1 | 2 | 3 |   subplot(2,3,k) layout
+---+---+---+
| 4 | 5 | 6 |
+---+---+---+
```

`sgtitle('text')` adds a **super-title** that spans the entire figure, above
all panels. Each panel also gets its own `title()`.

`sgtitle` requires MATLAB R2018b or later. In older versions or GNU Octave,
use a text annotation as a workaround:
```matlab
annotation('textbox', [0 0.95 1 0.05], 'String', 'My Title', ...
           'HorizontalAlignment', 'center', 'EdgeColor', 'none')
```

#### MATLAB Commands

```matlab
%% Task 1: subplot layout
x = linspace(0, 2*pi, 200);

figure(1)

subplot(2, 2, 1)
plot(x, sin(x), 'b-')
title('sin(x)')
xlabel('x'), ylabel('y')
grid on

subplot(2, 2, 2)
plot(x, cos(x), 'r-')
title('cos(x)')
xlabel('x'), ylabel('y')
grid on

subplot(2, 2, 3)
plot(x, sin(x).^2, 'g-')
title('sin^2(x)')
xlabel('x'), ylabel('y')
grid on

subplot(2, 2, 4)
plot(x, cos(x).^2, 'm-')
title('cos^2(x)')
xlabel('x'), ylabel('y')
grid on

sgtitle('Trigonometric Identities — 2x2 Layout')
```

#### Expected Output

One figure containing four panels in a 2×2 grid. Top row: sin(x) (blue) and
cos(x) (red). Bottom row: sin²(x) (green) and cos²(x) (magenta). A super-title
spans the top of the figure.

#### Analysis Questions

1. What are the three arguments to `subplot()` and what does each control?
   Be specific about what happens if you call `subplot(2,2,5)`.
2. If you call `subplot(1,1,1)` after a multi-panel layout, what happens?
3. How do you make one panel span multiple columns? (Hint: look up
   `subplot('Position', ...)` or the `tiledlayout`/`nexttile` approach in
   newer MATLAB versions.)

#### Save Output

Leave figure 1 open for reference.

---

### Task 2: Stem and Stairs Plots

#### Concept

**`stem(x, y)`** plots each data point as a vertical line (stem) from the
x-axis to `y(k)`, with a small circle at the tip. It is the standard way to
display **discrete-time signals** in signal processing and digital systems
courses.

**`stairs(x, y)`** draws a step function — the value stays constant between
x-points and jumps instantaneously at each x-point. It is used for:
- Digital-to-analogue converter outputs (sample-and-hold)
- Probability mass functions
- Any piecewise-constant data (e.g., histogram boundaries)

The key visual difference:
- `plot` connects dots with straight diagonal lines
- `stairs` connects dots with horizontal-then-vertical steps
- `stem` shows each point as an isolated vertical pin

#### MATLAB Commands

```matlab
%% Task 2: Stem and Stairs
n = 0:15;
h = 0.9 .^ n .* cos(2*pi*n/8);    % discrete damped cosine signal

figure(2)

subplot(1, 2, 1)
stem(n, h, 'b', 'filled')
title('Discrete Damped Cosine — stem()')
xlabel('n (sample index)')
ylabel('h[n]')
grid on
xlim([-1, 16])

% Stairs: piecewise-constant function
t = 0:10;
v = [0 1 3 2 4 4 3 5 2 1 0];      % 11 step values

subplot(1, 2, 2)
stairs(t, v, 'r-', 'LineWidth', 2)
hold on
plot(t, v, 'ko', 'MarkerFaceColor', 'k', 'MarkerSize', 6)   % data points
hold off
title('Step Signal — stairs()')
xlabel('t'), ylabel('v(t)')
grid on
xlim([-0.5, 10.5])
```

#### Expected Output

Two side-by-side panels. Left: a stem plot of a damped cosine, pins pointing
up and down from zero. Right: a red staircase function with black dot markers
at the step transitions.

#### Analysis Questions

1. Try replacing `stem(n, h)` with `plot(n, h, 'o-')`. How does the appearance
   differ from `stem`? Which is more appropriate for a discrete signal?
2. When is `stairs` more informative than `plot` for the same data? Give a
   concrete example from engineering.

---

### Task 3: Pie Chart

#### Concept

`pie(values)` draws a pie chart where each slice is proportional to
`values(k) / sum(values)`. MATLAB auto-normalises, so absolute values do not
need to sum to 1 or 100.

```matlab
pie([40 30 20 10])                          % basic pie
pie(values, labels)                         % with text labels
pie(values, explode)                        % explode(k)=1 pulls out slice k
pie(values, explode, labels)                % both
```

`explode` is a vector of 0s and 1s the same length as `values`. A `1` in
position `k` pulls that slice away from the centre for emphasis.

#### MATLAB Commands

```matlab
%% Task 3: Pie chart
values  = [40, 30, 20, 10];
labels  = {'North', 'South', 'East', 'West'};
explode = [0, 0, 1, 0];     % emphasise the East slice

figure(3)
pie(values, explode, labels)
title('Regional Sales Distribution')
colormap(gca, 'summer')      % apply a colour scheme to the pie
```

#### Expected Output

A pie chart divided into four slices. The 'East' slice (20%) is pulled
slightly outward. Labels appear next to each slice alongside percentage text.
The colour scheme uses greens and yellows.

#### Analysis Questions

1. What happens if you call `pie([0.4 0.3 0.2 0.1])` instead of
   `pie([40 30 20 10])`? Are the resulting charts different?
2. MATLAB's `pie` function adds percentage labels automatically. How would you
   remove the percentage text and keep only the category labels?

---

### Task 4: Error Bar Plot

#### Concept

`errorbar(x, y, err)` plots a line connecting `(x(k), y(k))` points with
vertical error bars extending ±`err(k)` from each point. It is used whenever
data has associated uncertainty (standard deviation, standard error, confidence
interval).

```matlab
errorbar(x, y, err)                          % symmetric bars: y ± err
errorbar(x, y, neg_err, pos_err)             % asymmetric bars
errorbar(x, y, err, 'o-')                    % format string works
errorbar(x, y, err, 'LineWidth', 1.5, ...)   % name-value pairs work
```

#### MATLAB Commands

```matlab
%% Task 4: Error bar plot
categories = 1:6;
means      = [3.2, 4.1, 3.8, 5.0, 4.5, 4.9];
std_devs   = [0.4, 0.6, 0.3, 0.7, 0.5, 0.4];

figure(4)
errorbar(categories, means, std_devs, 'b-o', ...
         'LineWidth', 1.5, ...
         'MarkerFaceColor', 'b', ...
         'CapSize', 8)
title('Group Means with Standard Deviation')
xlabel('Group')
ylabel('Mean value')
set(gca, 'XTick', 1:6, 'XTickLabel', {'A','B','C','D','E','F'})
grid on
ylim([2, 6])
```

#### Expected Output

A line connecting six mean values, each with a T-shaped error bar. Group D
has the highest mean (5.0) and the largest uncertainty (±0.7).

#### Analysis Questions

1. What does `CapSize` control? Try setting it to 0 and describe the change.
2. In a real experiment, what quantity would you typically plot on the error
   bars — standard deviation, standard error of the mean, or 95% confidence
   interval? What is the difference between these three?

---

### Task 5: 3D Line Plot — `plot3`

#### Concept

`plot3(x, y, z)` is the 3D version of `plot`. The three vectors `x`, `y`, `z`
must have the same length. Each triplet `(x(k), y(k), z(k))` is a point in
3D space; consecutive points are connected by line segments.

Additional 3D-specific commands:

| Function | Purpose |
|----------|---------|
| `zlabel('text')` | Label for the z-axis |
| `view(az, el)` | Set viewing angle: azimuth and elevation in degrees |
| `view(3)` | Restore default 3D perspective |
| `view(2)` | Top-down (plan) view |
| `grid on` | Works in 3D too |
| `rotate3d on` | Allow mouse rotation in the figure window |

`view(az, el)`:
- `az` = azimuth angle measured clockwise from the negative y-axis (degrees)
- `el` = elevation above the xy-plane (degrees)
- Default 3D view: `view(-37.5, 30)`

#### MATLAB Commands

```matlab
%% Task 5: 3D Line Plot — helix
t = linspace(0, 6*pi, 500);    % parameter
x = cos(t);
y = sin(t);
z = t / (2*pi);                % height increases with t

figure(5)
plot3(x, y, z, 'b-', 'LineWidth', 2)
title('3D Helix')
xlabel('x'), ylabel('y'), zlabel('z (turns)')
grid on
view(-40, 25)    % azimuth -40, elevation 25 degrees
```

#### Expected Output

A blue 3D helix (corkscrew) spiralling upward. The viewing angle shows the
helical nature clearly. Grid planes are visible.

#### Analysis Questions

1. What does `view(45, 30)` mean — what are the two angle arguments?
   Try `view(0, 90)` and `view(0, 0)` and describe what you see in each case.
2. What is the difference between `view(2)` and `view(3)`? When would you use
   `view(2)` on a 3D plot?
3. Try adding `rotate3d on` after the `view()` call. What does this enable?

---

### Task 6: Surface Plot — `surf`

#### Concept

A surface plot shows a function of two variables `z = f(x, y)` as a coloured
3D surface. Creating the surface requires three steps:

**Step 1: Create a grid with `meshgrid`**

`[X, Y] = meshgrid(x_vec, y_vec)` takes two 1D vectors and produces two 2D
matrices where `X(i,j) = x_vec(j)` and `Y(i,j) = y_vec(i)`. Every combination
of x and y values is represented.

```matlab
x = linspace(-2, 2, 50);
y = linspace(-2, 2, 50);
[X, Y] = meshgrid(x, y);   % X and Y are 50×50 matrices
```

**Step 2: Evaluate the function element-wise**

```matlab
Z = X .* exp(-X.^2 - Y.^2);   % element-wise operations on matrices
```

**Step 3: Plot**

```matlab
surf(X, Y, Z)
```

Additional surface options:

| Command | Effect |
|---------|--------|
| `shading flat` | Flat colour per face (default for `surf`) |
| `shading interp` | Smooth colour interpolation between vertices |
| `shading faceted` | Grid lines visible on top of flat shading |
| `colorbar` | Add colour scale bar on the right |
| `colormap(name)` | Change the colour map (jet, parula, hot, cool, etc.) |

#### MATLAB Commands

```matlab
%% Task 6: Surface Plot
x = linspace(-3, 3, 60);
y = linspace(-3, 3, 60);
[X, Y] = meshgrid(x, y);
Z = sin(sqrt(X.^2 + Y.^2));   % 2D sinc-like pattern

figure(6)
surf(X, Y, Z)
shading interp
colorbar
title('z = sin(sqrt(x^2 + y^2))')
xlabel('x'), ylabel('y'), zlabel('z')
view(-30, 40)
```

#### Expected Output

A smooth, coloured 3D surface showing concentric wave-like rings. The colour
bar on the right maps colours to z-values. The surface is smooth (no mesh
lines) due to `shading interp`.

#### Analysis Questions

1. What is `meshgrid()` doing and why is it needed for `surf()`? Could you
   evaluate `Z = sin(sqrt(x.^2 + y.^2))` if `x` and `y` were still 1D
   vectors? What would go wrong?
2. What happens if you change `shading interp` to `shading faceted`?
   Which looks better and when might `faceted` be preferred?
3. Try `colormap hot` and `colormap cool`. Which colour map is more
   appropriate for showing temperature data? Why?

---

### Task 7: Contour Plot — `contourf`

#### Concept

A **contour plot** is the top-down (plan view) of a surface. Lines (or filled
regions) connect points of equal z-value, just like elevation contour lines on
a topographic map.

```matlab
contour(X, Y, Z)            % unfilled contour lines
contourf(X, Y, Z)           % filled contour regions
contourf(X, Y, Z, 15)       % specify number of contour levels
contourf(X, Y, Z, levels)   % use explicit z-values as levels
[C, h] = contourf(...)      % get handles for clabel()
clabel(C, h)                % add level labels to contour lines
```

A contour plot and its corresponding surface plot show the **same data** from
different perspectives. Contour plots are useful when you want to read specific
z-values, identify regions of interest (peaks, valleys, saddle points), or
overlay contours on a map or image.

#### MATLAB Commands

```matlab
%% Task 7: Contour Plot
x = linspace(-3, 3, 100);
y = linspace(-3, 3, 100);
[X, Y] = meshgrid(x, y);
Z = peaks(X, Y);    % MATLAB's built-in "peaks" test surface

figure(7)

subplot(1, 2, 1)
surf(X, Y, Z)
shading interp
colorbar
title('Surface: peaks()')
xlabel('x'), ylabel('y'), zlabel('z')
view(-40, 30)

subplot(1, 2, 2)
contourf(X, Y, Z, 20)
colorbar
title('Contour: peaks() — top-down view')
xlabel('x'), ylabel('y')
axis equal
```

#### Expected Output

Two side-by-side panels. Left: a 3D surface with multiple peaks and valleys
(the MATLAB `peaks` function). Right: the same data shown as a filled contour
map viewed from above, colour-coded by height.

#### Analysis Questions

1. What relationship does the contour plot have to the surface plot? If the
   surface has a peak at (1, 0, 5), what do the contour lines look like near
   that point?
2. Try changing the contour level count from 20 to 5 and then to 50. How does
   the choice of level count affect the readability of the contour map?
3. On a topographic map, closely spaced contour lines indicate a steep slope.
   Is the same true in your `contourf` plot? Identify one steep region and one
   flat region in the output.

---

### Task 8: Complete the Exercises

Open `exercises.m` and complete the three exercises.

#### Exercise 1: 3-Panel Subplot

Create a figure with 3 panels arranged in 1 row × 3 columns.

Panel 1 (left): Bar chart of `[10, 25, 18, 30, 22]` with x-labels `A, B, C, D, E`.

Panel 2 (centre): Stem plot of `y = sin(n*pi/8)` for `n = 0:16`.

Panel 3 (right): Pie chart of `[40, 30, 20, 10]` with labels
`{'North', 'South', 'East', 'West'}`.

Add a super-title: `'Regional Summary'`.

Hint for the bar x-labels: `set(gca, 'XTick', 1:5, 'XTickLabel', {'A','B','C','D','E'})`.

#### Exercise 2: Surface Plot

Create a surface plot of `z = x .* exp(-x.^2 - y.^2)` for `x` and `y` both
in `linspace(-2, 2, 50)`.

Requirements: `colorbar`, `shading interp`, title `'z = x*exp(-x^2-y^2)'`,
axis labels `x`, `y`, `z`.

#### Exercise 3: 3D Expanding Spiral

Plot a 3D spiral that expands outward:
```
x(t) = t .* cos(t)
y(t) = t .* sin(t)
z(t) = t
```
for `t = linspace(0, 10*pi, 1000)`.

Use a magenta line, `LineWidth = 2`, add axis labels `x`, `y`, `z` and title
`'Expanding 3D Spiral'`.

#### MATLAB Commands

```matlab
% Run exercises
run('exercises.m')
```

#### Expected Terminal Output

```
Generating Exercise 1: 3-panel subplot...
Generating Exercise 2: surface plot...
Generating Exercise 3: 3D spiral...
```

---

## F. Check-off Criteria

- [ ] `adv_plotting_demo.m` runs without errors; all 7 figure windows appear
- [ ] Figure 1: 2×2 subplot with four trig functions and super-title
- [ ] Figure 2: stem plot of discrete damped cosine (left) + stairs signal (right)
- [ ] Figure 3: pie chart with four labelled slices, East slice exploded
- [ ] Figure 4: error bar plot with T-shaped bars for six groups
- [ ] Figure 5: 3D helix, blue line, labelled axes, view angle set
- [ ] Figure 6: smooth surface `sin(sqrt(x^2+y^2))`, shading interp, colorbar
- [ ] Figure 7: side-by-side surface and contour of `peaks()`
- [ ] `exercises.m` runs without errors
- [ ] Exercise 1: 3-panel subplot matching specification, sgtitle present
- [ ] Exercise 2: correct surface `z = x*exp(-x^2-y^2)`, colorbar, labels
- [ ] Exercise 3: expanding 3D spiral, magenta, axis labels
- [ ] Analysis questions answered for at least 3 tasks

---

## G. What to Submit

| File | Description |
|------|-------------|
| `submission/terminal_output.txt` | `fprintf` output from `exercises.m` |
| `submission/exercise1_subplot.png` | Saved figure from Exercise 1 |
| `submission/exercise2_surface.png` | Saved figure from Exercise 2 |
| `submission/exercise3_spiral.png` | Saved figure from Exercise 3 |
| `submission/exercises.m` | Your completed exercise file |
| `submission/analysis_answers.txt` | Written answers to at least 3 analysis questions |

---

## H. Troubleshooting

| Symptom | Likely Cause | Fix |
|---------|--------------|-----|
| `sgtitle` not recognised | MATLAB version < R2018b | Use annotation textbox workaround (see Task 1 Concept) |
| Surface looks jagged / faceted | `shading` not set | Add `shading interp` after `surf()` |
| `peaks(X, Y)` gives error | Wrong call syntax | Use `Z = peaks(X, Y)` with the meshgrid matrices, not scalars |
| Contour plot is blank | Z is all one value | Check that your function evaluates to a range; print `min(Z(:))` and `max(Z(:))` |
| 3D plot appears flat | `view` set to top-down | Reset with `view(3)` or `view(-37.5, 30)` |
| `meshgrid` size mismatch | x and y vectors of different length | Both can have different lengths — MATLAB handles it; check with `size(X)` |
| Pie chart shows no labels | Labels cell array is wrong size | `pie(values, labels)` requires `length(labels) == length(values)` |
| `stem` plot shows no fill | `'filled'` omitted | `stem(n, h, 'b', 'filled')` — the fourth argument fills the circle markers |
| `colorbar` covers axis labels | Figure too narrow | Drag figure wider or use `colorbar('eastoutside')` |

---

*End of Lab 09*
