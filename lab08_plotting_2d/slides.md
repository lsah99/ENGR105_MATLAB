---
marp: true
theme: default
paginate: true
backgroundColor: #ffffff
---

# Week 8: 2D Plotting

**MATLAB Programming — Lab 08**

Visualizing data with line plots, scatter plots, bar charts, histograms, and more

---

## Agenda

1. Why visualize data?
2. Basic line plot
3. Multiple lines with `hold on` / `hold off`
4. Color and line style codes
5. Full format string example
6. Scatter plot
7. Bar chart
8. Histogram
9. When to use which chart
10. Axis control
11. Text and annotations
12. Saving figures
13. The `figure()` command
14. Common mistakes
15. Quick reference
16. Exercises overview
17. Key takeaways

---

## Why Visualize?

> "A picture is worth a thousand numbers."

**What visualization reveals that tables cannot:**
- **Trends** — is the data rising, falling, oscillating?
- **Outliers** — one bad data point hidden in 1000 rows
- **Patterns** — periodic behavior, clustering, correlation
- **Distribution shape** — normal, skewed, bimodal?

**MATLAB plotting advantages:**
- Publication-quality output (PDF, PNG, SVG)
- Interactive zoom and pan in the figure window
- Full programmatic control — reproduce exact figures every time
- Hundreds of customization options

The goal of this lab: produce clear, labeled, properly formatted figures that communicate results accurately.

---

## Basic Line Plot

```matlab
x = linspace(0, 2*pi, 100);   % 100 points from 0 to 2*pi
y = sin(x);

figure(1)
plot(x, y)
title('Sine Wave')
xlabel('x (radians)')
ylabel('sin(x)')
grid on
```

**Minimum requirements for every plot:**
- `title` — what is being shown
- `xlabel` / `ylabel` — what each axis represents (include units)
- `grid on` — makes values easier to read

**`linspace(a, b, n)`** generates `n` evenly-spaced points from `a` to `b`. Use at least 100 points for smooth curves.

---

## Multiple Lines: hold on / hold off

```matlab
x = linspace(0, 2*pi, 200);

figure(2)
plot(x, sin(x),   'b-',  'LineWidth', 2)
hold on                              % keep existing plot
plot(x, cos(x),   'r--', 'LineWidth', 2)
plot(x, sin(2*x), 'g:',  'LineWidth', 1.5)
hold off                             % release hold

title('Trig Functions')
xlabel('x (radians)')
ylabel('y')
legend('sin(x)', 'cos(x)', 'sin(2x)', 'Location', 'best')
grid on
```

**`hold on`** — subsequent `plot` calls add to the current axes instead of replacing them.

**`hold off`** — returns to default behavior (next `plot` replaces current content). Always call `hold off` when you are done adding lines.

---

## Color and Line Style Codes

| Color | Code | Line Style | Code | Marker | Code |
|-------|------|-----------|------|--------|------|
| Blue | `b` | Solid | `-` | Circle | `o` |
| Red | `r` | Dashed | `--` | Square | `s` |
| Green | `g` | Dotted | `:` | Triangle up | `^` |
| Black | `k` | Dash-dot | `-.` | Cross | `x` |
| Cyan | `c` | (none) | | Diamond | `d` |
| Magenta | `m` | | | Plus | `+` |
| Yellow | `y` | | | Star | `*` |

**Combine into a format string:** `'ro-'` = red circles connected by solid line

```matlab
plot(x, y, 'ro-')     % red, circles, solid line
plot(x, y, 'k--')     % black dashed
plot(x, y, 'g^:')     % green triangles, dotted
```

The format string order is flexible: color, marker, and line style in any order.

---

## Full Format String Example

```matlab
x = 1:10;
y = x.^2;

figure(3)
plot(x, y, 'ko-', ...
     'MarkerSize',      8,     ...
     'MarkerFaceColor', 'r',   ...
     'LineWidth',       1.5)

title('y = x^2',  'FontSize', 14)
xlabel('x',       'FontSize', 12)
ylabel('y = x^2', 'FontSize', 12)
grid on
```

**Common name-value pairs:**

| Property | Description |
|----------|-------------|
| `'LineWidth'` | Line thickness in points |
| `'MarkerSize'` | Marker size in points |
| `'MarkerFaceColor'` | Fill color of marker |
| `'MarkerEdgeColor'` | Border color of marker |

---

## Scatter Plot

Use `scatter` when x and y are paired data points and you want to look for correlation, not connect them with a line.

