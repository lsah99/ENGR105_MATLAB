---
marp: true
theme: default
paginate: true
backgroundColor: #ffffff
---

# Week 4: Matrices

**MATLAB for Engineers**
Lab 04 — Matrices: Creation, Indexing, Arithmetic, and Linear Systems

---

## Agenda

1. What is a Matrix?
2. Creating Matrices
3. Special Matrix Functions
4. Indexing: Single Element
5. Indexing: Rows, Columns, and Sub-matrices
6. Modifying Elements
7. Matrix Arithmetic — Core Operations
8. Element-wise Operations (The Dot)
9. Scalar Operations
10. Useful Matrix Functions
11. Aggregating by Row and Column
12. Solving Linear Systems with `A\b`
13. Common Mistakes
14. Quick Reference
15. Exercises Overview
16. Key Takeaways

---

## What is a Matrix?

A **matrix** is a 2-dimensional array organized in **M rows** and **N columns**.

- Written as an **M × N** matrix
- Every scalar is a 1×1 matrix
- Every row vector is a 1×N matrix
- Every column vector is an M×1 matrix
- **MATLAB** stands for **MAT**rix **LAB**oratory — matrices are the core data structure

```
     col1  col2  col3
row1 [  1     2     3  ]
row2 [  4     5     6  ]
row3 [  7     8     9  ]
```

Knowing matrix size and shape is essential before every operation.

---

## Creating Matrices

Separate **rows** with `;` and **elements** with `,` or a space:

```matlab
A = [1, 2, 3; 4, 5, 6; 7, 8, 9]   % 3×3 matrix
B = [1 0; 0 1; 1 1]                % 3×2 matrix

% Check dimensions
[rows, cols] = size(A)             % rows=3, cols=3
fprintf('%d×%d matrix\n', rows, cols)

% Other size utilities
numel(A)    % total number of elements: 9
length(A)   % max of rows and cols: 3
ndims(A)    % number of dimensions: 2
```

Result for A:
```
A =
   1   2   3
   4   5   6
   7   8   9
```

---

## Special Matrix Functions

MATLAB provides built-in functions for commonly used matrices:

```matlab
zeros(3, 4)     % 3×4 matrix of all zeros
ones(2, 3)      % 2×3 matrix of all ones
eye(4)          % 4×4 identity matrix (1s on diagonal)
rand(3)         % 3×3 uniform random values in [0, 1]
randn(2, 4)     % 2×4 standard normal random values
magic(4)        % 4×4 magic square (rows/cols/diags all sum to 34)
```

Example — identity matrix `eye(3)`:
```
   1   0   0
   0   1   0
   0   0   1
```

**Tip:** `zeros(n)` and `ones(n)` with one argument produce an n×n square matrix.

---

## Indexing: Single Element

Use `A(row, col)` — **both indices start at 1**, not 0:

```matlab
A = [10, 20, 30;
     40, 50, 60;
     70, 80, 90];

A(1, 1)       % 10  — top-left corner
A(2, 3)       % 60  — row 2, column 3
A(3, 2)       % 80  — row 3, column 2
A(end, end)   % 90  — bottom-right (end = last index)
A(end, 1)     % 70  — bottom-left
```

The keyword `end` always refers to the **last valid index** in that dimension.

**Common mistake:** Writing `A(col, row)` when you mean `A(row, col)`.

---

## Indexing: Rows, Columns, and Sub-matrices

Use `:` to select entire rows or columns, or to build ranges:

```matlab
A = [10, 20, 30;
     40, 50, 60;
     70, 80, 90];

A(2, :)      % entire row 2:        [40  50  60]
A(:, 1)      % entire column 1:     [10; 40; 70]
A(1:2, :)    % first two rows:      [10 20 30; 40 50 60]
A(:, 2:3)    % last two columns:    [20 30; 50 60; 80 90]
A(1:2, 2:3)  % 2×2 sub-matrix:     [20 30; 50 60]
```

The colon `:` alone means "all indices in this dimension."

---

## Modifying Elements

You can assign to indexed positions using the same syntax:

```matlab
A = [10, 20, 30;
     40, 50, 60;
     70, 80, 90];

A(1, 1) = 99;            % change one element: top-left becomes 99
A(3, :) = [0, 0, 0];     % replace entire row 3 with zeros
A(:, 2) = ones(3,1)*-1;  % replace column 2 with all -1s

% Replace a sub-matrix
A(1:2, 1:2) = eye(2);    % put 2×2 identity in top-left corner
```

Deletion is also possible (converts to a vector):

```matlab
A(2, :) = [];   % delete row 2 entirely
```

---

## Matrix Arithmetic — The Core Operations

