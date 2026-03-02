# Lab 08: 2D Plotting in MATLAB

**Estimated Time:** 60–90 minutes | **Points:** 10

---

## A. Overview

Visualisation is one of MATLAB's most powerful features. A well-constructed
plot communicates a relationship, trend, or anomaly far more efficiently than
a table of numbers. This lab walks you through every major 2D plot type used in
engineering and science courses: line plots, scatter plots, bar charts, and
histograms. You will also learn how to control axis limits, add proper labels,
overlay multiple datasets, and save publication-ready figures to image files.

By the end of this lab you will be comfortable creating fully annotated figures
from scratch in fewer than 10 lines of MATLAB code.

Topics covered:

- `plot()` — the workhorse of MATLAB visualisation
- Format strings for colour, line style, and markers
- `hold on` / `hold off` — overlaying multiple datasets
- `legend()`, `title()`, `xlabel()`, `ylabel()`, `grid on`
- `scatter()` — scatter/dot plots with custom colours
- `bar()` — bar charts with categorical labels
- `histogram()` — frequency distributions
- `xlim()`, `ylim()`, `axis` — controlling the visible range
- `saveas()` and `print()` — saving figures to PNG/PDF

---

## B. Learning Objectives

By the end of this lab you will be able to:

- [ ] Create a basic line plot with labelled axes, title, and grid
- [ ] Overlay two or more curves on the same axes using `hold on`
- [ ] Customise line colour, style, and marker using format strings
- [ ] Produce a scatter plot with `scatter()` and control marker colour
- [ ] Build a bar chart with categorical x-axis labels
- [ ] Create a histogram and adjust the number of bins
- [ ] Control axis limits explicitly with `xlim()` and `ylim()`
- [ ] Save a figure to a PNG file with `saveas()`
- [ ] Complete the three exercise plots matching the given specifications

---

## C. Prerequisites

| Topic | Where covered |
|-------|---------------|
| Variables and basic arithmetic | Lab 02 – Variables and Types |
| Vectors and colon operator | Lab 03 – Vectors |
| `for` loops | Lab 05 – Loops |
| `fprintf` | Lab 02, Lab 03 |
| Running a script file | Lab 01 – Introduction |

No previous plotting experience is required. This lab assumes a fresh start
with MATLAB's graphics system.

---

## D. Setup

1. Open MATLAB.
2. Navigate to the starter code directory:
   ```matlab
   cd /root/MATLAB_LABS/lab08_plotting_2d/starter_code
   ```
3. Open `plotting_demo.m` and `exercises.m` in the Editor.
4. Check that figure windows are not suppressed:
   in the Home tab confirm that **Desktop → Figures** is enabled, or simply
   type `figure` in the Command Window and verify that a blank figure appears.
5. Close any stale figure windows: type `close all` in the Command Window.

---

## E. Tasks

---

### Task 1: Basic Line Plot

#### Concept

The `plot(x, y)` function draws a line connecting the points `(x(1),y(1))`,
`(x(2),y(2))`, … in order. `x` and `y` must be vectors of the same length.

The basic annotation functions every plot should have:

| Function | Purpose | Example |
|----------|---------|---------|
| `title('text')` | Figure title | `title('Sine Wave')` |
| `xlabel('text')` | Label for the horizontal axis | `xlabel('x (radians)')` |
| `ylabel('text')` | Label for the vertical axis | `ylabel('sin(x)')` |
| `grid on` | Draw grey grid lines | `grid on` |
| `grid off` | Remove grid lines | `grid off` |

Always label your axes. A plot without axis labels is incomplete.

#### MATLAB Commands

```matlab
%% Task 1: Basic line plot of sin(x)
close all                          % close any existing figures

x = linspace(0, 2*pi, 200);       % 200 evenly-spaced points from 0 to 2π
y = sin(x);

figure(1)
plot(x, y)
title('Sine Wave')
xlabel('x (radians)')
ylabel('sin(x)')
grid on
```

#### Expected Output

A figure window appears showing one smooth blue sine wave from 0 to 2π.
Axis labels are visible. Grid lines run behind the curve.

#### Analysis Questions

1. What happens to the plot if you change `linspace(0, 2*pi, 200)` to
   `linspace(0, 2*pi, 5)`? Try it and describe the result.
