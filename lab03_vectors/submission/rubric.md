# Grading Rubric — Lab 03: Vectors in MATLAB

**Total Points: 10**

---

| # | Criterion | Full | Partial | Zero | Points |
|---|-----------|------|---------|------|--------|
| 1 | **Demo script runs** — `vectors_demo.m` executes all 5 sections without error; output matches `demo_output.txt` | 2 | 1 (one section wrong or minor errors) | 0 (not run or crashes) | /2 |
| 2 | **Exercise 1** — all 5 statistics correct with correct labels and formatting | 2 | 1 (3–4 statistics correct) | 0 (blank or all wrong) | /2 |
| 3 | **Exercise 2** — `odds`, `angles`, and `sin_vals` all correct | 2 | 1 (1–2 vectors correct) | 0 (blank) | /2 |
| 4 | **Exercise 3** — element-wise totals, grand total, and discount all correct | 1 | 0.5 (totals correct but wrong grand total) | 0 (blank or all wrong) | /1 |
| 5 | **Analysis answers** — all 20 questions answered clearly | 3 | 2 (14–18 answered) / 1 (8–13 answered) | 0 (fewer than 8) | /3 |
| | **TOTAL** | | | | **/10** |

---

### Specific Grading Notes

**Criterion 1 — Demo Script:**
- Full credit: All 5 sections run and produce output matching `demo_output.txt`. Minor floating-point display differences (last digit) are acceptable.
- Partial credit: One section has an error (e.g., student modified `v` between sections) or one output value differs.
- Zero: Script fails to run, or student submitted `.mlx` live script only without a plain `.m` version.

**Exercise 1 Accepted Values:**
- `Readings: 7` (exact)
- `Min temp: 19.30 C on day 2` (must include "on day 2")
- `Max temp: 28.40 C on day 4` (must include "on day 4")
- `Mean temp: 23.97 C` (accept ±0.01 for rounding)
- `Std dev: 3.12 C` (accept ±0.01; MATLAB default is n-1 sample std)

  Correct mean = (22.5+19.3+25.1+28.4+24.7+21.0+26.8)/7 = 167.8/7 = 23.9714…
  Correct std (sample) = sqrt(var([22.5,19.3,25.1,28.4,24.7,21.0,26.8])) ≈ 3.116

**Exercise 2 Accepted Values:**
- `odds` must be `[1 3 5 7 9 11 13 15 17 19]` — 10 elements.
- `angles` must be `[0 60 120 180 240 300 360]` — 7 elements from `linspace(0,360,7)`.
- `sin_vals` entries: sin(0)=0, sin(60°)=0.8660, sin(120°)=0.8660, sin(180°)≈0, sin(240°)=-0.8660, sin(300°)=-0.8660, sin(360°)≈0.
- Accept `-0.0000` or `0.0000` for sin(360°) due to floating-point imprecision.
- Common mistake: using `1:2:20` which gives `[1 3 5 7 9 11 13 15 17 19]` — check that it is exactly `1:2:19` or any correct expression.
- Common mistake: forgetting `* pi/180` when computing `sin_vals`.

**Exercise 3 Accepted Values:**
- `totals` = `[25.98, 55.00, 35.00, 22.00, 25.20]` (element-wise products)
- `grand_total` = 163.18 (sum of totals)
- `discounted` = 163.18 * 0.90 = 146.862, rounded to `146.86`
- Table format: accept minor spacing differences as long as all 5 rows are present and values are correct.
- Common mistake: computing `prices * 0.90` (applies discount to each price individually) rather than to the grand total. Either interpretation is acceptable as long as student is consistent and the printed result matches.

---

### Analysis Questions — Key Correct Answers