```matlab
A = [1, 2; 3, 4];
B = [5, 6; 7, 8];

A + B    % element-wise addition:      [6 8; 10 12]
A - B    % element-wise subtraction:   [-4 -4; -4 -4]
A * B    % MATRIX MULTIPLY:            [19 22; 43 50]
A'       % transpose (flip rows/cols): [1 3; 2 4]
```

**Matrix multiplication rules:**
- `A * B` requires: columns of A == rows of B
- A is (M×K), B is (K×N) → result is (M×N)
- Each result entry = dot product of a row of A with a column of B

> **Warning:** `A * B` is NOT the same as `A .* B`

---

## Element-wise Operations (The Dot)

Prefix `.*`, `./`, `.^` to operate **element by element**:

```matlab
A = [1, 2; 3, 4];
B = [5, 6; 7, 8];

A .* B   % element-wise multiply: [5  12; 21  32]
A ./ B   % element-wise divide:   [0.2  0.333; 0.429  0.5]
A .^ 2   % element-wise square:   [1   4;  9  16]

A ^ 2    % matrix power (A*A):    [7  10; 15  22]
A .^ 2   % element-wise square:   [1   4;  9  16]
```

The dot makes a huge difference. Always ask: do I want **linear algebra** multiplication, or **element-by-element** multiplication?

---

## Visual: Matrix Multiply vs Element-wise

**Matrix Multiply `A * B`** (rows × columns dot product):
```
[1  2]   [5  6]   [(1·5 + 2·7)  (1·6 + 2·8)]   [19  22]
[3  4] × [7  8] = [(3·5 + 4·7)  (3·6 + 4·8)] = [43  50]
```

**Element-wise `A .* B`** (same position × same position):
```
[1  2]   [5  6]   [1·5   2·6]   [ 5  12]
[3  4] · [7  8] = [3·7   4·8] = [21  32]
```

Key differences:
- `A * B` requires inner dimensions to match
- `A .* B` requires both matrices to be the **same size**
- Results are completely different numerically

---

## Scalar Operations

When one operand is a scalar, it is applied to **every element**:

```matlab
A = [1, 2; 3, 4];

A * 3    % multiply every element by 3: [3 6; 9 12]
A + 10   % add 10 to every element:     [11 12; 13 14]
A / 2    % divide every element by 2:   [0.5 1; 1.5 2]
A .^ 2   % square every element:        [1 4; 9 16]

% Logical operations produce 0/1 matrices
A > 2    % [0 0; 1 1]  — which elements are > 2?
A == 3   % [0 0; 1 0]  — which elements equal 3?
```

Logical matrices are useful for **filtering** and **conditional assignment**.

---

## Useful Matrix Functions

```matlab
M = [4, 7, 2;
     1, 9, 5;
     3, 6, 8];

det(M)     % determinant:              -285
inv(M)     % inverse matrix (if det ≠ 0)
trace(M)   % sum of main diagonal:     4+9+8 = 21
rank(M)    % number of linearly independent rows/cols: 3
diag(M)    % extract main diagonal:    [4; 9; 8]
triu(M)    % upper triangular part
tril(M)    % lower triangular part
```

**Constructing from a diagonal:**

```matlab
d = [1, 2, 3];
D = diag(d)   % creates 3×3 diagonal matrix with d on main diagonal
```

---

## Aggregating by Row and Column

Direction matters: default is column-wise (dimension 1)

```matlab
M = [4, 7, 2;
     1, 9, 5;
     3, 6, 8];

sum(M)       % sum of each COLUMN: [8  22  15]   (row vector)
sum(M, 2)    % sum of each ROW:    [13; 15; 17]  (col vector)
sum(sum(M))  % grand total:        45

max(M)       % max of each column: [4  9  8]
min(M)       % min of each column: [1  6  2]
mean(M)      % mean of each column
mean(M, 2)   % mean of each row

cumsum(M)    % cumulative sum along columns
```

**Tip:** Pass `2` as second argument to operate along rows instead of columns.

---

## Solving Linear Systems: A\b

The **backslash operator** `\` solves the system **Ax = b** directly:

```matlab
% System of equations:
%   2x + y  = 11
%   5x + 7y = 13

A = [2, 1;
     5, 7];
b = [11; 13];

x = A \ b       % solves for x: [7.3636; -3.7273]

% Verify the solution (residual should be ~zero):
residual = A * x - b
disp(residual)  % approximately [0; 0]
```

For an N×N system with N unknowns, `A\b` finds the exact solution (if it exists).

---

## Why A\b Instead of inv(A)*b?

Both approaches solve Ax = b, but `A\b` is **preferred**:

| Method | Speed | Numerical Stability |
|--------|-------|---------------------|
| `A \ b` | Fast | Stable (uses LU decomposition) |
| `inv(A) * b` | Slower | Can amplify floating-point errors |

```matlab
% These give the same mathematical answer:
x1 = A \ b          % preferred
x2 = inv(A) * b     % works but less stable

