---
marp: true
theme: default
paginate: true
backgroundColor: #ffffff
---

# Week 9: Advanced Plotting

**MATLAB Programming — Lab 09**

Subplots, 3D plots, surface plots, specialized charts, and colormaps

---

## Agenda

1. `subplot` — multi-panel figures
2. `subplot` index numbering
3. `stem` — discrete sequences
4. `stairs` — step functions
5. `pie` — proportions
6. `errorbar` — uncertainty visualization
7. `plot3` — 3D line plots
8. `meshgrid` — creating 2D grids
9. `surf` — surface plots
10. `contourf` — contour plots
11. `surf` vs `contourf` — side by side
12. Colormaps
13. `view()` — camera angle
14. Common mistakes
15. Quick reference
16. Exercises overview
17. Key takeaways

---

## subplot — Multi-Panel Figures

`subplot(rows, cols, panel_index)` divides one figure into a grid of panels.

```matlab
x = linspace(0, 2*pi, 200);

figure(1)
subplot(2, 2, 1)                    % 2 rows x 2 cols, panel 1
plot(x, sin(x), 'b'); title('sin(x)')

subplot(2, 2, 2)                    % panel 2
plot(x, cos(x), 'r'); title('cos(x)')

subplot(2, 2, 3)                    % panel 3
plot(x, sin(2*x), 'g'); title('sin(2x)')

subplot(2, 2, 4)                    % panel 4
plot(x, cos(2*x), 'm'); title('cos(2x)')

sgtitle('Trig Functions')           % overall figure title
```

Each `subplot(...)` call makes that panel the **active axes** — all subsequent plot commands go into that panel until the next `subplot(...)` call.

---

## subplot Index Numbering

Panels fill **left-to-right, then top-to-bottom** (reading order):

```
subplot(2, 3, N)  — 2 rows, 3 columns:

+-------+-------+-------+
|   1   |   2   |   3   |   <- row 1
+-------+-------+-------+
|   4   |   5   |   6   |   <- row 2
+-------+-------+-------+
```

**Common layouts:**

| Call | Layout |
|------|--------|
| `subplot(1, 2, N)` | 2 panels side by side |
| `subplot(2, 1, N)` | 2 panels stacked vertically |
| `subplot(2, 3, N)` | 6 panels (2 rows, 3 columns) |
| `subplot(3, 3, N)` | 9 panels (3 x 3 grid) |

**`sgtitle`** (R2018b+) adds a single title above all panels. Individual panels still use `title(...)`.

---

## Stem Plot — Discrete Sequences

`stem` draws a vertical line (stem) from the x-axis to each data point. It is the standard way to plot **discrete-time** or **sampled** data.

```matlab
n = 0:20;
y = 0.85.^n .* cos(2*pi*0.1*n);   % damped discrete cosine

figure(2)
stem(n, y, 'filled')
title('Damped Discrete Cosine')
xlabel('Sample index n')
ylabel('Amplitude')
grid on
```

**Use `stem` when:**
- The x-axis represents **integer sample indices** (n = 0, 1, 2, ...)
- Data is inherently **discrete** (not a sampled continuous curve)
- Typical in digital signal processing and discrete mathematics

**`'filled'`** fills the circle markers at the tip of each stem. Without it, markers are hollow.

---

## Stairs Plot — Step Functions

`stairs` draws a piecewise-constant (step) function — the value holds constant until the next data point.

```matlab
x     = 0:8;
steps = [3, 1, 4, 1, 5, 9, 2, 6, 5];

figure(3)
stairs(x, steps, 'b-', 'LineWidth', 2)
title('Staircase Plot')
xlabel('x')
ylabel('y')
grid on
```

**Use `stairs` when:**
- Showing **control signals** (e.g., a step-response experiment)
- Plotting **quantized** or **rounded** data
- Displaying a **histogram-like** view of discrete data where you want to show that each value is exactly constant between steps

**Contrast with `plot`:** `plot(x, steps)` would draw diagonal lines between points, falsely implying gradual change between steps.

---

## Pie Chart