```matlab
rng(42)   % fix random seed for reproducibility
x = randn(1, 50);
y = 2*x + randn(1, 50);   % linear relationship + noise

figure(4)
scatter(x, y, 50, 'filled', ...
        'MarkerFaceColor', 'blue', ...
        'MarkerEdgeColor', 'black')
title('Scatter Plot: y = 2x + noise')
xlabel('x')
ylabel('y')
grid on
```

**`scatter(x, y, sz)`** — third argument is marker **area** in points squared.

**`rng(seed)`** — always set the random seed before using `randn` or `rand` so your results are reproducible.

---

## Bar Chart

Use `bar` to compare discrete categories.

```matlab
categories = {'Mon', 'Tue', 'Wed', 'Thu', 'Fri'};
sales = [120, 95, 140, 110, 160];

figure(5)
bar(sales, 'FaceColor', [0.2, 0.6, 0.8])
set(gca, 'XTickLabel', categories)
title('Weekly Sales')
xlabel('Day of Week')
ylabel('Units Sold')
grid on
```

**Notes:**
- `[0.2, 0.6, 0.8]` is an RGB triple in the range 0–1 (not 0–255)
- `gca` = "get current axes" — returns a handle to the active axes object
- `set(gca, 'XTickLabel', ...)` replaces numeric tick labels with text

For grouped bars (multiple series), pass a matrix to `bar` where each row is a group.

---

## Histogram

Use `histogram` to show the distribution of a single variable.

```matlab
rng(0)
data = randn(1, 500);   % 500 standard-normal samples

figure(6)
histogram(data, 20, ...
          'FaceColor', 'green', ...
          'EdgeColor', 'black')
title('Histogram: 500 Normal Samples')
xlabel('Value')
ylabel('Frequency')
grid on
```

**Key options:**

| Option | Description |
|--------|-------------|
| `20` (second arg) | Number of bins |
| `'BinWidth', 0.5` | Fixed bin width instead of bin count |
| `'Normalization', 'probability'` | Y-axis as fraction of total |
| `'Normalization', 'pdf'` | Y-axis as probability density |

---

## When to Use Which Chart

| Chart | Function | Use When |
|-------|----------|----------|
| Line plot | `plot` | Continuous data, trends over time, smooth curves |
| Scatter | `scatter` | Two variables, looking for correlation |
| Bar chart | `bar` | Comparing discrete categories |
| Histogram | `histogram` | Distribution of one continuous variable |
| Stem | `stem` | Discrete sequences (integer-index samples) |
| Pie | `pie` | Parts of a whole (proportions) |
| Error bar | `errorbar` | Mean +/- uncertainty |

**Rule of thumb:**
- Categories on x-axis → `bar`
- Continuous data on x-axis → `plot`
- Two numeric variables, looking for a relationship → `scatter`
- Shape of one variable's distribution → `histogram`

---

## Axis Control

```matlab
xlim([-2, 2])       % set x-axis range
ylim([-3, 3])       % set y-axis range
axis equal          % equal scale on both axes (useful for circles)
axis tight          % fit axes tightly around the data
axis square         % make the axis box square

% Custom tick marks
xticks(0:pi/2:2*pi)
xticklabels({'0', 'pi/2', 'pi', '3pi/2', '2pi'})

yticks(-1:0.5:1)

% Log scale
set(gca, 'YScale', 'log')   % log y-axis
set(gca, 'XScale', 'log')   % log x-axis
```

**`axis equal`** is important for circles, polar coordinates, or any plot where distorting the aspect ratio would be misleading.

**`xticks` / `yticks`** control tick mark positions; `xticklabels` / `yticklabels` set the display text at those positions.

---

## Text and Annotations

```matlab
figure(7)
x = linspace(0, 2*pi, 200);
plot(x, sin(x), 'b-', 'LineWidth', 2)

% Labels with font size
title('Sine Wave', 'FontSize', 16, 'FontWeight', 'bold')
xlabel('x (radians)', 'FontSize', 13)
ylabel('sin(x)',      'FontSize', 13)

% Text at a specific (x,y) location in data coordinates
text(pi, 0.05, 'zero crossing', 'FontSize', 10, 'Color', 'red')

% Vertical and horizontal reference lines
xline(pi, 'r--', 'Label', 'x = pi', 'LabelVerticalAlignment', 'bottom')
yline(0,  'k-',  'LineWidth', 0.5)

grid on
```

**`text(x, y, 'string')`** places text in data coordinates — it moves with the axes when you zoom.

**`xline` / `yline`** (R2018b+) draw vertical / horizontal reference lines across the full axes.

---

## Saving Figures