2. What is the difference between `plot(y)` and `plot(x, y)` when `x` is
   `1:length(y)`? Are the resulting figures the same?

#### Save Output

Leave figure 1 open for comparison when you run `plotting_demo.m`.

---

### Task 2: Multiple Lines — `hold on` / `hold off`

#### Concept

By default, each call to `plot()` **replaces** the previous plot. To draw
additional lines **on top of** an existing plot, use `hold on`. Every
subsequent `plot()` call then adds to the axes rather than clearing them.
Use `hold off` to restore the default replacement behaviour.

```
figure(2)
plot(x, y1)        % draws y1 — axes cleared first
hold on            % lock the axes
plot(x, y2)        % overlaid on y1
plot(x, y3)        % overlaid on y1 and y2
hold off           % axes are now free again
legend('y1','y2','y3')
```

Format strings control the appearance of each line. The full syntax is:
```matlab
plot(x, y, 'ColorStyleMarker')
```

where:
- **Colour**: `b` blue, `r` red, `g` green, `k` black, `m` magenta,
  `c` cyan, `y` yellow, `w` white
- **Line style**: `-` solid, `--` dashed, `:` dotted, `-.` dash-dot
- **Marker**: `o` circle, `s` square, `^` up-triangle, `+` plus,
  `*` asterisk, `.` point, `x` cross, `d` diamond

All three parts are optional. Examples:
- `'b-'` — blue solid line, no markers
- `'r--o'` — red dashed line with circle markers
- `'g:'` — green dotted line
- `'k^'` — black up-triangle markers, no line

For more control use name-value pairs:
```matlab
plot(x, y, 'Color', [0.2 0.6 0.9], 'LineWidth', 2, 'MarkerSize', 8)
```

#### MATLAB Commands

```matlab
%% Task 2: Multiple lines on one axes
x = linspace(0, 2*pi, 200);

figure(2)
plot(x, sin(x),   'b-',  'LineWidth', 1.5)
hold on
plot(x, cos(x),   'r--', 'LineWidth', 1.5)
plot(x, sin(2*x), 'g:',  'LineWidth', 2)
hold off
title('Trigonometric Functions')
xlabel('x (radians)')
ylabel('f(x)')
legend('sin(x)', 'cos(x)', 'sin(2x)')
grid on
```

#### Expected Output

A figure with three curves: solid blue sine, dashed red cosine, and dotted
green double-frequency sine. A legend box identifies each curve. The curves
are clearly distinguishable.

#### Analysis Questions

1. What does `hold on` do and what happens if you forget it when plotting the
   second line?
2. Try changing `'b-'` to `'b-o'`. How does the figure change? When would
   you use markers on a line plot?

#### Save Output

Note which colour/style combination you find most readable for each curve.

---

### Task 3: Formatting Reference

This task is a reference section. Study the table, then experiment in the
Command Window.

#### Colour Codes

| Short code | Colour | RGB approximate |
|------------|--------|-----------------|
| `b` | Blue | [0, 0, 1] |
| `r` | Red | [1, 0, 0] |
| `g` | Green | [0, 0.5, 0] |
| `k` | Black | [0, 0, 0] |
| `m` | Magenta | [1, 0, 1] |
| `c` | Cyan | [0, 1, 1] |
| `y` | Yellow | [1, 1, 0] |
| `w` | White | [1, 1, 1] |

For custom colours use `[R G B]` where each value is 0–1:
```matlab
plot(x, y, 'Color', [0.8, 0.4, 0.1])   % a warm orange
```

#### Line Styles

| Code | Style | Use case |
|------|-------|----------|
| `-` | Solid | Default, most readable |
| `--` | Dashed | Second variable; print-friendly |
| `:` | Dotted | Third variable; less prominent |
| `-.` | Dash-dot | Fourth variable |

#### Markers

| Code | Shape | Good for |
|------|-------|----------|
| `o` | Circle | Data points |
| `s` | Square | Experimental data |
| `^` | Up-triangle | Upward trend |
| `v` | Down-triangle | Downward trend |
| `+` | Plus | Intersection points |
| `*` | Asterisk | Special values |
| `x` | Cross | Error / invalid |
| `.` | Dot | Dense data |
| `d` | Diamond | Discrete samples |

#### MATLAB Commands