% For large or nearly-singular matrices, x1 is more accurate.
```

MATLAB will warn you if the matrix is poorly conditioned. Use `cond(A)` to check the condition number — large values indicate potential instability.

---

## When inv() Fails — Singular Matrices

A matrix is **singular** if its determinant is zero (or very close to zero):

```matlab
S = [1, 2; 2, 4];   % row 2 = 2 × row 1 — linearly dependent!

det(S)     % 0 — singular matrix
rank(S)    % 1 — only 1 linearly independent row (not full rank)
inv(S)     % ERROR: Matrix is singular to working precision

% Check before inverting:
if abs(det(S)) < 1e-10
    disp('Matrix is singular — no unique solution')
else
    x = S \ b;
end
```

A singular matrix means the system has either **no solution** or **infinitely many solutions**.

---

## Matrix Transpose and Conjugate Transpose

```matlab
A = [1, 2, 3; 4, 5, 6];   % 2×3 matrix

A'    % conjugate transpose (2×3 → 3×2)
      % for real matrices, same as regular transpose

A.'   % regular (non-conjugate) transpose
      % for real matrices: identical to A'
      % for complex matrices: does NOT conjugate

% Useful identity: A' * A is always symmetric
B = A' * A    % 3×3 symmetric matrix
```

For real-valued matrices (the usual case), `A'` and `A.'` are identical.

---

## Building Matrices from Blocks

You can construct larger matrices by combining smaller ones:

```matlab
A = [1, 2; 3, 4];
B = [5, 6; 7, 8];

% Side by side (horizontal concatenation)
C = [A, B]       % 2×4 matrix: [1 2 5 6; 3 4 7 8]

% Stacked (vertical concatenation)
D = [A; B]       % 4×2 matrix: [1 2; 3 4; 5 6; 7 8]

% Dimensions must be compatible:
% [A, B] requires same number of rows
% [A; B] requires same number of columns
```

Use `horzcat(A, B)` and `vertcat(A, B)` as explicit alternatives.

---

## Reshaping Matrices

```matlab
A = 1:12;          % row vector with 12 elements

B = reshape(A, 3, 4)   % reshape into 3×4 matrix (column-major)
% B =
%    1   4   7   10
%    2   5   8   11
%    3   6   9   12

C = reshape(A, 2, 6)   % reshape into 2×6

% Flatten back to a column vector:
v = A(:)           % 12×1 column vector

% Transpose to row vector:
w = A(:)'          % 1×12 row vector
```

MATLAB fills columns first (**column-major order**).

---

## Common Mistakes

**1. Using `*` when you mean `.*`**
```matlab
A * B    % matrix multiply — dimensions must be compatible
A .* B   % element-wise — both must be same size
```

**2. Dimension mismatch in matrix multiply**
```matlab
A = rand(3,4);  B = rand(3,4);
A * B    % ERROR: inner dimensions (4 ≠ 3) don't agree
A * B'   % OK: 3×4 times 4×3 → result is 3×3
```

**3. Row vs column confusion in indexing**
```matlab
A(col, row)   % WRONG — always (row, col)
A(row, col)   % correct
```

**4. Calling `sum(M)` expecting the total**
```matlab
sum(M)         % returns column sums (a row vector), NOT a scalar
sum(sum(M))    % grand total — what you probably wanted
```

---

## Quick Reference

| Task | Code |
|------|------|
| Create 3×3 matrix | `A = [1 2 3; 4 5 6; 7 8 9]` |
| Get size | `[r, c] = size(A)` |
| Get element | `A(2, 3)` |
| Get entire row | `A(2, :)` |
| Get entire column | `A(:, 2)` |
| Matrix multiply | `A * B` |
| Element-wise multiply | `A .* B` |
| Transpose | `A'` |
| Determinant | `det(A)` |
| Inverse | `inv(A)` |
| Solve Ax = b | `x = A \ b` |
| Column sums | `sum(A)` |
| Row sums | `sum(A, 2)` |
| Identity n×n | `eye(n)` |

---

## Linear Algebra: Eigenvalues and Eigenvectors

For square matrices, eigenvalues and eigenvectors are fundamental in engineering analysis:

```matlab
A = [4, 1; 2, 3];

% Compute eigenvalues only:
lambda = eig(A)           % [2; 5]

% Compute both eigenvalues and eigenvectors:
[V, D] = eig(A)
% V: columns are eigenvectors
% D: diagonal entries are eigenvalues

% Verify: A*v = lambda*v (for each eigenvector/value pair)
v1 = V(:,1);   lam1 = D(1,1);
disp(A * v1 - lam1 * v1)    % should be approximately [0; 0]
```

