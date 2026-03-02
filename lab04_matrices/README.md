# Lab 04: Matrices

**Estimated Time:** 75–90 minutes | **Points:** 10

---

## A. Overview

Matrices are the fundamental data structure of MATLAB — the name itself stands for **MATrix LABoratory**. Unlike many programming languages where you must explicitly manage arrays and loops, MATLAB treats matrices as first-class citizens with a rich set of built-in operations. This lab introduces you to creating, indexing, and manipulating matrices, then moves into the linear algebra operations that make MATLAB indispensable in science and engineering.

By the end of this lab you will be able to construct matrices of any size, extract rows, columns, and sub-matrices with MATLAB's colon notation, perform both matrix-level and element-wise arithmetic, apply key linear algebra functions (determinant, inverse, rank), and solve systems of linear equations using the backslash operator.

---

## B. Learning Objectives

- [ ] Create matrices using literal syntax and built-in generator functions
- [ ] Access individual elements, rows, columns, and sub-matrices using indexing
- [ ] Distinguish between matrix operations (`*`, `/`, `^`) and element-wise operations (`.*`, `./`, `.^`)
- [ ] Use core matrix functions: `det()`, `inv()`, `trace()`, `rank()`, `diag()`, `sum()`, `max()`, `min()`
- [ ] Solve a system of linear equations using the backslash operator `A\b`
- [ ] Verify a solution by computing the residual `A*x - b`
- [ ] Complete three exercises that combine matrix creation, manipulation, and linear systems

---

## C. Prerequisites

| Tool / Concept | Check Command | Expected Output |
|---|---|---|
| MATLAB is installed | `ver` in Command Window | Lists MATLAB version |
| Lab 01–03 completed | Review your scripts | Variables, vectors, functions understood |
| Linear algebra basics | (review notes) | Know what a matrix, determinant, inverse are |
| Lab folder exists | `ls ~/MATLAB_LABS/lab04_matrices/` | Shows `starter_code/`, `expected_output/`, `submission/` |

---

## D. Setup

1. Open MATLAB and set your working directory to the lab folder:
   ```matlab
   cd ~/MATLAB_LABS/lab04_matrices/starter_code
   ```

2. Open both starter scripts in the MATLAB Editor:
   ```matlab
   edit matrices_demo.m
   edit exercises.m
   ```

3. Verify you can run the demo without errors before editing exercises:
   ```matlab
   run matrices_demo.m
   ```

4. Open the expected output files so you can compare your results:
   ```
   expected_output/demo_output.txt
   expected_output/exercises_expected.txt
   ```

5. Create your submission directory if it does not yet exist:
   ```matlab
   mkdir ~/MATLAB_LABS/lab04_matrices/submission
   ```

---

## E. Tasks

---

### Task 1: Creating Matrices

**Concept:**

A matrix in MATLAB is created with square brackets `[ ]`. Elements within a row are separated by spaces or commas. Rows are separated by semicolons `;`. The resulting matrix is stored in a variable just like a scalar or vector.

The `size()` function returns a 1×2 vector `[rows, cols]`. You can unpack both dimensions at once using:
```matlab
[r, c] = size(M)
```

**MATLAB Commands:**

```matlab
% --- Task 1: Creating Matrices ---
fprintf('=== Task 1: Creating Matrices ===\n\n')

% Create a 3x3 matrix using literal syntax
A = [1 2 3; 4 5 6; 7 8 9];
fprintf('Matrix A (3x3):\n')
disp(A)

% Create a 2x4 matrix
B = [10 20 30 40; 50 60 70 80];
fprintf('Matrix B (2x4):\n')
disp(B)

% Query dimensions
[r, c] = size(A);
fprintf('A has %d rows and %d columns.\n\n', r, c)

% size() can also return a single dimension
fprintf('B has %d rows  (size(B,1))\n', size(B, 1))
fprintf('B has %d columns (size(B,2))\n\n', size(B, 2))

% numel() gives total element count
fprintf('Total elements in A: %d\n', numel(A))
```

**Expected Output:**

```
=== Task 1: Creating Matrices ===

Matrix A (3x3):
   1   2   3
   4   5   6
   7   8   9

Matrix B (2x4):
   10   20   30   40
   50   60   70   80

A has 3 rows and 3 columns.

B has 2 rows  (size(B,1))
B has 4 columns (size(B,2))

Total elements in A: 9
```

**Analysis Questions:**

