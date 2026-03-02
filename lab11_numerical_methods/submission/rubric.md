# Lab 11: Numerical Methods — Grading Rubric

**Total Points: 10**

---

## Rubric Table

| # | Criterion | Points | Notes |
|---|---|---|---|
| 1 | **Demo Script Runs** | 1 | `numerical_demo.m` runs without errors; all 6 figures generated |
| 2 | **Exercise 1: Three Roots** | 3 | All three roots found with `fzero`; each verified with `f(root) ≈ 0` |
| 3 | **Exercise 2: Integration** | 3 | Both `trapz` and `integral` computed; results match exact within tolerance |
| 4 | **Exercise 3: ODE Solution** | 2 | ODE solved with `ode45`; figure plotted with labels; `y(5)` printed |
| 5 | **Analysis Questions** | 1 | Written answers to at least two analysis questions |

---

## Detailed Criteria

### Criterion 1 — Demo Script (1 point)

- Full credit: All 6 sections execute without errors. All 6 figures are generated. Console output closely matches `expected_output/demo_output.txt`.
- Partial credit (0.5): Script runs but one or two sections produce minor errors or incorrect output.
- No credit: Script crashes in Section 1 or 2.

### Criterion 2 — Exercise 1: Three Roots (3 points)

One point per root found correctly.

- Full credit per root (1 point each): Root found with `fzero`. Root printed. `f(root)` verified and shown to be `≈ 0` (within 1e-10).
- Partial credit (0.5 per root): Root found but not verified, or residual not printed.
- No credit: Roots hardcoded without calling `fzero`.

**Acceptable approaches:**
- Three separate `fzero` calls with starting points near 1, 2, 3.
- A loop over starting guesses `[0.5, 1.5, 2.5]` calling `fzero` for each.
- Using `roots([1, -6, 11, -6])` is acceptable as a check but `fzero` must also be used for at least one root.

**Grader notes:**
- The exact roots are integers (1, 2, 3). Verify `f(root) = 0` exactly.
- If a student finds the same root twice (e.g., root ≈ 1.0 twice), deduct 1 point.
- A visual plot is expected but not required for full credit.

### Criterion 3 — Exercise 2: Integration (3 points)

- `trapz` result (1 point): Uses `linspace(0, 5, 100)` or equivalent. Result within 0.01 of exact.
- `integral` result (1 point): Uses function handle and `integral(f, 0, 5)`. Result within 1e-6 of exact.
- Formatted output (1 point): Prints a single formatted line showing both numerical results and the exact value, matching the required format.

**Exact value:** The integral `∫_0^5 x^2 * exp(-x) dx` can be computed analytically as:
- `2 - exp(-5)*(52 + 5 + 0.5*0) = 2 - 37*exp(-5)` ... (by integration by parts)
- Numerically: `1.99630...`

Accept any value between `1.990` and `2.005` for `trapz` with `n=100`.
Accept any value between `1.9963` and `1.9964` for `integral`.

**Grader notes:**
- Deduct 0.5 if student uses `n=100` points but on `[0, 100]` instead of `[0, 5]`.
- Deduct 0.5 if the exact value printed is hardcoded incorrectly (e.g., `2.0` instead of `1.9963`).

### Criterion 4 — Exercise 3: ODE (2 points)

- ODE solved (1 point): `ode45` called with correct `odefun = @(t,y) t*sin(y)`, `y0 = 1`, `tspan = [0, 5]`. No errors.
- Output complete (1 point): Figure generated with labeled x-axis, y-axis, and title. `y(5)` printed to console.

**Accepted y(5) range:** Since this ODE has no closed-form solution, accept any value between `1.5` and `2.5`. The "varies" note in the expected output file acknowledges this. A typical result is approximately `y(5) ≈ 2.10` to `2.20` depending on the MATLAB version's ODE45 defaults.

**Grader notes:**
- Deduct 0.5 if figure has no axis labels.
- Deduct 0.5 if `y(5)` is not printed (figure only).
- Do NOT deduct for the exact numerical value of `y(5)` as long as `ode45` was called correctly.

### Criterion 5 — Analysis Questions (1 point)

Students must answer at least two of the following:

1. (Task 2) Why must `[a,b]` satisfy `f(a)*f(b) < 0`?
   - Expected: The Intermediate Value Theorem guarantees a root if the function changes sign over a continuous interval.

2. (Task 3) Why is central difference more accurate than forward difference for the same `h`?
   - Expected: Taylor expansion shows forward difference error is `O(h)` while central difference error is `O(h^2)`. The first-order terms cancel in the central difference formula.

3. (Task 6) What does the "45" in `ode45` refer to?
   - Expected: It uses 4th and 5th order Runge-Kutta formulas simultaneously (RK4 and RK5). The difference between the two estimates controls the adaptive step size.

- Full credit (1): Two or more questions answered correctly.
- Partial credit (0.5): Only one question answered, or answers are partially correct.
- No credit (0): No written answers.

---

## Numerical Tolerance Policy

Since this is a numerical methods lab, results are accepted within tolerance:

| Computation | Acceptable tolerance |
|---|---|
| Root finding (Exercise 1) | Within 1e-6 of exact |
| Integration (Exercise 2) | trapz within 0.01; integral within 1e-4 |
| ODE final value (Exercise 3) | Within 0.5 of reference value |
| Bisection demo (Section 2) | Number of iterations may vary by ±1 |
| ode45 step count (Section 6) | May vary by ±20% across MATLAB versions |

---

## Submission Checklist

- [ ] `exercises.m` — completed with all three exercises
- [ ] Written analysis answers (in a `.txt` file or as comments in `exercises.m`)
- [ ] No hardcoded answers — all roots must be computed with `fzero`

Do NOT include:
- `numerical_demo.m` (provided starter file, not modified by student)
- Figure files (`.fig` or `.png`) unless explicitly requested
- The `working/` directory or any auto-generated files

---

## Common Deductions

| Issue | Deduction |
|---|---|
| Root found by `roots()` only, no `fzero` | -1.0 per root |
| Integration bounds wrong (e.g., [0,100]) | -0.5 |
| ODE function signature missing `t` argument | -0.5 |
| Figure has no axis labels | -0.5 |
| Same root found twice in Exercise 1 | -1.0 |
| Hardcoded result instead of computation | -full criterion score |