1. `size(v)` returns `[1 7]` (row vector of 1×7). `size(v,1)` returns `1` (number of rows). `size(v,2)` returns `7` (number of columns).
2. Row vs column distinction matters for matrix multiplication: `[1 2 3] * [4 5 6]` fails (inner dimensions mismatch), but `[1 2 3] * [4;5;6]` works (1×3 * 3×1 = 1×1 scalar).
3. `v'` (conjugate transpose) for complex vectors computes the Hermitian transpose: flips and conjugates imaginary parts. `v.'` is the plain transpose without conjugation.
4. `v = []` creates an empty 0×0 double matrix. `numel([])` = 0.
5. `1:0.1:2` produces `floor((2-1)/0.1) + 1 = 10 + 1 = 11` elements.
6. `linspace(1,10,10)` produces `[1 2 3 4 5 6 7 8 9 10]`, identical to `1:10`. They are numerically equivalent for integer endpoints.
7. `5:1` produces an empty vector `[]` because the start > end with default step +1.
8. `100:-10:50` produces `[100 90 80 70 60 50]`.
9. When you assign to an index beyond the current length, MATLAB automatically extends the vector and fills the gap with zeros.
10. `v(0)` raises: `error: Index (0): subscripts must be either integers 1 to N or logicals`. MATLAB is 1-based; 0 is not a valid index.
11. `v(2:3:end)` extracts every third element starting from the second (indices 2, 5, 8, ...).
12. `v([5 3 1])` where `v = [10 20 30 40 50]` returns `[50 30 10]`. It reindexes the vector using the given index list, effectively selecting and reordering elements.
13. `[1 2 3] * [4 5 6]` gives: `error: Nonconformant arguments (op1 is 1x3, op2 is 1x3)`. Must use `.*` for element-wise multiplication.
14. `v ./ v` returns all ones (a vector of 1s). If any element is zero, that element becomes `NaN` (0/0 is Not-a-Number in IEEE 754).
15. Sum of squares: `sum(v .^ 2)` or equivalently `v * v'` (row times column = dot product).
16. `2 .^ v` performs element-wise 2^v_i for each element. `2 ^ v` attempts matrix exponentiation and raises an error for a non-square matrix (a row vector is 1×n, not square).
17. `min(v)` returns only the minimum value (scalar). `[m,i] = min(v)` returns both the value and its index. You need the index when you want to know which measurement was smallest, not just what the value was.
18. `std(v, 1)` computes population standard deviation (divides by n). `std(v)` or `std(v, 0)` computes sample standard deviation (divides by n-1).
19. `find(v == min(v))` returns all indices where `v` equals its minimum value. In plain English: "find all positions in `v` that hold the minimum value."
20. `min(v)` returns the first occurrence index when there are ties. So for `v = [3 1 4 1 5]`, `min(v)` returns index 2 (first `1`), not index 4 (second `1`).

---

### Common Mistakes

1. Using `*` instead of `.*` for element-wise multiplication — results in a matrix multiply error. Deduct 0.5 per occurrence in exercises.
2. 0-based indexing: writing `v(0)` thinking it accesses the first element — produces an error.
3. Forgetting `pi/180` conversion for `sin` in Exercise 2 — produces entirely wrong sin values.
4. Using `length(temps)` to get number of readings (correct for 1D vectors) vs `numel(temps)` — both are acceptable.
5. Hard-coding day indices (typing `2` and `4` directly) instead of computing with `[~, min_day] = min(temps)` — deduct 0.5 for the indexing part.
6. `std` giving wrong result because student used population formula manually — check that built-in `std` (n-1 denominator) is used.

---

### Grader Checklist

- [ ] Both `.m` files submitted with student name and ID in header
- [ ] `vectors_demo.m` runs all five sections
- [ ] Exercise 1 uses `[~, idx] = min/max()` to find day indices dynamically
- [ ] Exercise 2 uses colon operator for `odds` and `linspace` for `angles`
- [ ] Exercise 3 uses `.*` for element-wise multiplication (not a loop)
- [ ] Analysis answers document submitted (20 questions)
- [ ] Screenshot of exercises output included
