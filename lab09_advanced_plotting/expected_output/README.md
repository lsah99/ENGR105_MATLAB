# Expected Output — Lab 09: Advanced Plotting

Advanced plotting labs produce figure windows. This folder describes what each
figure should look like. Since figures cannot be diff'd automatically, grading
is done by visual inspection.

## Files in This Folder

| File | Description |
|------|-------------|
| `terminal_output.txt` | `fprintf` text from `exercises.m` |

## Demo Script Figures (`adv_plotting_demo.m`)

### Figure 1 — 2x2 Subplot (sgtitle)

**Layout:** 2 rows × 2 columns, 4 panels total.

| Panel | Content | Line colour |
|-------|---------|-------------|
| Top-left | sin(x), x in [0, 2π] | Blue |
| Top-right | cos(x), x in [0, 2π] | Red |
| Bottom-left | sin²(x), x in [0, 2π] | Green |
| Bottom-right | cos²(x), x in [0, 2π] | Magenta |

- Super-title: "Trigonometric Identities — 2x2 Layout"
- Each panel has individual title, x/y labels, grid

**Visual check:** sin²(x) and cos²(x) should both be non-negative (range 0
to 1). sin(x) and cos(x) range from -1 to 1. The four curves are related:
sin²(x) + cos²(x) = 1 at every point.

---

### Figure 2 — Stem and Stairs

**Left panel (stem):** Discrete damped cosine `h[n] = 0.9^n * cos(2πn/8)`.
- 16 samples (n = 0 to 15)
- Vertical pins (stems) alternating sign due to cosine
- Amplitude envelope decays from 1 toward 0
- Blue, filled circles at tips

**Right panel (stairs):** Step signal `v = [0,1,3,2,4,4,3,5,2,1,0]`
- Red step function with black dot markers at transition points
- Flat top segments between transitions
- Horizontal steps, then vertical jumps

---

### Figure 3 — Pie Chart

- Four slices: North 40%, South 30%, East 20%, West 10%
- East slice is pulled outward (exploded)
- Labels appear next to each slice
- Colour scheme: summer (greens/yellows)
- Percentage values printed next to labels

---

### Figure 4 — Error Bar Plot

- Six groups (A–F) on x-axis
- Group D has highest mean (5.0) with largest error bar (±0.7)
- Group C has smallest error bar (±0.3)
- Line connects group means with filled circle markers
- T-shaped caps visible on each error bar

---

### Figure 5 — 3D Helix

- Blue line tracing a corkscrew path
- x and y oscillate between -1 and 1
- z increases from 0 to 3 (3 full turns in 6π range)
- Viewing angle: az = -40, el = 25
- Three visible axis labels (x, y, z)
- Grid planes visible

---

### Figure 6 — Surface Plot

- Function: `z = sin(sqrt(x^2 + y^2))`, x and y in [-3, 3]
- Concentric ripple pattern — looks like a 2D water wave
- Smooth colouring (no mesh grid lines) due to `shading interp`
- Colour bar on right side maps colour to z-value
- View angle: az = -30, el = 40

---

### Figure 7 — Surface and Contour Comparison

**Left panel (surface):** `peaks()` function shown as a 3D surface.
- Multiple peaks and valleys
- Highest peak is near z = 8 (upper centre region)
- Smooth colouring, colorbar present

**Right panel (contour):** Same data from above (plan view).
- Filled colour bands (not just lines)
- 20 contour levels
- Closely spaced contours indicate steep slopes
- `axis equal` ensures circular features appear circular, not elliptical
- Colorbar maps colour to z-height

---

## Exercise Figures (`exercises.m`)

### `exercise1_subplot.png` — 3-Panel Layout

**Layout:** 1 row × 3 columns.

| Panel | Content |
|-------|---------|
| Left | Bar chart of [10,25,18,30,22]; x-labels A,B,C,D,E; bar D is tallest |
| Centre | Stem plot of sin(n*pi/8) for n=0:16; 17 stems; symmetric oscillation |
| Right | Pie chart [40,30,20,10] with North/South/East/West labels |

- Super-title: "Regional Summary"
- All panels have individual titles or descriptive context

**Visual check:**
- Bar chart: D (value 30) is tallest; C (value 18) is shortest
- Stem: values range from -1 to +1; pattern repeats with period 16
- Pie: North is largest slice (40%)

---

### `exercise2_surface.png` — Surface Plot

- Function: `z = x .* exp(-x^2 - y^2)`, x and y in [-2, 2], 50×50 grid
- Shape: saddle-like — positive ridge for positive x, negative trough for
  negative x; Gaussian decay in both directions
- Maximum z ≈ +0.43 (at approximately x = 0.7, y = 0)
- Minimum z ≈ −0.43 (at approximately x = −0.7, y = 0)
- Smooth colouring (shading interp), colorbar present
- All three axis labels visible

---

### `exercise3_spiral.png` — 3D Expanding Spiral

- Starts at the origin (t = 0)
- Spirals outward as t increases: radius = t, so the spiral gets wider
- z increases linearly (z = t)
- Full range: t from 0 to 10π ≈ 31.4
- Magenta line, LineWidth = 2
- At t = 10π: x and y reach radius ≈ 31.4, z = 31.4
- Looks like a cone-shaped helix when viewed from the side

---

## Checklist for Visual Inspection

- [ ] All figures have a title (or sgtitle for multi-panel)
- [ ] All axes are labelled (x, y, and z for 3D plots)
- [ ] Grid visible on all applicable plots
- [ ] Exercise 1: sgtitle "Regional Summary" present; three distinct panel types
- [ ] Exercise 2: colorbar visible; surface smooth (shading interp applied)
- [ ] Exercise 3: magenta colour; spiral expands outward; z increases with t

## Notes on Saving Figures

To save exercise figures to the `submission/` folder, un-comment (or add) at
the end of each exercise block:

```matlab
saveas(gcf, '../submission/exercise1_subplot.png')
saveas(gcf, '../submission/exercise2_surface.png')
saveas(gcf, '../submission/exercise3_spiral.png')
```

Alternatively, use the higher-resolution `print` command:

```matlab
print('../submission/exercise1_subplot', '-dpng', '-r150')
```
