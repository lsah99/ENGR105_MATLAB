# Expected Output — Lab 08: 2D Plotting

Plotting labs produce figure windows rather than text output. This folder
contains descriptions of what each plot should look like, along with the
small amount of terminal text the scripts print.

## Files in This Folder

| File | Description |
|------|-------------|
| `terminal_output.txt` | `fprintf` text printed to Command Window by `exercises.m` |

## Demo Script Figures (`plotting_demo.m`)

| Figure | Content | Key Visual Features |
|--------|---------|---------------------|
| Figure 1 | Sine wave, `x` in [0, 2π] | Single blue line, smooth curve, grid visible, axes labelled |
| Figure 2 | sin(x), cos(x), sin(2x) overlaid | Blue solid, red dashed, green dotted; legend box in upper area |
| Figure 3 | `y = x^2` with red square markers | Red line with filled square markers, 20 data points visible |
| Figure 4 | Scatter plot of 50 points + linear fit | Blue filled circles scattered; red diagonal trend line |
| Figure 5 | Bar chart Mon–Fri: [120,95,140,110,160] | Five blue bars, Friday tallest, labels beneath each bar |
| Figure 6 | Histogram, 500 N(0,1) samples, 20 bins | Bell-shaped green bars, peak near 0, edges white |
| Figure 7 | Two-panel subplot: `y = x^3 - x` | Left: auto-scaled; Right: both axes [-2,2] |
| Figure 8 | Damped sine `sin(x)*exp(-x/4)` | Magenta line, amplitude decreasing from left to right |

## Exercise Figures

### `exercise1_damped.png`

- **Function:** `y = exp(-x) .* cos(4*x)`, `x` from 0 to `3*pi`
- **Line:** Red dashed, LineWidth = 2
- **Visual:** Wave starts at amplitude 1 at x = 0, oscillates and decays
  toward zero as x increases. Several complete oscillations visible.
- **Labels:** Title "Damped Oscillation", xlabel "x", ylabel "y"
- **Grid:** Visible

### `exercise2_three_funcs.png`

- **Functions:** `x^2` (blue circles), `x^3` (red squares), `sqrt(x)`
  (green triangles), for `x` in [0, 3]
- **Visual:** All three curves start near origin. `sqrt(x)` rises steeply
  then flattens. `x^2` rises moderately. `x^3` rises most steeply for x > 1.
  At x = 3: sqrt(3)≈1.73, 3^2=9, 3^3=27 — clearly diverging.
- **Markers:** Visible on each line (circles, squares, triangles respectively)
- **Labels:** Title "Three Functions", axes labelled, legend present
- **Grid:** Visible

### `exercise3_monthly_temp.png`

- **Data:** [5, 7, 11, 15, 20, 25, 28, 27, 22, 16, 10, 6] (°C)
- **Visual:** 12 bars. Bars rise from January, peak in July (28°C), and
  descend back to December. Clearly a summer-peak seasonal pattern.
- **X-axis:** Jan through Dec labels, one per bar
- **Labels:** Title "Average Monthly Temperature", ylabel "Temperature (deg C)"
- **Grid:** Visible

## Checklist for Visual Inspection

- [ ] All figures have a title
- [ ] Both axes are labelled (x and y)
- [ ] Grid lines are visible
- [ ] Legend present where multiple lines are plotted (Figures 2 and 4, Exercise 2)
- [ ] Colours and line styles match specification
- [ ] Exercise 1: red dashed line (not solid, not another colour)
- [ ] Exercise 2: three distinct line styles; markers visible
- [ ] Exercise 3: 12 bars with month abbreviation labels on x-axis

## Notes on Automated Grading

Since figures cannot be diff'd automatically, grading is done visually. Your
figures will be opened by the grader and compared against the descriptions
above. Make sure:

1. The `saveas` or `print` command at the end of each exercise block is
   **un-commented** so that PNG files are actually created on disk.
2. PNG files are saved to the `submission/` folder, not the `starter_code/`
   folder. Adjust the path in `saveas`:
   ```matlab
   saveas(gcf, '../submission/exercise1_damped.png')
   ```
3. The title text matches exactly (the grader checks the figure title property).
