# Lab 10: Strings and File I/O — Grading Rubric

**Total Points: 10**

---

## Rubric Table

| # | Criterion | Points | Notes |
|---|---|---|---|
| 1 | **Demo Script Runs** | 1 | `strings_demo.m` executes without errors from Task 1 through Task 6 |
| 2 | **Exercise 1: Vowel Counter** | 2 | Function correctly implemented; all three test cases pass |
| 3 | **Exercise 2: Temperature CSV** | 3 | File created correctly, read back successfully, correct city identified |
| 4 | **Exercise 3: Multiplication Table** | 2 | File written with correct values and tab separators, read back and displayed |
| 5 | **Analysis Questions** | 2 | Written answers to at least three analysis questions (Tasks 2, 3, and 6) |

---

## Detailed Criteria

### Criterion 1 — Demo Script (1 point)

- Full credit: Script runs end-to-end without errors. All 6 sections complete. Output closely matches `expected_output/demo_output.txt`.
- Partial credit (0.5): Script runs with minor discrepancies in output formatting but all functions are used correctly.
- No credit: Script fails with an error before completing.

### Criterion 2 — Exercise 1: Vowel Counter (2 points)

- Full credit (2): `count_vowels` is implemented as a local function. All three test cases return the correct count. Case-insensitive handling is implemented (not just checking lowercase).
- Partial credit (1): Function exists and handles at least two test cases correctly, but misses uppercase vowels or has an off-by-one error.
- No credit (0): Function stub is empty or function is not defined.

**Grader notes:**
- Acceptable implementations: `for` loop checking each character, `ismember` with lowercase conversion, `regexp`, or `sum(ismember(lower(s), 'aeiou'))`.
- Must handle both upper and lower case — deduct 0.5 points if only lowercase is handled.
- Must return an integer (not a logical or double array) — minor issue, deduct 0.25 points if result is correct value but wrong type.

### Criterion 3 — Exercise 2: Temperature CSV (3 points)

- File creation (1 point): `temperatures.csv` exists and contains the correct header and 5 city rows with numeric Jan and Jul values.
- File read-back (1 point): `readtable` is used to load the file, not a manual `fgetl` loop.
- Correct city identified (1 point): Output prints `Hottest city in July: Dubai (38°C)` or equivalent using `max` to find the index.

**Grader notes:**
- Deduct 0.5 points if `fopen` is called without checking `fid == -1`.
- Full credit if any 5 cities with realistic data are used, as long as the logic correctly identifies the maximum July value.
- The degree symbol (°C) in the output is optional — do not deduct for plain `C`.

**File I/O Error Handling Note:**
A critical professional practice is checking the return value of `fopen`. Code that calls `fprintf(fid, ...)` without first verifying `fid ~= -1` may silently produce incorrect output because MATLAB will write to `stderr` when `fid == -1`. Graders should specifically look for the pattern:

```matlab
fid = fopen('temperatures.csv', 'w');
if fid == -1
    error('...');
end
```

Deduct 0.25 points per missing `fid` check (up to 0.5 total deduction across Exercise 2 and 3).

### Criterion 4 — Exercise 3: Multiplication Table (2 points)

- File writing (1 point): `mult_table.txt` is created. Values are tab-separated (`\t`). Rows are on separate lines. The 5x5 table is correct.
- File reading (1 point): File is read back with `fgetl` loop, each line is displayed.

**Grader notes:**
- Acceptable table generation: nested `for` loops, vectorized approach, or using `fprintf` with a format string that includes `\t`.
- Common mistake: using spaces instead of tabs. Deduct 0.5 points if separator is spaces.
- Common mistake: writing 6 rows instead of 5 (off by one). Deduct 0.5 points.

### Criterion 5 — Analysis Questions (2 points)

Students must provide written answers to at least three of the following questions:

1. (Task 2) What does `fopen` return if the file cannot be opened, and why should you always check it?
   - Expected: Returns `-1`. Checking prevents writing to `stderr` or triggering downstream errors.

2. (Task 2) What is the difference between `fprintf(fid, ...)` and `fprintf(...)` with no `fid`?
   - Expected: With no `fid`, writes to the Command Window (stdout). With `fid`, writes to the specified open file.

3. (Task 3) Why does `ischar(line)` work as an EOF check?
   - Expected: At end-of-file, `fgetl` returns the integer `-1`, which is not a char. `ischar(-1)` is `false`.

4. (Task 6) When would you prefer a `.mat` file over a `.csv` file?
   - Expected: When saving complex MATLAB types (structs, cell arrays), when preserving exact precision, or for internal checkpointing.

- Full credit (2): Three or more questions answered correctly and completely.
- Partial credit (1): Only two questions answered, or answers are partially correct.
- No credit (0): No written answers provided.

---

## Submission Checklist

Before submitting, verify that your ZIP contains:

- [ ] `exercises.m` — completed with all three exercises working
- [ ] `temperatures.csv` — correctly formatted CSV file
- [ ] `mult_table.txt` — correctly formatted multiplication table
- [ ] Written analysis answers (in a `.txt`, `.pdf`, or in comments within `exercises.m`)

Do NOT include:
- `strings_demo.m` (provided, not modified)
- `.mat` files (generated artifacts)
- `my_notes.txt`, `test_read.txt`, `students_manual.csv` (intermediate demo files)
- The `data/` directory contents

---

## Common Deductions Summary

| Issue | Deduction |
|---|---|
| Missing `fid == -1` check per occurrence | -0.25 |
| `count_vowels` case-insensitive logic missing | -0.5 |
| Exercise 2 uses wrong column for max | -0.5 |
| Exercise 3 spaces instead of tabs | -0.5 |
| `fclose` missing after file write | -0.25 |
| Hardcoded answer instead of computing with `max` | -1.0 |
| No analysis questions answered | -2.0 |