```matlab
%% Task 3: Experimenting with formatting
x = linspace(0, 2*pi, 20);    % fewer points so markers are visible

figure(3)
plot(x, x.^2, 'rs-', 'LineWidth', 1.5, 'MarkerFaceColor', 'r', ...
     'MarkerSize', 8)
title('y = x^2 with Red Square Markers')
xlabel('x'), ylabel('y')
grid on
```

#### Analysis Questions

1. What does `'MarkerFaceColor', 'r'` do compared to just using `'r'` in the
   format string?
2. Create a plot with exactly four lines, each using a different line style.
   Take a screenshot and note which style is most visible on screen vs.
   on a printed black-and-white page.

---

### Task 4: Scatter Plot

#### Concept

A **scatter plot** shows individual data points without connecting them with a
line. It is used when the x-values are not regularly spaced, or when you want
to visualise the distribution and clustering of 2D data.

```matlab
scatter(x, y)                         % basic scatter
scatter(x, y, size_vec)               % variable point sizes
scatter(x, y, size_scalar, 'filled')  % filled circles
scatter(x, y, 30, colour_vec)         % colour-mapped
```

`rng(seed)` seeds the random number generator so that each run of your script
produces the **same** random numbers. This is essential for reproducible
results in coursework.

#### MATLAB Commands

```matlab
%% Task 4: Scatter plot
rng(42)                                    % seed for reproducibility
n = 50;
x_data = randn(1, n);                      % 50 standard-normal x values
y_data = 2 * x_data + randn(1, n);        % linear trend + noise

% Compute a linear trend line for overlay
p = polyfit(x_data, y_data, 1);           % degree-1 polynomial fit
x_trend = linspace(min(x_data), max(x_data), 100);
y_trend = polyval(p, x_trend);

figure(4)
scatter(x_data, y_data, 40, 'filled', 'MarkerFaceColor', [0.2, 0.5, 0.9])
hold on
plot(x_trend, y_trend, 'r-', 'LineWidth', 2)
hold off
title('Scatter Plot with Linear Trend')
xlabel('x'), ylabel('y')
legend('Data points', 'Linear fit')
grid on
```

#### Expected Output

A figure with 50 filled blue circles scattered around a rising red trend line.
The points are not perfectly on the line because of the added noise.

#### Analysis Questions

1. What does `rng(42)` do, and why is it useful when you share code with a
   classmate who runs the same script?
2. Change `rng(42)` to `rng(0)`. Does the scatter pattern change? What does
   this tell you about the role of the seed value?

---

### Task 5: Bar Chart

#### Concept

A **bar chart** represents discrete categorical data. Each bar's height
corresponds to the value for that category.

```matlab
bar(y_values)                         % integer x positions 1,2,3,...
bar(x_positions, y_values)            % explicit x positions
bar(y_values, 'FaceColor', [R G B])   % custom bar colour
```

Labelling the x-axis with category names requires setting `XTickLabel`:
```matlab
set(gca, 'XTick', 1:5, 'XTickLabel', {'Mon','Tue','Wed','Thu','Fri'})
```

`gca` means **get current axes** — it returns a handle to the axes object so
you can modify its properties.

#### MATLAB Commands

```matlab
%% Task 5: Bar chart of weekly sales
days   = {'Mon','Tue','Wed','Thu','Fri'};
sales  = [120, 95, 140, 110, 160];

figure(5)
bar(sales, 'FaceColor', [0.3, 0.6, 0.9])
set(gca, 'XTick', 1:5, 'XTickLabel', days)
title('Weekly Sales')
xlabel('Day')
ylabel('Units Sold')
grid on
ylim([0, 180])
```

#### Expected Output

Five bars of varying heights labelled Mon through Fri on the x-axis. Friday
(160 units) is the tallest bar. A grid is visible behind the bars.

#### Analysis Questions

1. What does `ylim([0, 180])` do? What happens if you remove it and the
   tallest bar is 160?
2. Try `bar(sales, 'stacked')`. What does a stacked bar chart require that a
   regular bar chart does not?

---

### Task 6: Histogram

#### Concept

A **histogram** groups continuous data into **bins** and shows how many
observations fall in each bin. It reveals the shape of a distribution (normal,
skewed, bimodal, etc.).

```matlab
histogram(data)                          % auto-determine bins
histogram(data, 20)                      % 20 bins
histogram(data, 'BinWidth', 0.5)         % explicit bin width
histogram(data, 'FaceColor', 'r', 'EdgeColor', 'k')
```