```matlab
% Save as PNG image (raster, good for web and presentations)
saveas(gcf, 'sine_wave.png')

% Save as PDF (vector, good for papers — scales to any size)
saveas(gcf, 'sine_wave.pdf')

% Save as high-resolution PNG (300 DPI for print)
print('sine_wave', '-dpng', '-r300')

% Save as EPS (vector, for LaTeX documents)
print('sine_wave', '-depsc', '-r600')
```

**`gcf`** = "get current figure" — returns a handle to the currently active figure window.

**Best practices:**
- Always save **after** adding all annotations and labels
- Use PDF or EPS for papers (vector = infinitely scalable)
- Use PNG at 150–300 DPI for slides and web
- Save to a dedicated `figures/` subfolder to keep the project organized

---

## The figure() Command

```matlab
figure(1)           % open or bring to front figure window #1
plot(x, sin(x))

figure(2)           % open a separate figure window #2
plot(x, cos(x))

figure(3)           % another separate window
histogram(data, 20)

% Without figure():
plot(x, sin(x))
plot(x, cos(x))     % REPLACES sin plot in the same window!
```

**When to use `figure(N)`:**
- Use a new number for each distinct figure you want to keep open simultaneously
- In scripts run repeatedly, `figure(N)` reuses the same window (avoids spawning dozens of windows)
- In a loop generating many plots, reuse `figure(1)` unless you need to keep all of them

**`clf`** — clears the current figure without closing the window.
**`close all`** — closes all figure windows.

---

## Line Plot Styles in Depth

Beyond the three-character format string, `plot` accepts many name-value pairs for fine control:

```matlab
x = linspace(0, 2*pi, 200);

figure(8)
plot(x, sin(x), ...
     'Color',           [0.1, 0.4, 0.9], ...  % custom RGB color
     'LineWidth',       2.5,              ...
     'LineStyle',       '--',             ...
     'Marker',          'o',             ...
     'MarkerSize',      5,               ...
     'MarkerIndices',   1:10:200,        ...  % place markers every 10 pts
     'MarkerFaceColor', 'white',         ...
     'MarkerEdgeColor', [0.1, 0.4, 0.9])

title('Customized Sine Wave')
xlabel('x (radians)');  ylabel('sin(x)');  grid on
```

**`'MarkerIndices'`** places markers only at selected indices — avoids cluttering a dense curve with hundreds of markers.

---

## subplot for 2D Plots

You can use `subplot` in Lab 8 too — organizing multiple 2D charts in one figure:

```matlab
figure(9)
x = linspace(0, 2*pi, 200);
data = randn(1, 300);

subplot(2, 2, 1)
plot(x, sin(x)); title('Line Plot'); grid on

subplot(2, 2, 2)
scatter(randn(1,50), randn(1,50), 30, 'filled')
title('Scatter'); grid on

subplot(2, 2, 3)
bar([3,1,4,1,5]); title('Bar Chart'); grid on

subplot(2, 2, 4)
histogram(data, 15); title('Histogram'); grid on

sgtitle('Chart Types Overview')
```

This is useful for lab reports and presentations — show all relevant plots together on one page.

---

## Formatting for Publication

Make figures ready for a paper or report:

```matlab
figure(10)
x = linspace(0, 2*pi, 300);
plot(x, sin(x), 'k-', 'LineWidth', 1.5)
hold on
plot(x, cos(x), 'k--', 'LineWidth', 1.5)
hold off

% Use LaTeX in labels (prefix with dollar signs)
title('Trigonometric Functions', 'Interpreter', 'latex', 'FontSize', 14)
xlabel('$x$ (radians)',          'Interpreter', 'latex', 'FontSize', 12)
ylabel('$f(x)$',                 'Interpreter', 'latex', 'FontSize', 12)
legend({'$\sin(x)$', '$\cos(x)$'}, 'Interpreter', 'latex', ...
       'Location', 'best', 'FontSize', 11)

% Set figure size for journal (inches)
set(gcf, 'Units', 'inches', 'Position', [1, 1, 5, 3.5])

grid on;  box on
```

**`'Interpreter', 'latex'`** renders LaTeX math notation in titles and labels.

---

## Two Y-Axes: yyaxis

When two datasets have very different scales, plot them on separate y-axes in the same figure:

```matlab
figure(11)
x = linspace(0, 2*pi, 200);

yyaxis left
plot(x, sin(x), 'b-', 'LineWidth', 2)
ylabel('sin(x)')

yyaxis right
plot(x, 1000*cos(x), 'r--', 'LineWidth', 2)
ylabel('1000 cos(x)')

xlabel('x (radians)')
title('Dual Y-Axis Plot')
legend('sin(x)', '1000 cos(x)', 'Location', 'best')
grid on
```