1. What does `size(A)` return — a scalar, a vector, or a matrix? What are its dimensions?
2. If you type `A(end, end)` in the Command Window, what value do you expect for the matrix defined above?
3. What is the difference between `length(A)` and `numel(A)` for a non-square matrix?
4. Create a 1×5 row vector using matrix syntax. Is it different from the vector syntax you learned in Lab 02?

**Save output:**

```matlab
diary task1_output.txt
% ... run your commands ...
diary off
```

---

### Task 2: Special Matrices

**Concept:**

MATLAB provides several built-in functions to generate matrices with specific patterns. These are extremely useful for initializing storage before a computation, building test cases, or constructing identity and zero matrices for linear algebra.

| Function | Description | Example |
|---|---|---|
| `zeros(m,n)` | All-zero matrix | `zeros(3,4)` |
| `ones(m,n)` | All-ones matrix | `ones(2,3)` |
| `eye(n)` | Identity matrix (square) | `eye(4)` |
| `rand(m,n)` | Uniform random [0,1] | `rand(3,3)` |
| `randn(m,n)` | Normal random (mean=0, std=1) | `randn(3,3)` |
| `magic(n)` | Magic square of order n | `magic(3)` |
| `linspace(a,b,n)` | (Vector) n points from a to b | `linspace(0,1,5)` |

**MATLAB Commands:**

```matlab
% --- Task 2: Special Matrices ---
fprintf('=== Task 2: Special Matrices ===\n\n')

Z = zeros(3, 4);
fprintf('zeros(3,4):\n'); disp(Z)

O = ones(2, 5);
fprintf('ones(2,5):\n'); disp(O)

I = eye(4);
fprintf('eye(4) — Identity matrix:\n'); disp(I)

R = rand(3, 3);
fprintf('rand(3,3) — Uniform random:\n'); disp(R)

N = randn(3, 3);
fprintf('randn(3,3) — Normal random:\n'); disp(N)

M = magic(3);
fprintf('magic(3):\n'); disp(M)
fprintf('Row sums:    %d  %d  %d\n', sum(M, 2))
fprintf('Column sums: %d  %d  %d\n', sum(M, 1))
fprintf('Main diagonal sum: %d\n\n', sum(diag(M)))
```

**Expected Output:**

```
=== Task 2: Special Matrices ===

zeros(3,4):
   0   0   0   0
   0   0   0   0
   0   0   0   0

ones(2,5):
   1   1   1   1   1
   1   1   1   1   1

eye(4) — Identity matrix:
   1   0   0   0
   0   1   0   0
   0   0   1   0
   0   0   0   1

rand(3,3) — Uniform random:
   (values will differ each run)

randn(3,3) — Normal random:
   (values will differ each run)

magic(3):
   8   1   6
   3   5   7
   4   9   2

Row sums:    15  15  15
Column sums: 15  15  15
Main diagonal sum: 15
```

**Analysis Questions:**

1. Run `rand(3,3)` twice. Do you get the same values? How would you fix the random seed to get reproducible results?
2. What does `eye(3) * A` produce for any 3×3 matrix `A`? Why?
3. The `magic(n)` function works for any `n >= 3`. What is the magic constant for a 4×4 magic square? Verify using `sum(magic(4))`.
4. What happens if you call `zeros(3)` with a single argument? What size matrix do you get?

**Save output:**

```matlab
fprintf('Special matrices section complete.\n')
```

---

### Task 3: Indexing Matrices

**Concept:**

Matrix indexing in MATLAB uses parentheses with row and column indices: `M(row, col)`. MATLAB uses **1-based indexing** — the first row is row 1, not row 0. The special keyword `end` refers to the last index in a dimension.

The colon `:` is the most powerful indexing tool:
- `M(:, 2)` — all rows of column 2 (i.e., the entire 2nd column)
- `M(1, :)` — all columns of row 1 (i.e., the entire 1st row)
- `M(2:4, 1:3)` — rows 2 through 4, columns 1 through 3 (sub-matrix)
- `M(:)` — all elements as a single column vector

**MATLAB Commands:**