```matlab
shares  = [35, 25, 20, 15, 5];
labels  = {'Product A', 'Product B', 'Product C', 'Product D', 'Other'};
explode = [0, 0, 0.1, 0, 0];   % offset the third slice outward

figure(4)
pie(shares, explode, labels)
title('Market Share (%)')
```

**Notes:**
- `pie` automatically normalizes values to 100% — they do not need to sum to 100
- `explode` vector: `0` = no offset, `0.1` = pull slice out by 10% of the radius
- Slices are drawn counter-clockwise starting from the positive x-axis

**When to use pie charts:**
- Showing **parts of a whole** where proportional size matters
- Limit to 5–7 slices — too many makes it unreadable
- If differences between slices are small, a bar chart communicates more accurately

---

## Error Bar Plot

`errorbar` overlays uncertainty bars on a line or point plot. Essential for experimental data.

```matlab
x     = 1:5;
means = [2.1, 3.4, 2.8, 4.2, 3.9];
stds  = [0.3, 0.5, 0.4, 0.6, 0.2];

figure(5)
errorbar(x, means, stds, 'ko-', ...
         'LineWidth',       1.5,   ...
         'MarkerSize',      8,     ...
         'MarkerFaceColor', 'red')
title('Mean +/- Standard Deviation')
xlabel('Group')
ylabel('Measurement')
grid on
```

**Syntax:** `errorbar(x, y, err)` — symmetric bars of +/- `err`

For **asymmetric** bars: `errorbar(x, y, neg_err, pos_err)`

The error bars represent whatever uncertainty you have: standard deviation, standard error, or confidence interval. Always identify which in the caption or legend.

---

## 3D Line Plot: plot3

`plot3` is the 3D version of `plot` — it takes three vectors: x, y, z.

```matlab
t = linspace(0, 6*pi, 300);
x = sin(t);
y = cos(t);
z = t;          % helix rises along z

figure(6)
plot3(x, y, z, 'b-', 'LineWidth', 2)
xlabel('x')
ylabel('y')
zlabel('z')
title('3D Helix')
grid on
view(45, 30)    % azimuth = 45 deg, elevation = 30 deg
```

**`view(azimuth, elevation)`** sets the camera angle:
- **Azimuth**: rotation around the vertical axis (degrees)
- **Elevation**: angle above the horizontal plane (degrees)

You can also click and drag the figure window to rotate interactively.

---

## meshgrid — Creating 2D Grids

To evaluate `z = f(x, y)` at every point on a 2D grid, you need matrix versions of x and y. `meshgrid` creates them.

```matlab
% meshgrid(xvec, yvec) returns two matrices
[X, Y] = meshgrid(-3:0.1:3,  -3:0.1:3);

% X: every row is the row vector  -3, -2.9, ..., 3
% Y: every column is the column vector -3, -2.9, ..., 3
% So X(i,j) = x-coordinate and Y(i,j) = y-coordinate of point (i,j)

% Now compute Z at every grid point using element-wise operations
Z = sin(sqrt(X.^2 + Y.^2));
```

**Why it is necessary:**
- `surf`, `contour`, `mesh` require matrix inputs, not scalar loops
- `meshgrid` lets you vectorize the entire grid computation in one line
- Use `.^`, `.*`, `./` for all element-wise operations on X and Y

**Size check:** if `xvec` has 61 elements and `yvec` has 61 elements, then `X`, `Y`, and `Z` are each 61 x 61 matrices.

---

## Surface Plot: surf

```matlab
[X, Y] = meshgrid(-3:0.1:3,  -3:0.1:3);
Z = sin(sqrt(X.^2 + Y.^2));

figure(7)
surf(X, Y, Z)
colorbar
shading interp          % smooth color — no grid lines on surface
title('z = sin(sqrt(x^2 + y^2))')
xlabel('x');  ylabel('y');  zlabel('z')
view(45, 30)
```

**`shading` options:**

| Option | Effect |
|--------|--------|
| `shading faceted` | Default — flat color per face with black grid lines |
| `shading flat` | Flat color per face, no grid lines |
| `shading interp` | Smooth color interpolation across each face |