**When to use `yyaxis`:**
- Two related variables with very different numeric ranges (e.g., temperature in °C and pressure in Pa)
- Both share the same x-axis (same time, same position)

**Caution:** dual-axis plots can be misleading if the relationship between the two variables is not clear. Use only when the two series are genuinely related.

---

## Polar Plots

```matlab
figure(12)
theta = linspace(0, 2*pi, 300);
rho   = 1 + cos(theta);        % cardioid

polarplot(theta, rho, 'b-', 'LineWidth', 2)
title('Cardioid: r = 1 + cos(\theta)')
```

**Other useful polar-specific functions:**
```matlab
% Polar scatter
polarscatter(theta, rho, 30, 'filled')

% Set r-axis limits
rlim([0, 2.5])

% Custom angle ticks
thetaticks(0:45:315)
thetaticklabels({'0','45','90','135','180','225','270','315'})
```

**When to use polar plots:**
- Data that is naturally circular (angles, directions, bearings)
- Signal patterns with angular dependence (antenna radiation patterns)
- Phase-space plots in physics and engineering

---

## Common Mistakes

**1. Forgetting `hold on` — plot replaces instead of adding**
```matlab
plot(x, sin(x))
plot(x, cos(x))   % WRONG: replaces sin plot
% Fix: add  hold on  between the two plot calls
```

**2. Opening too many figure windows in a loop**
```matlab
for k = 1:100
    figure     % creates 100 separate windows!
end
% Fix: use figure(1) to reuse the same window
```

**3. Using integer RGB colors (must be in 0-1 range)**
```matlab
bar(data, 'FaceColor', [51, 153, 204])   % WRONG (0-255 range)
bar(data, 'FaceColor', [0.2, 0.6, 0.8]) % correct (0-1 range)
```

**4. Forgetting `rng` — random results are not reproducible**
```matlab
% Always set seed before randn/rand in homework or demo code
rng(42)
```

**5. Missing labels — never submit an unlabeled figure**

---

## Quick Reference

```matlab
% Basic plot
figure(N); plot(x, y, 'fmt', 'Property', value)
title('...'); xlabel('...'); ylabel('...'); grid on

% Multiple lines
hold on;  plot(...);  plot(...);  hold off
legend('line1', 'line2', 'Location', 'best')

% Scatter
scatter(x, y, markerSize, 'filled')

% Bar
bar(values); set(gca, 'XTickLabel', {'A','B','C'})

% Histogram
histogram(data, numBins)

% Axis control
xlim([a,b]); ylim([c,d]); axis equal
xticks(vec); xticklabels({'label1','label2',...})

% Annotations
text(x, y, 'string');  xline(val);  yline(val)

% Saving
saveas(gcf, 'file.png');  saveas(gcf, 'file.pdf')
print('file', '-dpng', '-r300')
```

---

## Exercises Overview

**Exercise 1 — Damped Oscillation**
- Plot `y = exp(-x) .* cos(4*x)` for `x` in `[0, 3*pi]`
- Use a red dashed line with `LineWidth` 2
- Add title, axis labels, and `grid on`
- Save as `damped.png`

**Exercise 2 — Three Functions on One Figure**
- Plot `y = x.^2`, `y = x.^3`, and `y = sqrt(x)` for `x` in `[0, 4]`
- All three on the same axes using `hold on` / `hold off`
- Different colors and line styles for each
- Add a legend identifying each curve

**Exercise 3 — Monthly Temperature Bar Chart**
- Create a vector of 12 monthly average temperatures
- Use `bar` with a custom face color
- Label x-axis ticks with month abbreviations (`'Jan'` through `'Dec'`)
- Add title and y-axis label with units

---

## Key Takeaways

**Every figure needs:**
- `title`, `xlabel`, `ylabel` — always, no exceptions
- `grid on` — makes values readable
- `legend` — when more than one line is plotted

**Choosing the right chart:**
- Continuous trend → `plot`
- Correlation between two variables → `scatter`
- Comparing categories → `bar`
- Distribution shape → `histogram`

**Technical reminders:**
- `hold on` before adding lines; `hold off` when done
- `figure(N)` to manage multiple windows
- RGB colors are in the 0–1 range, not 0–255
- Set `rng(seed)` before any random data generation
- Save figures with `saveas` or `print`

**The goal:** figures should communicate clearly without the reader having to ask "what am I looking at?"

---

## End of Week 8

**Coming up — Week 9: Advanced Plotting**

Subplots, stem, stairs, error bars, 3D line plots, surface plots, contours, and colormaps.

Questions? Office hours or post on the course forum.
