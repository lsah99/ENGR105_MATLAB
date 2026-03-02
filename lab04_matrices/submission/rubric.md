# Lab 04: Matrices — Grading Rubric

**Total Points: 10**

---

## Rubric Table

| # | Criterion | Points | Description |
|---|---|---|---|
| 1 | Script runs without errors | 2 | `exercises.m` executes from top to bottom without any MATLAB error or warning that halts execution |
| 2 | Exercise 1: Magic Square | 2 | Correct magic constant (34) printed; all row, column, and diagonal sums verified |
| 3 | Exercise 2: Matrix Operations | 3 | All three sub-parts correct: column extraction, row replacement, A*A' computation |
| 4 | Exercise 3: Linear System | 2 | Correct solution vector printed with 4 decimal places using backslash operator |
| 5 | Code quality and comments | 1 | Code is readable; variable names are meaningful; key steps are commented |

---

## Per-Exercise Grading Notes

### Exercise 1: Magic Square (2 points)

**Full credit (2/2):**
- Uses `magic(4)` to create the 4×4 magic square
- Prints `"Magic constant = 34"` exactly as specified
- Verifies row sums, column sums, main diagonal, and anti-diagonal all equal 34
- Correct use of `sum(M, 1)`, `sum(M, 2)`, `sum(diag(M))`, `sum(diag(fliplr(M)))`

**Partial credit (1/2):**
- Magic square created correctly but only some sums verified
- Correct sums but output format doesn't match (e.g., prints `34.0000` instead of `34`)

**No credit (0/2):**
- Hardcoded the value 34 without computing it
- Used the wrong magic square size (e.g., `magic(3)`)
- Script errors in this section

---

### Exercise 2: Matrix Operations (3 points)

**Sub-part (a): Extract and print 2nd column (1 point)**
- Full credit: uses `A(:, 2)` or equivalent; output matches:
  ```
  Second column of A:
     2
     5
     8
  ```
- No credit: hardcoded values; used wrong index; used row instead of column

**Sub-part (b): Replace row 3 with zeros (1 point)**
- Full credit: uses `A(3, :) = [0 0 0]` or `A(3, :) = zeros(1, 3)`; matrix displayed correctly after modification
- Note: the row replacement must happen AFTER the column extraction; otherwise (b) affects (a)
- Partial credit: correct concept but wrong row index or method

**Sub-part (c): Compute A * A' (1 point)**
- Full credit: uses `A * A'` (matrix multiplication by transpose); result printed
- Note: after row 3 is zeroed, A = [1 2 3; 4 5 6; 0 0 0], so:
  ```
  A * A' =
    14   32    0
    32   77    0
     0    0    0
  ```
- Common mistake: using `A .* A'` (element-wise) instead of `A * A'`
- Common mistake: computing `A' * A` instead of `A * A'` (result is 3×3 but different values)

---

### Exercise 3: Solve Linear System (2 points)

**The correct system:**
```
A = [3 2 -1; 2 -2 4; -1 0.5 -1]
b = [1; -2; 0]
```

**Correct solution:** x = 1, y = -2, z = -2

**Expected output:**
```
x =  1.0000,  y = -2.0000,  z = -2.0000
```

**Full credit (2/2):**
- Correct coefficient matrix `A` entered (signs match equations)
- Correct right-hand side `b` as a column vector
- Uses `A\b` (backslash operator) — preferred method
- Output formatted to 4 decimal places with correct sign

**Partial credit (1/2):**
- Uses `inv(A)*b` instead of `A\b` — numerically equivalent here, but less preferred; deduct 0 points on this lab but note the preference
- Correct setup but minor formatting error (e.g., missing spaces around `=`)
- Sign error in one matrix entry leading to wrong but printed solution

**No credit (0/2):**
- Hardcoded the solution values
- Incorrect coefficient matrix (wrong sign or wrong coefficient)
- `b` entered as a row vector instead of column vector
- Script error in this section

---

### Code Quality (1 point)

**Full credit (1/1):**
- Each exercise has at least one meaningful comment explaining what is being done
- Variable names follow clear conventions (e.g., `A`, `b`, `x` for linear system; `M` for magic square)
- No dead code (commented-out attempts left in the file)
- `fprintf` output matches the specified format

**Partial credit (0.5/1):**
- Most exercises commented but one has no comments
- Minor style issues (very long lines, cryptic variable names)

**No credit (0/1):**
- No comments at all
- Code is a single dense block with no structure
- Excessive copy-paste without modification

---

## Common Mistakes to Watch For

| Mistake | Impact | Notes for Grader |
|---|---|---|
| `A(:, 2)` printed as row instead of column | -0.5 | Check `disp` vs `fprintf` formatting |
| `A * A'` computed before replacing row 3 | -0.5 | Order of operations matters in Ex. 2 |
| Equation (3) in Ex. 3 written as `-x + y/2 - z` but coded as `[-1 0.5 -1]` — correct | 0 | Accept `0.5` and `1/2` both |
| Using `inv(A)*b` instead of `A\b` | 0 | Both give correct answer here; note it but don't deduct |
| Wrong sign in Exercise 3 coefficient matrix | -1 | Most common error; leads to wrong x,y,z |
| `magic(4)` row sum computed but not printed | -0.5 | Must print "Magic constant = 34" |
| No verification of diagonals in Exercise 1 | -0.5 | Both main and anti-diagonal must be checked |

---

## Grading Checklist

Use this checklist when grading each submission:

- [ ] File is named `exercises.m` and runs with `run exercises.m`
- [ ] No persistent errors (warnings about near-singular matrices are acceptable)
- [ ] Exercise 1: `magic(4)` used; `Magic constant = 34` printed
- [ ] Exercise 1: Row/column sums and at least one diagonal verified
- [ ] Exercise 2a: Column 2 extracted and displayed as a column vector
- [ ] Exercise 2b: Row 3 replaced with zeros and matrix displayed
- [ ] Exercise 2c: `A * A'` computed and displayed (not `.*`)
- [ ] Exercise 3: Correct `A` matrix (3×3) with correct signs
- [ ] Exercise 3: Correct `b` vector (column vector)
- [ ] Exercise 3: Solution `x=1, y=-2, z=-2` printed to 4 decimal places
- [ ] Code has meaningful comments
- [ ] No hardcoded answers