**`colorbar`** adds a color scale legend showing what colors map to which z-values.

---

## Contour Plot: contourf

```matlab
[X, Y] = meshgrid(-3:0.1:3,  -3:0.1:3);
Z = sin(sqrt(X.^2 + Y.^2));

figure(8)
contourf(X, Y, Z, 15)   % filled contour with 15 levels
colorbar
title('Contour: top-down view of surface')
xlabel('x');  ylabel('y')
```

**What contours show:**
- Each contour line = a curve of **equal z-value** (like a topographic map)
- Closely spaced contours = steep slope in that region
- Widely spaced contours = gentle slope

**`contourf` vs `contour`:**
- `contourf` — **filled** between contour levels with color
- `contour` — lines only, no fill
- `contour3` — draws contours in 3D space

Pass a vector to specify exact levels: `contourf(X, Y, Z, -1:0.25:1)`

---

## surf vs contourf — Same Data, Different Views

**`surf`** — 3D perspective view:
- Shows the **shape** of the surface (peaks, valleys, ridges)
- Intuitive — matches physical intuition of a landscape
- Can be hard to read exact values at a given (x, y) point

**`contourf`** — 2D top-down view:
- Shows **equal-value curves** (like a topographic map)
- Easier to read exact locations of features
- Better for identifying saddle points, ridges, and basins

**Best practice — show both side by side:**
```matlab
subplot(1, 2, 1)
surf(X, Y, Z);     shading interp;  title('Surface (3D)')
xlabel('x'); ylabel('y'); zlabel('z')

subplot(1, 2, 2)
contourf(X, Y, Z, 20);  colorbar;  title('Contour (top-down)')
xlabel('x'); ylabel('y')

sgtitle('Two Views of the Same Data')
```

---

## Colormaps

A colormap maps z-values (or data values) to colors. Apply with `colormap(name)`.

```matlab
colormap(jet)      % rainbow: blue -> cyan -> green -> yellow -> red
colormap(hot)      % black -> red -> yellow -> white
colormap(cool)     % cyan -> magenta
colormap(gray)     % grayscale
colormap(parula)   % MATLAB default: perceptually uniform blue-yellow
colormap(hsv)      % full hue cycle
colormap(winter)   % blue to green
```

**Perceptual uniformity matters:**
- `jet` is visually appealing but misleading — the green-yellow transition appears larger than it is
- `parula` encodes equal data steps as equal perceived color steps
- For grayscale printing: use `gray` or `parula`

**Reverse a colormap:**
```matlab
colormap(flipud(hot))   % hot colormap reversed
```

Apply different colormaps to individual subplots by calling `colormap` while that subplot is the active axes.

---

## view() — Camera Angle

`view(azimuth, elevation)` sets the viewpoint for 3D plots.

```matlab
view(45,  30)   % standard 3D perspective
view(0,   90)   % top-down (same as looking at a contour)
view(0,    0)   % front view (looking along y-axis)
view(90,   0)   % side view (looking along x-axis)
view(3)         % MATLAB default 3D perspective (-37.5 deg, 30 deg)
view(2)         % default 2D view (0 deg, 90 deg)
```

**Common view presets:**

| Description | Azimuth | Elevation |
|-------------|---------|-----------|
| Standard 3D | 45 | 30 |
| Top-down | 0 | 90 |
| Front (xz-plane) | 0 | 0 |
| Side (yz-plane) | 90 | 0 |

After generating a 3D plot, you can **click and drag** the figure window to rotate interactively and then use `view` to record the exact angle you want to reproduce.

---

## mesh and meshc

`mesh` draws a wireframe surface (no solid fill). `meshc` adds contour lines below it.

```matlab
[X, Y] = meshgrid(-3:0.15:3, -3:0.15:3);
Z = peaks(X, Y);   % built-in demo function with hills and valleys

figure(9)
subplot(1, 2, 1)
mesh(X, Y, Z)
title('mesh: wireframe')
xlabel('x'); ylabel('y'); zlabel('z')
colorbar;  view(45, 30)

subplot(1, 2, 2)
meshc(X, Y, Z)
title('meshc: wireframe + contours')
xlabel('x'); ylabel('y'); zlabel('z')
colorbar;  view(45, 30)

sgtitle('mesh vs meshc')
```