Applications: vibration analysis, stability, principal component analysis (PCA), Google PageRank.

---

## Matrix Norms and Condition Number

```matlab
A = [1, 2; 3, 4];

norm(A)        % Frobenius norm (default): sqrt(sum of squares)
norm(A, 1)     % 1-norm: max column sum of absolute values
norm(A, inf)   % inf-norm: max row sum of absolute values
norm(A, 'fro') % Frobenius norm explicitly

cond(A)        % condition number: ratio of largest/smallest singular values
```

The **condition number** measures how sensitive a solution is to small perturbations:
- `cond(A)` near 1 → well-conditioned (reliable solution)
- `cond(A)` very large (e.g., > 1e12) → ill-conditioned (solution may be inaccurate)

```matlab
% Check before solving:
if cond(A) > 1e10
    warning('Matrix is ill-conditioned — solution may be inaccurate')
end
x = A \ b;
```

---

## Colon Operator and Linear Spacing

The colon operator creates vectors, but `linspace` gives more control:

```matlab
% Colon: specify step size
v1 = 0 : 0.5 : 3      % [0  0.5  1.0  1.5  2.0  2.5  3.0]

% linspace: specify number of points
v2 = linspace(0, 1, 5) % [0  0.25  0.5  0.75  1.0]

% logspace: logarithmically spaced
v3 = logspace(0, 3, 4) % [1  10  100  1000]

% Using colon with matrices:
A = magic(4);
A(:)           % flatten entire matrix to a column vector (column-major)
A(2:end, :)    % all rows except the first
A(:, end)      % last column of A
```

Mastering the colon operator is essential for writing clean, concise MATLAB code without unnecessary loops.

---

## Least Squares: Overdetermined Systems

When the system has **more equations than unknowns** (overdetermined), `A\b` automatically computes the **least-squares solution**:

```matlab
% 4 data points: fit y = mx + c (2 unknowns: m, c)
x_data = [1; 2; 3; 4];
y_data = [2.1; 3.9; 6.2; 7.8];

% Build the design matrix A: [x, 1]
A = [x_data, ones(size(x_data))];   % 4×2 matrix

% Solve in the least-squares sense (minimizes ||Ax - b||²)
params = A \ y_data    % [slope; intercept]

slope     = params(1)  % approximately 1.93
intercept = params(2)  % approximately 0.15

% Plot data and fit line
x_fit = linspace(0, 5, 100);
y_fit = slope * x_fit + intercept;
plot(x_data, y_data, 'o', x_fit, y_fit, '-')
title('Least Squares Line Fit')
```

---

## Summary: Matrix Operation Decision Tree

How to choose the right matrix operation:

**Dimension check — before any operation:**
```matlab
[rA, cA] = size(A);   [rB, cB] = size(B);
```

| Operation | Requirement | Result Size |
|-----------|-------------|-------------|
| `A + B` | same size | same size |
| `A - B` | same size | same size |
| `A * B` | cA == rB | rA × cB |
| `A .* B` | same size | same size |
| `A'` | none | cA × rA |
| `A \ b` | rA == rows(b) | cA × cols(b) |
| `det(A)` | A must be square | scalar |
| `inv(A)` | A must be square, non-singular | same as A |

When in doubt: check `size(A)` and `size(B)` before every operation.

---

## Exercises Overview

**Exercise 1 — Magic Square Verification**
Create `M = magic(4)`. Verify that all 4 row sums, all 4 column sums, and both main diagonal sums equal **34**. Use `sum`, `diag`, and `trace`.

**Exercise 2 — Matrix Manipulation**
Create the 3×3 matrix `A = [1 2 3; 4 5 6; 7 8 9]`.
- Extract the second column as a separate variable
- Replace row 3 with all zeros
- Compute `A * A'` and check if the result is symmetric

**Exercise 3 — Solving a Linear System**
Solve the 3-equation system using `A\b`:
```
 x +  y +  z = 6
2x +  y + 3z = 14
 x + 2y +  z = 8
```
Verify your solution by computing the residual `A*x - b`.

---

## Key Takeaways

1. **MATLAB is built on matrices.** Every scalar and vector is a special case of a matrix. Understanding matrix operations is the core skill.

2. **`*` vs `.*` is the most important distinction.** `A * B` is linear algebra matrix multiplication. `A .* B` is element-by-element multiplication. They give different results.

3. **Indexing is always `(row, col)` starting at 1.** Use `:` to select entire rows or columns, and `end` for the last index.

4. **Use `A\b` to solve linear systems**, not `inv(A)*b`. The backslash operator is faster and numerically more stable.

5. **Always check matrix dimensions before operations.** For `A * B`, the number of columns in A must equal the number of rows in B. For `A .* B`, both matrices must be the same size.