Key differences from a bar chart:
- Bar chart: categorical data (discrete labels)
- Histogram: continuous data (numeric bins)
- Histogram bars are touching (no gaps); bar charts have gaps

#### MATLAB Commands

```matlab
%% Task 6: Histogram of random data
rng(7)
data = randn(1, 500);    % 500 samples from standard normal distribution

figure(6)
histogram(data, 20, 'FaceColor', [0.4, 0.7, 0.4], 'EdgeColor', 'white')
title('Histogram of 500 Normal Samples')
xlabel('Value')
ylabel('Count')
grid on
```

#### Expected Output

A bell-shaped histogram with 20 bins. The peak is near 0. Green bars with
white edges. The distribution is approximately normal (Gaussian shaped).

#### Analysis Questions

1. When would you choose a histogram over a bar chart? Give one concrete
   example from engineering or science.
2. Change the number of bins from 20 to 5, then to 100. Describe how the
   histogram shape changes in each case. What is the trade-off between too
   few bins and too many?

---

### Task 7: Axis Control

#### Concept

MATLAB auto-scales axes based on the data range. You can override this:

| Function | Effect |
|----------|--------|
| `xlim([a, b])` | Set x-axis from a to b |
| `ylim([a, b])` | Set y-axis from a to b |
| `axis([xmin xmax ymin ymax])` | Set both at once |
| `axis equal` | Force equal aspect ratio (1 unit = same length in x and y) |
| `axis tight` | Shrink axes to exactly the data range |
| `axis auto` | Restore automatic scaling |

`axis equal` is important when plotting circles, spirals, or any geometry that
should not appear distorted.

#### MATLAB Commands

```matlab
%% Task 7: Axis control
x = linspace(-2, 2, 300);
y = x.^3 - x;

figure(7)
subplot(1, 2, 1)
plot(x, y, 'b-', 'LineWidth', 2)
title('Default Axes')
xlabel('x'), ylabel('y = x^3 - x')
grid on

subplot(1, 2, 2)
plot(x, y, 'b-', 'LineWidth', 2)
xlim([-2, 2])
ylim([-2, 2])
title('Controlled Axes: [-2,2] x [-2,2]')
xlabel('x'), ylabel('y = x^3 - x')
grid on
```

#### Expected Output

Two side-by-side panels. The left panel uses MATLAB's auto-scaling; the right
panel is constrained to [-2, 2] on both axes. The curve shape looks the same
but the axis tick marks differ.

#### Analysis Questions

1. When would you use `axis equal`? Give an example where not using it would
   visually mislead the viewer.
2. What does `axis tight` do to a plot that has data ranging from 0.001 to
   0.002? Is this always a good idea?

---

### Task 8: Saving Figures

#### Concept

`saveas(figure_handle, 'filename.png')` saves a figure to disk. The file is
created in the **current directory**.

```matlab
saveas(gcf, 'my_plot.png')   % gcf = get current figure
saveas(gcf, 'my_plot.pdf')   % PDF format
saveas(gcf, 'my_plot.eps')   % EPS (vector format)
```

For higher resolution use `print`:
```matlab
print('my_plot', '-dpng', '-r300')   % 300 dpi PNG
print('my_plot', '-dpdf')            % PDF
```

`gcf` returns a handle to the **current** figure (the most recently clicked
or created figure). To be explicit:
```matlab
h = figure(8);
plot(1:10, (1:10).^2)
saveas(h, 'parabola.png')
```

#### MATLAB Commands

```matlab
%% Task 8: Saving a figure
x = linspace(0, 2*pi, 200);

figure(8)
plot(x, sin(x) .* exp(-x/4), 'm-', 'LineWidth', 2)
title('Damped Sine — to be saved')
xlabel('x'), ylabel('y')
grid on

% Save the figure (uncomment to actually save):
% saveas(gcf, 'damped_sine.png')
% print('damped_sine_hires', '-dpng', '-r300')
```

#### Analysis Questions

1. What directory is `saveas(gcf, 'my_plot.png')` saving the file to? How
   would you save it to a specific directory like `../submission/`?
2. What is the difference between PNG and EPS formats? When would you choose
   each for a scientific report?

---

### Task 9: Complete the Exercises

Open `exercises.m` and complete the three exercises. Each produces one figure.