```matlab
% --- Task 3: Matrix Indexing ---
fprintf('=== Task 3: Matrix Indexing ===\n\n')

A = [1 2 3; 4 5 6; 7 8 9];
fprintf('Original matrix A:\n'); disp(A)

% Single element access
fprintf('A(2,3) = %d\n', A(2,3))      % row 2, column 3
fprintf('A(1,1) = %d\n', A(1,1))      % top-left corner
fprintf('A(end,end) = %d\n\n', A(end,end))  % bottom-right corner

% Row and column extraction
row2 = A(2, :);
fprintf('Row 2 of A:    '); disp(row2)

col3 = A(:, 3);
fprintf('Column 3 of A:\n'); disp(col3)

% Sub-matrix: top-left 2x2 block
sub = A(1:2, 1:2);
fprintf('Top-left 2x2 sub-matrix:\n'); disp(sub)

% Sub-matrix: bottom-right 2x2 block
sub2 = A(end-1:end, end-1:end);
fprintf('Bottom-right 2x2 sub-matrix:\n'); disp(sub2)

% Modification: replace row 1 with zeros
A(1, :) = [0 0 0];
fprintf('After setting row 1 to zeros:\n'); disp(A)

% Modification: set diagonal to 99
B = [1 2 3; 4 5 6; 7 8 9];
B(1,1) = 99; B(2,2) = 99; B(3,3) = 99;
fprintf('After setting main diagonal to 99:\n'); disp(B)

% Using diag() to extract the diagonal
d = diag(B);
fprintf('Diagonal of B: '); disp(d')
```

**Expected Output:**

```
=== Task 3: Matrix Indexing ===

Original matrix A:
   1   2   3
   4   5   6
   7   8   9

A(2,3) = 6
A(1,1) = 1
A(end,end) = 9

Row 2 of A:    4   5   6

Column 3 of A:
   3
   6
   9

Top-left 2x2 sub-matrix:
   1   2
   4   5

Bottom-right 2x2 sub-matrix:
   5   6
   8   9

After setting row 1 to zeros:
   0   0   0
   4   5   6
   7   8   9

After setting main diagonal to 99:
   99    2    3
    4   99    6
    7    8   99

Diagonal of B: 99  99  99
```

**Analysis Questions:**

1. What does `A(:)` return for a 3×3 matrix? In what order are the elements listed — row-by-row or column-by-column?
2. MATLAB uses column-major storage. What does that mean, and how does it affect `A(:)`?
3. If `A` is 5×5, what does `A(2:end, 2:end)` return? How large is the result?
4. What happens if you try to index `A(4, 1)` on a 3×3 matrix?
5. How would you swap the first and third rows of a matrix in a single line of MATLAB code?

**Save output:**

```matlab
fprintf('Indexing section complete.\n')
```

---

### Task 4: Matrix Arithmetic

**Concept:**

MATLAB distinguishes between **matrix operations** (which follow the rules of linear algebra) and **element-wise operations** (which apply independently to each corresponding pair of elements). The dot prefix (`.`) signals element-wise behavior.

| Operation | Matrix version | Element-wise version |
|---|---|---|
| Multiplication | `A * B` | `A .* B` |
| Division (right) | `A / B` (= A * inv(B)) | `A ./ B` |
| Power | `A ^ n` | `A .^ n` |
| Transpose | `A'` (conjugate) | `A.'` (no conjugate) |

Addition (`+`) and subtraction (`-`) are always element-wise since matrix addition is element-wise by definition.

**MATLAB Commands:**

```matlab
% --- Task 4: Matrix Arithmetic ---
fprintf('=== Task 4: Matrix Arithmetic ===\n\n')

A = [1 2; 3 4];
B = [5 6; 7 8];

fprintf('A =\n'); disp(A)
fprintf('B =\n'); disp(B)

% Standard addition and subtraction
fprintf('A + B =\n'); disp(A + B)
fprintf('A - B =\n'); disp(A - B)

% MATRIX multiplication (row dot column)
fprintf('A * B  (matrix multiplication) =\n'); disp(A * B)

% ELEMENT-WISE multiplication
fprintf('A .* B (element-wise) =\n'); disp(A .* B)

% Matrix power: A^2 = A * A
fprintf('A ^ 2  (matrix power = A*A) =\n'); disp(A^2)

% Element-wise power: each element squared
fprintf('A .^ 2 (element-wise square) =\n'); disp(A .^ 2)

% Transpose
fprintf("A' (transpose) =\n"); disp(A')

% Scalar operations broadcast to all elements
fprintf('A * 3 (scalar multiply) =\n'); disp(A * 3)
fprintf('A + 10 (scalar add) =\n'); disp(A + 10)

% Element-wise division
C = [10 20; 30 40];
D = [2 4; 5 8];
fprintf('C ./ D (element-wise divide) =\n'); disp(C ./ D)
```

