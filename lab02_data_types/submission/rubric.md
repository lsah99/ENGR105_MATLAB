# Grading Rubric — Lab 02: Data Types in MATLAB

**Total Points: 10**

---

| # | Criterion | Full | Partial | Zero | Points |
|---|-----------|------|---------|------|--------|
| 1 | **Demo script runs** — `data_types_demo.m` executes all 4 sections without error; output matches `demo_output.txt` | 2 | 1 (one section fails or has wrong output) | 0 (not run or crashes) | /2 |
| 2 | **Exercise 1** — all four type-inspector lines correct (value, class, isnumeric) | 2 | 1 (2–3 lines correct) | 0 (blank or wrong) | /2 |
| 3 | **Exercise 2** — full name, sentence, contains check, and uppercase all correct | 2 | 1 (2–3 parts correct) | 0 (blank or all wrong) | /2 |
| 4 | **Exercise 3** — all three logical flags correct for `temperature = 22` | 1 | 0.5 (1–2 flags correct) | 0 (blank) | /1 |
| 5 | **Analysis answers** — all 16 questions answered clearly and correctly | 3 | 2 (11–14 answered) / 1 (6–10 answered) | 0 (fewer than 6) | /3 |
| | **TOTAL** | | | | **/10** |

---

### Specific Grading Notes

**Criterion 1 — Demo Script:**
- Full credit: all four sections produce output matching `demo_output.txt`. Minor whos table formatting differences are acceptable.
- Partial credit: string section fails due to MATLAB < R2016b, but all other sections correct — award 1.5/2 if student documents the version issue.

**Exercise 1 Accepted Answers:**
- Line 1: `v1: value=500, class=int16, isnumeric=1`
- Line 2: `v2: value=3.14, class=double, isnumeric=1`
- Line 3: `v3: value=1, class=logical, isnumeric=0`
- Line 4: `v4: value=Z, class=char, isnumeric=0`
- For v2, accept any format that shows `3.14` (e.g. `%.2f`). Do not accept `3.1400` if the expected format shows `3.14`.
- For v4, the value must be printed as a character `Z`, not as ASCII code `90`.

**Exercise 2 Accepted Answers:**
- Full name must be `Ada Lovelace` (single space between first and last).
- Sentence must be exactly `Ada Lovelace was born in 1815`.
- `contains 'born'` must print `1`.
- Uppercase must be `ADA LOVELACE WAS BORN IN 1815`.
- Common mistake: using `num2str(year)` vs. string conversion — either is acceptable as long as the output matches.

**Exercise 3 Accepted Answers:**
- `is_freezing = 0` for temperature = 22 (correct).
- `is_hot = 0` for temperature = 22 (correct).
- `is_comfortable = 1` for temperature = 22 (correct: 22 > 15 AND 22 < 30).
- Students who hard-code `0`, `0`, `1` without computing the logical expressions receive 0.

**Analysis Questions — Key Correct Answers:**
1. `class(int32(5) + 2.7)` returns `'int32'`. MATLAB preserves the integer type; the double is converted to int32 before addition.
2. `intmax('int32')` = 2147483647 (2^31 - 1). `intmax('uint8')` = 255 (2^8 - 1).
3. `uint8(200) + uint8(100)` = 255 (saturates at maximum uint8 value, not wraps to 44).
4. `single` uses half the memory (4 bytes vs 8 bytes); useful in GPU computing or large arrays where memory is the bottleneck.
5. ASCII value of `'a'` = 97; `'z'` = 122. Manual uppercase: subtract 32 from each letter code: `char(double(c) - 32)`.
6. `'abc' == 'abc'` returns `[1 1 1]` (logical row vector, element-wise). `strcmp` returns a single scalar `1`.
7. `s1(1)` where `s1 = "MATLAB"` returns `"M"` as a `string`, not a `char`. It extracts the first string element.
8. `strcat` strips trailing whitespace from char inputs before concatenating; `[c1, c2]` preserves all whitespace.
9. `&&` short-circuits: if the first operand of `&&` is false, the second is never evaluated. `&` always evaluates both. Matters when the second operand has side effects or could error (e.g., divide by zero).
10. `0 == false` returns `1`; `1 == true` returns `1`. Logical values are stored as 0 and 1 internally, so numeric comparison works.
11. `if x = 5` raises: `error: Parse error ... assignment not allowed in expressions`. Use `==` for comparison.
12. `if n` (where `n = 7`) is valid. MATLAB treats any non-zero scalar as true. The condition evaluates to true.
13. `fprintf` does not add a newline automatically; you must include `\n`. `disp` always appends a newline.
14. `fprintf('%d\n', pi)` prints `3` (truncates to integer). Use `%f` for floating-point output.
15. `fprintf('%.10f\n', 1/3)` prints `0.3333333333`.
16. `fprintf('%d\n', 1, 2, 3)` prints three lines: `1`, `2`, `3`. MATLAB repeats the format string for extra values.

---

### Common Mistakes

1. Using `%d` to print a `double` value — prints truncated integer. Deduct 0.5 per occurrence in exercises.
2. `v4` printed as `90` (ASCII code) instead of `Z` — wrong format specifier. Use `%s` or `%c` for char.
3. Concatenating `string` and `double` directly: `"Ada" + 1815` gives a numeric result, not a sentence. Must convert: `"Ada" + " was born in " + string(1815)` or use `sprintf`.
4. Using `=` instead of `==` for comparison in Exercise 3 — syntax error, deduct 0.5.
5. Hard-coding `0`, `0`, `1` instead of computing logical expressions in Exercise 3 — zero credit for that exercise.

---

### Grader Checklist

- [ ] Both `.m` files submitted with student name and ID in header
- [ ] `data_types_demo.m` runs all four sections
- [ ] Exercise 1 output matches expected format exactly
- [ ] Exercise 2 builds sentence dynamically (not hard-coded)
- [ ] Exercise 3 uses logical expressions (not hard-coded constants)
- [ ] Analysis answers document submitted (16 questions)
- [ ] Screenshot of exercises output included