**`mesh` vs `surf`:**
- `mesh` — colored wireframe, faces are transparent
- `surf` — colored solid faces
- Use `mesh` when you want to see through the surface

---

## 3D Scatter: scatter3

The 3D equivalent of `scatter` — plots individual points in 3D space.

```matlab
rng(42)
n  = 100;
x  = randn(1, n);
y  = randn(1, n);
z  = x.^2 + y.^2 + 0.5*randn(1, n);  % paraboloid + noise

figure(10)
scatter3(x, y, z, 50, z, 'filled')   % color by z-value
colorbar
xlabel('x');  ylabel('y');  zlabel('z')
title('3D Scatter: z = x^2 + y^2 + noise')
grid on
view(35, 25)
```

**`scatter3(x, y, z, sz, c)`:**
- `sz` — marker size (scalar or per-point vector)
- `c` — color data (scalar = uniform color, vector = color-mapped per point)

Coloring points by a fourth variable (here: z itself) effectively shows **four dimensions** on one plot.

---

## fill and fill3 — Filled Polygons

`fill` fills a 2D polygon; `fill3` fills a polygon in 3D space.

```matlab
% Draw a filled triangle
figure(11)
subplot(1, 2, 1)
x_tri = [0, 1, 0.5, 0];
y_tri = [0, 0, 1,   0];
fill(x_tri, y_tri, 'cyan', 'EdgeColor', 'black', 'LineWidth', 2)
title('fill: 2D polygon')
axis equal;  grid on

% Draw a filled 3D polygon (a tilted plane)
subplot(1, 2, 2)
xv = [0, 1, 1, 0];
yv = [0, 0, 1, 1];
zv = [0, 1, 2, 1];
fill3(xv, yv, zv, 'magenta', 'FaceAlpha', 0.5)
xlabel('x'); ylabel('y'); zlabel('z')
title('fill3: 3D polygon')
grid on;  view(30, 20)
```

**`'FaceAlpha', 0.5`** makes the face semi-transparent (0 = invisible, 1 = opaque). Useful for overlapping surfaces.

---

## Animating Plots — comet and drawnow

MATLAB can animate plots in a figure window. Two approaches:

**`comet` — simple animated trace:**
```matlab
t = linspace(0, 4*pi, 500);
figure(12)
comet(cos(t), sin(t))   % traces the path like a comet
```

**Manual animation with `drawnow`:**
```matlab
figure(13)
x = linspace(0, 2*pi, 200);
h = plot(x, sin(x), 'b-', 'LineWidth', 2);  % get line handle
xlabel('x'); ylabel('sin(x+phi)'); grid on

for phi = linspace(0, 2*pi, 60)
    set(h, 'YData', sin(x + phi))   % update y-data without replotting
    title(sprintf('Phase = %.2f rad', phi))
    drawnow                          % flush graphics buffer
    pause(0.03)
end
```

**`drawnow`** forces MATLAB to render the current state of the figure immediately. Without it, the loop completes before any frame is shown.

---

## Exporting Figures Programmatically

Control the exact output size and resolution for reports and papers:

```matlab
% Set figure size explicitly before saving
fig = figure(14);
set(fig, 'Units', 'inches', 'Position', [1, 1, 6, 4])

% Plot something
x = linspace(0, 2*pi, 200);
plot(x, sin(x), 'b-', 'LineWidth', 2)
title('Sine Wave');  xlabel('x');  ylabel('sin(x)');  grid on

% Save at 300 DPI (print-quality)
print(fig, 'sine_300dpi', '-dpng', '-r300')

% Save as vector PDF (best for LaTeX / papers)
print(fig, 'sine_vector', '-dpdf')

% Save as SVG (scalable, good for web)
print(fig, 'sine_web', '-dsvg')
```