**Expected Output:**

```
=== Task 4: Matrix Arithmetic ===

A =
   1   2
   3   4

B =
   5   6
   7   8

A + B =
    6    8
   10   12

A - B =
  -4  -4
  -4  -4

A * B  (matrix multiplication) =
   19   22
   43   50

A .* B (element-wise) =
    5   12
   21   32

A ^ 2  (matrix power = A*A) =
    7   10
   15   22

A .^ 2 (element-wise square) =
    1    4
    9   16

A' (transpose) =
   1   3
   2   4

A * 3 (scalar multiply) =
    3    6
    9   12

A + 10 (scalar add) =
   11   12
   13   14

C ./ D (element-wise divide) =
   5   5
   6   5
```

**Analysis Questions:**

1. What happens if you try to multiply a 3×2 matrix by a 3×2 matrix using `*`? Why does MATLAB throw an error?
2. When is `A * B` equal to `A .* B`? Construct an example where they differ.
3. For a real matrix, `A'` and `A.'` are the same. When would they differ? (Hint: think about complex numbers.)
4. What does `A / B` compute for square matrices? Is it `A * inv(B)` or `inv(A) * B`?
5. How would you compute the square root of every element in a matrix without using a loop?

**Save output:**

```matlab
fprintf('Arithmetic section complete.\n')
```

---

### Task 5: Useful Matrix Functions

**Concept:**

MATLAB has a rich library of matrix functions used in linear algebra, statistics, and data analysis. The key functions to know for this task are:

| Function | What it Computes |
|---|---|
| `det(A)` | Determinant of A |
| `inv(A)` | Inverse of A (only for square, non-singular) |
| `trace(A)` | Sum of diagonal elements |
| `rank(A)` | Number of linearly independent rows/columns |
| `diag(A)` | Diagonal elements as a vector (or build diagonal matrix) |
| `sum(A, 1)` | Sum of each column (dimension 1) |
| `sum(A, 2)` | Sum of each row (dimension 2) |
| `max(A)` / `min(A)` | Max/min of each column |
| `norm(A)` | Matrix norm (default: 2-norm) |
| `tril(A)` / `triu(A)` | Lower / upper triangular part |

**MATLAB Commands:**

```matlab
% --- Task 5: Useful Matrix Functions ---
fprintf('=== Task 5: Useful Matrix Functions ===\n\n')

A = [2 1 3; 0 5 2; 1 3 4];
fprintf('Matrix A:\n'); disp(A)

fprintf('det(A)    = %.4f\n', det(A))
fprintf('trace(A)  = %d\n', trace(A))
fprintf('rank(A)   = %d\n\n', rank(A))

fprintf('inv(A):\n'); disp(inv(A))

% Verify: A * inv(A) should be identity
fprintf('A * inv(A) (should be identity):\n')
disp(round(A * inv(A)))   % round to remove floating-point noise

% sum along columns (dimension 1)
fprintf('sum(A, 1) — column sums:\n'); disp(sum(A, 1))

% sum along rows (dimension 2)
fprintf('sum(A, 2) — row sums:\n'); disp(sum(A, 2))

% max of each column
fprintf('max(A) — column maxima:\n'); disp(max(A))

% overall maximum
fprintf('Overall max: %d\n', max(A(:)))
fprintf('Overall min: %d\n\n', min(A(:)))

% Singular matrix example
S = [1 2 3; 4 5 6; 7 8 9];
fprintf('Singular matrix S:\n'); disp(S)
fprintf('det(S)  = %.6f\n', det(S))
fprintf('rank(S) = %d  (less than 3, so singular)\n\n', rank(S))

% diag() — extract and construct
d = diag(A);
fprintf('Diagonal of A: '); disp(d')
D = diag([1 2 3]);
fprintf('Diagonal matrix from [1 2 3]:\n'); disp(D)
```

**Expected Output:**

