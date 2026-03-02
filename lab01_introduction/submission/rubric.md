# Grading Rubric — Lab 01: Introduction to MATLAB

**Total Points: 10**

---

| # | Criterion | Full | Partial | Zero | Points |
|---|-----------|------|---------|------|--------|
| 1 | **Demo script runs** — `intro_demo.m` executes without error, output matches `demo_output.txt` | 3 | 1–2 (minor discrepancies) | 0 (errors or not run) | /3 |
| 2 | **Exercise 1** — sphere volume correct to 4 decimal places | 2 | 1 (formula attempted but wrong) | 0 (blank) | /2 |
| 3 | **Exercise 2** — temperature conversion correct to 2 decimal places | 2 | 1 (attempted) | 0 (blank) | /2 |
| 4 | **Exercise 3** — personal variable assigned and printed with fprintf | 1 | 0.5 (used disp instead of fprintf) | 0 (blank) | /1 |
| 5 | **Analysis answers** — all 8 questions answered clearly | 2 | 1 (half answered) | 0 (missing) | /2 |
| | **TOTAL** | | | | **/10** |

---

### Specific Grading Notes

**Criterion 1 — Demo Script:**
- Full credit (3 pts): Script runs end-to-end with F5, all sections produce correct output, `whos` table present.
- Partial credit (2 pts): Script runs but one section has a minor discrepancy (e.g., different decimal precision due to MATLAB version).
- Partial credit (1 pt): Script runs with errors in one section OR student ran only individual cells, not the full script.
- Zero: Script cannot be run or was not submitted.

**Exercise 1:** Accept `523.5988` ± 0.0001. Common mistake: forgetting `(4/3)` parentheses or using integer `r = 5` in a context that causes integer arithmetic.

**Exercise 2:** Accept `37.78` or `37.7778`. Common mistake: wrong operator precedence — must be `(F-32) * 5/9`, not `F - 32 * 5/9`.

**Exercise 3:** Must use `fprintf`, not just `disp`. Variable must be named `my_age` exactly (deduct 0.5 for `age`, `myAge`, or other variants). Any reasonable positive integer age is accepted.

**Analysis Questions — Acceptable Answers:**
1. Default numeric type: `double` (64-bit floating point). Students should type `class(2+3)` and observe `'double'`.
2. `1/0` returns `Inf` (positive infinity). Not an error — MATLAB follows IEEE 754.
3. `**` does not work in MATLAB; it raises an error. MATLAB uses `^` for exponentiation.
4. `sqrt(-4)` returns `0 + 2i` (complex number). Represents the imaginary unit times 2.
5. Scalar `Size` is `1x1`. A 3-element row vector shows `1x3`.
6. After `clear x`, the `x` row disappears from `whos`.
7. `3x` as a variable name raises `error: unexpected MATLAB expression`.
8. `disp` prints value with default formatting; `fprintf` allows custom format strings. Use `fprintf` when you need specific decimal places or surrounding text.

---

### Common Mistakes

1. Running individual lines with F9 but not the full script — require evidence of F5 run (screenshot).
2. Forgetting semicolons — produces cluttered output. Not penalised unless specifically asked to suppress output.
3. `my_age` named differently (`age`, `myAge`, `MY_AGE`) — deduct 0.5 for wrong variable name.
4. Missing `\n` in `fprintf` calls — output runs together on one line. Deduct 0.5 if exercises output is incorrectly formatted.
5. Submitting `.mlx` live script instead of `.m` plain script — acceptable but note it in comments.
6. Not adding name/student ID to script header — deduct 0.5 from overall total.

---

### Grader Checklist

- [ ] Both `.m` files submitted and named correctly
- [ ] `intro_demo.m` header has student name and ID
- [ ] `exercises.m` header has student name and ID
- [ ] All three exercises produce correct output
- [ ] Analysis answers document submitted
- [ ] Screenshot of exercises output submitted