#### Exercise 1: Damped Oscillation

Plot `y = exp(-x) .* cos(4*x)` for `x` from `0` to `3*pi`.

Requirements:
- Red dashed line, `LineWidth = 2`
- Title: `'Damped Oscillation'`
- `xlabel: 'x'`, `ylabel: 'y'`
- Grid on
- Save as `'exercise1_damped.png'`

Hint: `linspace(0, 3*pi, 500)` gives enough resolution to show the oscillations
clearly.

#### Exercise 2: Three Functions on One Plot

On a single figure, for `x` in `linspace(0, 3, 100)`:
- `y1 = x.^2` — blue solid line with circle markers (`'b-o'`)
- `y2 = x.^3` — red dashed line with square markers (`'r--s'`)
- `y3 = sqrt(x)` — green dotted line with triangle markers (`'g:^'`)

Requirements: legend, title `'Three Functions'`, axis labels, grid on.
Save as `'exercise2_three_funcs.png'`.

#### Exercise 3: Monthly Temperature Bar Chart

Data (average monthly temperature in °C):
`[5, 7, 11, 15, 20, 25, 28, 27, 22, 16, 10, 6]`

Requirements:
- x-axis labels: `Jan Feb Mar Apr May Jun Jul Aug Sep Oct Nov Dec`
- Title: `'Average Monthly Temperature'`
- `ylabel: 'Temperature (°C)'`
- Bar colour of your choice
- Grid on
- Save as `'exercise3_monthly_temp.png'`

#### MATLAB Commands

```matlab
% Run exercises
run('exercises.m')
```

#### Expected Terminal Output

```
Generating Exercise 1 figure...
Generating Exercise 2 figure...
Generating Exercise 3 figure...
```

---

## F. Check-off Criteria

- [ ] `plotting_demo.m` runs without errors and all 7 figure windows appear
- [ ] Figure 1: sine wave with correct labels and grid
- [ ] Figure 2: three overlaid trig curves with legend
- [ ] Figure 3: `y = x^2` with red square markers
- [ ] Figure 4: scatter plot with trend line overlay
- [ ] Figure 5: bar chart with day labels
- [ ] Figure 6: histogram with ~bell-curve shape
- [ ] Figure 7: side-by-side subplot comparison
- [ ] `exercises.m` runs without errors
- [ ] Exercise 1 figure: red dashed decaying cosine, properly labelled
- [ ] Exercise 2 figure: three functions, three line styles, legend present
- [ ] Exercise 3 figure: 12 bars with month labels, peak in July/August
- [ ] Analysis questions answered for at least 3 tasks
- [ ] Figure files saved in `submission/` folder

---

## G. What to Submit

| File | Description |
|------|-------------|
| `submission/terminal_output.txt` | `fprintf` output from `exercises.m` |
| `submission/exercise1_damped.png` | Saved figure from Exercise 1 |
| `submission/exercise2_three_funcs.png` | Saved figure from Exercise 2 |
| `submission/exercise3_monthly_temp.png` | Saved figure from Exercise 3 |
| `submission/exercises.m` | Your completed exercise file |
| `submission/analysis_answers.txt` | Written answers to at least 3 analysis questions |

---

## H. Troubleshooting

| Symptom | Likely Cause | Fix |
|---------|--------------|-----|
| Figure window does not appear | Figures may be docked or off-screen | Type `figure` in Command Window; drag from taskbar |
| Second `plot()` replaces the first | Forgot `hold on` | Add `hold on` before the second `plot()` call |
| Bars have no x-axis labels | `set(gca, ...)` was not called | Add `set(gca,'XTick',1:N,'XTickLabel',labels)` after `bar()` |
| `saveas` saves to wrong folder | Current directory is not `starter_code/` | `cd /root/MATLAB_LABS/lab08_plotting_2d/starter_code` first |
| Markers not visible | Too many data points — markers overlap | Reduce to `linspace(..., 20)` for marker plots |
| `hold off` still shows old data | Did not call `close all` between runs | `close all` at the top of each run, or use numbered figures |
| `rng(42)` not recognised | Older MATLAB version | Use `rand('state', 42)` for MATLAB < R2011a |
| Plot is stretched / distorted | Aspect ratio mismatch | Add `axis equal` or resize the figure window manually |

---

*End of Lab 08*