```
=== Task 5: Useful Matrix Functions ===

Matrix A:
   2   1   3
   0   5   2
   1   3   4

det(A)    = 17.0000
trace(A)  = 11
rank(A)   = 3

inv(A):
    0.8235   -0.2941   -0.6471
    0.1176    0.2941   -0.2353
   -0.2941    0.2941    0.5882

A * inv(A) (should be identity):
   1   0   0
   0   1   0
   0   0   1

sum(A, 1) — column sums:
   3   9   9

sum(A, 2) — row sums:
    6
    7
    8

max(A) — column maxima:
   2   5   4

Overall max: 5
Overall min: 0

Singular matrix S:
   1   2   3
   4   5   6
   7   8   9

det(S)  = 0.000000
rank(S) = 2  (less than 3, so singular)

Diagonal of A: 2  5  4

Diagonal matrix from [1 2 3]:
   1   0   0
   0   2   0
   0   0   3
```

**Analysis Questions:**

1. What does `det(M) = 0` tell you about the matrix? Can you invert a matrix with zero determinant? Why or why not?
2. The singular matrix `S = [1 2 3; 4 5 6; 7 8 9]` has `rank = 2`. What does that mean geometrically — how many linearly independent rows does it have?
3. Run `inv(S)` where S is the singular matrix above. What warning or error does MATLAB give?
4. What is `trace(A)` related to in terms of eigenvalues?
5. The function `diag(v)` where `v` is a vector creates a diagonal matrix. What does `diag(A, 1)` do for a matrix `A`?

**Save output:**

```matlab
fprintf('Matrix functions section complete.\n')
```

---

### Task 6: Solving Linear Systems

**Concept:**

One of the most important applications of matrices is solving systems of linear equations of the form **Ax = b**, where:
- `A` is an n×n coefficient matrix
- `x` is the unknown vector (what we want to find)
- `b` is the right-hand side vector

MATLAB provides two main approaches:
1. `x = inv(A) * b` — explicitly computes the inverse (numerically unstable, slower)
2. `x = A \ b` — the **backslash operator**, uses Gaussian elimination (preferred in practice)

The backslash operator is faster, more numerically stable, and works even for non-square systems (least-squares solution). Always prefer `A\b` over `inv(A)*b`.

**Example system:**
```
 2x +  y + 3z = 13
 0x + 5y + 2z = 11
  x + 3y + 4z = 14
```
In matrix form: Ax = b where A = [2 1 3; 0 5 2; 1 3 4], b = [13; 11; 14].

**MATLAB Commands:**

```matlab
% --- Task 6: Solving Linear Systems ---
fprintf('=== Task 6: Solving Linear Systems ===\n\n')

% Coefficient matrix and right-hand side
A = [2 1 3; 0 5 2; 1 3 4];
b = [13; 11; 14];

fprintf('System: A * x = b\n')
fprintf('A =\n'); disp(A)
fprintf('b =\n'); disp(b)

% Method 1: Backslash (PREFERRED)
x = A \ b;
fprintf('Solution using backslash (A\\b):\n')
fprintf('x(1) = %.4f\n', x(1))
fprintf('x(2) = %.4f\n', x(2))
fprintf('x(3) = %.4f\n\n', x(3))

% Method 2: Explicit inverse (less preferred)
x2 = inv(A) * b;
fprintf('Solution using inv(A)*b:\n')
fprintf('x(1) = %.4f\n', x2(1))
fprintf('x(2) = %.4f\n', x2(2))
fprintf('x(3) = %.4f\n\n', x2(3))

% Verification: compute A*x and compare to b
residual = A * x - b;
fprintf('Verification: A*x - b (should be ~zeros):\n')
disp(residual)
fprintf('Max residual: %.2e\n\n', max(abs(residual)))

% Another example: 2-variable system
fprintf('--- 2x2 System ---\n')
% 3x + 2y = 8
%  x - 4y = -6
A2 = [3 2; 1 -4];
b2 = [8; -6];
x2 = A2 \ b2;
fprintf('3x + 2y = 8,  x - 4y = -6\n')
fprintf('Solution: x = %.4f,  y = %.4f\n', x2(1), x2(2))

% Verify
fprintf('Check: 3*%.4f + 2*%.4f = %.4f (expected 8)\n', x2(1), x2(2), 3*x2(1)+2*x2(2))
fprintf('Check:   %.4f - 4*%.4f = %.4f (expected -6)\n', x2(1), x2(2), x2(1)-4*x2(2))
```

**Expected Output:**