**Resolution guide:**
| Use | Format | DPI |
|-----|--------|-----|
| Web / slides | PNG | 96–150 |
| Print | PNG | 300 |
| Paper / LaTeX | PDF or EPS | vector |

---

## Common Mistakes

**1. Wrong subplot index (off-by-one or exceeding grid size)**
```matlab
subplot(2, 2, 5)   % ERROR — only 4 panels exist in a 2x2 grid
```

**2. `sgtitle` not available before MATLAB R2018b**
```matlab
% For older MATLAB, use annotation or a super-title workaround
```

**3. Forgetting `meshgrid` before `surf`**
```matlab
x = -3:0.1:3;
surf(x, x, sin(x))   % ERROR: surf needs matrices, not vectors
% Fix:
[X, Y] = meshgrid(x, x);
surf(X, Y, sin(sqrt(X.^2 + Y.^2)))
```

**4. `view` argument order confusion**
```matlab
view(elevation, azimuth)   % WRONG
view(azimuth, elevation)   % correct: azimuth first, then elevation
```

**5. Applying `shading interp` to non-surface plots**
Use `shading interp` only with `surf` or `mesh` on regular grids from `meshgrid`.

---

## Quick Reference

```matlab
% Multi-panel
subplot(rows, cols, idx)
sgtitle('Overall title')              % R2018b+

% Specialized 2D charts
stem(n, y, 'filled')                  % discrete sequences
stairs(x, y)                          % step functions
pie(values, explode, labels)          % proportions
errorbar(x, y, err)                   % mean +/- uncertainty

% 3D
plot3(x, y, z)                        % 3D line
view(azimuth, elevation)              % camera angle

% Surface from grid
[X, Y] = meshgrid(xvec, yvec);
Z = f(X, Y);                          % element-wise function
surf(X, Y, Z);  shading interp;  colorbar
contourf(X, Y, Z, N)                  % filled contour, N levels

% Colormaps
colormap(parula)                      % recommended default
colormap(jet)                         % rainbow
colormap(gray)                        % grayscale
```

---

## Exercises Overview

**Exercise 1 — Three-Panel Subplot**
- Create a `1 x 3` subplot figure with `sgtitle('Week 9 Charts')`
- Panel 1: bar chart of 5 values with custom x-tick labels
- Panel 2: stem plot of 15 discrete samples
- Panel 3: pie chart of 4 categories with labels
- Each panel must have its own `title` and appropriate axis labels

**Exercise 2 — Surface Plot**
- Define `z = x .* exp(-x.^2 - y.^2)` on the grid `[-3, 3] x [-3, 3]`
- Use `meshgrid` with step `0.1`
- Plot with `surf`, apply `shading interp`, add `colorbar`
- Apply colormap `parula`; add title and axis labels

**Exercise 3 — 3D Expanding Spiral**
- Define `t = linspace(0, 4*pi, 400)`
- Compute `x = t.*cos(t)`, `y = t.*sin(t)`, `z = t`
- Plot with `plot3`, `LineWidth` 2
- Add xlabel, ylabel, zlabel, `grid on`, and set `view(40, 25)`

---

## Key Takeaways

**Multi-panel figures with `subplot`:**
- Index fills left-to-right, top-to-bottom
- Each `subplot(...)` call activates a new panel
- `sgtitle` adds one title above the whole figure (R2018b+)

**Specialized 2D charts:**
- `stem` for discrete sequences, `stairs` for step functions
- `pie` for proportions, `errorbar` for uncertainty
- Choose the chart that honestly represents the data's nature

**3D plotting workflow:**
1. `meshgrid` to create X, Y grid matrices
2. Compute Z element-wise using `.^` and `.*`
3. `surf(X, Y, Z)` then `shading interp` and `colorbar`
4. `view(az, el)` to set the camera angle
5. Use `contourf` for the top-down view of the same surface

**Colormaps:** prefer `parula` for accuracy. Avoid `jet` in publications.

---

## End of Week 9

**Coming up — Week 10: Strings and File I/O**

Reading and writing text files, parsing data, `fprintf`, `fscanf`, and string manipulation.

Questions? Office hours or post on the course forum.