```
=== Task 6: Solving Linear Systems ===

System: A * x = b
A =
   2   1   3
   0   5   2
   1   3   4

b =
   13
   11
   14

Solution using backslash (A\b):
x(1) = 2.0000
x(2) = 1.0000
x(3) = 3.0000

Solution using inv(A)*b:
x(1) = 2.0000
x(2) = 1.0000
x(3) = 3.0000

Verification: A*x - b (should be ~zeros):
   1.0e-14 *
    0
    0
    0

Max residual: 0.00e+00

--- 2x2 System ---
3x + 2y = 8,  x - 4y = -6
Solution: x = 1.0000,  y = 2.5000
Check: 3*1.0000 + 2*2.5000 = 8.0000 (expected 8)
Check:   1.0000 - 4*2.5000 = -9.0000 (expected -6)
```

**Analysis Questions:**

1. Why does `A\b` give the same numerical answer as `inv(A)*b` but is preferred in practice?
2. What does MATLAB do when `A` is singular and you attempt `A\b`? Try it with `[1 2; 2 4]`.
3. What does `A\b` compute when `A` is not square (overdetermined system, more rows than columns)? What is the name of this solution?
4. If the residual `A*x - b` is not exactly zero but on the order of `1e-14`, is the solution still correct? Why are there tiny floating-point errors?
5. What is the computational complexity difference between `A\b` and explicitly computing `inv(A)` for large n×n matrices?

**Save output:**

```matlab
fprintf('Linear systems section complete.\n')
```

---

### Task 7: Complete the Exercises

Open `starter_code/exercises.m` and complete all three exercises:

**Exercise 1: Magic Square**
Create a 4×4 magic square and verify all rows, columns, and both diagonals sum to the same value (the "magic constant"). Use `magic(4)`, `sum()`, `diag()`, and `fliplr()`.

**Exercise 2: Matrix Operations**
Given `A = [1 2 3; 4 5 6; 7 8 9]`:
- Extract and print the 2nd column using `A(:, 2)`
- Replace row 3 with zeros using `A(3, :) = [0 0 0]`
- Compute and print `A * A'`

**Exercise 3: Solve Linear System**
Solve the 3×3 linear system:
```
3x + 2y -  z = 1
2x - 2y + 4z = -2
-x + 0.5y - z = 0
```
Set up the coefficient matrix `A` and right-hand side `b`, then use `A\b`.

**Tips:**
- Run the demo script first to see working examples
- Compare your output to `expected_output/exercises_expected.txt`
- Use `fprintf` with `%d` for integers, `%.4f` for four decimal places

---

## F. Check-off Criteria

- [ ] `matrices_demo.m` runs without errors and output matches `demo_output.txt`
- [ ] Exercise 1 prints the correct magic constant (34 for magic(4))
- [ ] Exercise 2 correctly extracts the column, modifies the row, and computes `A * A'`
- [ ] Exercise 3 finds the correct solution to the linear system
- [ ] Student can explain the difference between `*` and `.*`
- [ ] Student can explain why `A\b` is preferred over `inv(A)*b`
- [ ] All three exercises saved in `exercises.m` and submitted

---

## G. What to Submit

| Filename | Description |
|---|---|
| `exercises.m` | Completed exercise script with all three exercises |
| `task1_output.txt` | Output from Task 1 saved with `diary` |
| `screenshots/` (optional) | Screenshots of MATLAB plots if any |

Submit the `exercises.m` file to the course portal. The grader will run it and compare output to the expected results.

---

## H. Troubleshooting

| Problem | Likely Cause | Fix |
|---|---|---|
| `Matrix dimensions must agree` | Attempting `A * B` with incompatible sizes | Check `size(A)` and `size(B)`; use `.*` for element-wise |
| `Matrix must be square` | Calling `det()` or `inv()` on non-square matrix | Only use these on n×n matrices |
| Warning: `Matrix is singular to working precision` | Matrix has no inverse (`det ≈ 0`) | Check `rank(A)`; system may have no unique solution |
| `Subscript indices must either be real positive integers or logicals` | Used 0-based indexing | MATLAB is 1-based; use `A(1,1)` not `A(0,0)` |
| `Index exceeds matrix dimensions` | Index too large | Check `size(A)` and use `end` for the last index |
| Output looks like `1.0e-14 * ...` | Very small floating-point numbers | These are essentially zero; use `round()` or check `abs(x) < 1e-10` |
| `inv()` gives very large values | Near-singular matrix | Matrix is nearly singular; use `A\b` which is more robust |
| Exercise 3 solution looks wrong | Wrong sign in matrix entry | Double-check that `A` matches the equations exactly, including signs |
