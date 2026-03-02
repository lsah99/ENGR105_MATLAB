# Week 03: Vectors in MATLAB

**Estimated Time:** 60–90 minutes | **Points:** 10

---

## A. Overview

Vectors are the fundamental building block of MATLAB. The name "MATLAB" itself stands for **Matrix Laboratory**, and a vector is simply a one-dimensional matrix. Almost every MATLAB operation — from simple arithmetic to signal processing to machine learning — ultimately works on vectors and matrices.

In this lab you will learn to create vectors manually and programmatically, access individual elements and sub-ranges using MATLAB's powerful indexing syntax, perform element-wise arithmetic, and apply the rich library of built-in vector functions. You will also encounter the colon operator (`:`) and `linspace`, which are the two most important tools for generating sequences of numbers.

---

## B. Learning Objectives

By the end of this lab you should be able to:

- [ ] Create row vectors and column vectors using square-bracket notation
- [ ] Transpose between row and column using the `'` (apostrophe) operator
- [ ] Determine vector dimensions with `size`, `length`, and `numel`
- [ ] Generate arithmetic sequences using the colon operator `start:step:end`
- [ ] Generate linearly-spaced vectors with `linspace(a, b, n)`
- [ ] Access a single element using 1-based index: `v(3)`
- [ ] Access the last element using the `end` keyword: `v(end)`
- [ ] Extract a sub-vector (slice) using a range: `v(2:5)`, `v(end-2:end)`
- [ ] Modify elements in a vector by direct assignment: `v(3) = 99`
- [ ] Perform scalar operations on a vector: `v + 1`, `v * 2`, `v .^ 2`
- [ ] Perform element-wise operations between two vectors: `v .* w`, `v ./ w`
- [ ] Understand why element-wise `.` operators differ from matrix operators `*`, `/`
- [ ] Use vector aggregate functions: `sum`, `prod`, `min`, `max`, `mean`, `median`, `std`, `sort`, `cumsum`, `numel`

---

## C. Prerequisites

| Requirement | Details |
|-------------|---------|
| Software | MATLAB R2021a or later |
| Prior labs | Lab 01 (variables, arithmetic, fprintf) and Lab 02 (data types, logical) |
| Files | `vectors_demo.m` and `exercises.m` from `starter_code/` |
| Concepts | Scalar assignment, fprintf, semicolons, class() |

---

## D. Setup

1. **Navigate** to `lab03_vectors/starter_code/` in the Current Folder panel or with `cd`.

2. **Clear the workspace:**

   ```matlab
   clear all
   clc
   ```

3. **Open both files** in the Editor: `vectors_demo.m` and `exercises.m`.

4. **Quick sanity check** — create a small vector in the Command Window to confirm everything is working:

   ```matlab
   v = [1 2 3 4 5];
   disp(v)
   ```

   Expected output:
   ```
      1   2   3   4   5
   ```

---

## E. Tasks

---

### Task 1: Creating Vectors

**Concept**

In MATLAB, a **row vector** is created by listing values separated by spaces or commas inside square brackets `[ ]`. A **column vector** is created by separating values with semicolons `;` or newlines.

```
Row vector:    [1  2  3  4  5]
Column vector: [1; 2; 3; 4; 5]
```

The **transpose operator** `'` converts a row vector to a column vector and vice versa.

Three functions tell you the shape of a vector:

| Function | Returns | Example (`v = [1 2 3]`) |
|----------|---------|------------------------|
| `size(v)` | `[rows, cols]` as a 1×2 vector | `[1 3]` |
| `size(v,1)` | Number of rows | `1` |
| `size(v,2)` | Number of columns | `3` |
| `length(v)` | Largest dimension | `3` |
| `numel(v)` | Total number of elements | `3` |

For a vector, `length` and `numel` give the same result. For a matrix they can differ.

**MATLAB Commands**

```matlab
% Row vector
row = [10, 20, 30, 40, 50];
fprintf('Row vector:\n')
disp(row)
fprintf('size:   %d x %d\n', size(row,1), size(row,2))
fprintf('length: %d\n', length(row))
fprintf('numel:  %d\n', numel(row))

% Column vector
col = [10; 20; 30; 40; 50];
fprintf('\nColumn vector:\n')
disp(col)
fprintf('size:   %d x %d\n', size(col,1), size(col,2))

% Transpose
row2 = col';
fprintf('\nTranspose of col (should be row):\n')
disp(row2)

col2 = row';
fprintf('\nTranspose of row (should be col):\n')
disp(col2)
```

**Expected Output**

```
Row vector:
   10   20   30   40   50

size:   1 x 5
length: 5
numel:  5

Column vector:
   10
   20
   30
   40
   50

size:   5 x 1

Transpose of col (should be row):
   10   20   30   40   50

Transpose of row (should be col):
   10
   20
   30
   40
   50
```

**Analysis Questions**

1. What is the difference between `size(v)`, `size(v,1)`, and `size(v,2)`? For a column vector of length 7, what does each return?
2. Why does MATLAB distinguish between row and column vectors? Give one example where the distinction matters (hint: think about matrix multiplication).
3. What happens when you transpose a row vector of complex numbers? Try `v = [1+2i, 3+4i]; v'` and `v.'` — what is the difference?
4. What does `v = []` create? What does `numel([])` return?

---

### Task 2: The Colon Operator

**Concept**

The colon operator is one of the most powerful features in MATLAB. It generates a sequence of evenly-spaced values.

**Syntax:** `start : step : end`

If `step` is omitted, it defaults to `1`: `start : end`

| Expression | Result |
|------------|--------|
| `1:5` | `[1 2 3 4 5]` |
| `1:2:9` | `[1 3 5 7 9]` |
| `0:0.5:2` | `[0 0.5 1.0 1.5 2.0]` |
| `5:-1:1` | `[5 4 3 2 1]` |
| `10:-3:1` | `[10 7 4 1]` |

**`linspace`** is an alternative that specifies the **number of points** rather than the step size:

```matlab
linspace(start, end, n)   % generates n equally spaced points
```

`linspace(0, 1, 5)` produces `[0 0.25 0.5 0.75 1.0]`.

Use `linspace` when you know how many points you want; use the colon operator when you know the step size.

**MATLAB Commands**

```matlab
% Basic colon sequences
a = 1:5;
fprintf('1:5 = ')
disp(a)

b = 1:2:11;
fprintf('1:2:11 = ')
disp(b)

c = 0:0.25:1;
fprintf('0:0.25:1 = ')
disp(c)

d = 10:-2:0;
fprintf('10:-2:0 = ')
disp(d)

% linspace
e = linspace(0, 1, 6);
fprintf('\nlinspace(0,1,6) = ')
disp(e)

f = linspace(0, 360, 5);
fprintf('linspace(0,360,5) = ')
disp(f)

% Length check
fprintf('\nlength(1:100) = %d\n', length(1:100))
fprintf('length(linspace(0,1,1000)) = %d\n', length(linspace(0,1,1000)))
```

**Expected Output**

```
1:5 =
   1   2   3   4   5

1:2:11 =
    1    3    5    7    9   11

0:0.25:1 =
        0   0.2500   0.5000   0.7500   1.0000

10:-2:0 =
   10    8    6    4    2    0

linspace(0,1,6) =
        0   0.2000   0.4000   0.6000   0.8000   1.0000

linspace(0,360,5) =
     0    90   180   270   360

length(1:100) = 100
length(linspace(0,1,1000)) = 1000
```

**Analysis Questions**

5. How many elements does `1:0.1:2` produce? How do you compute this without running the code? (Hint: `floor((end - start)/step) + 1`.)
6. What is the difference between `linspace(1, 10, 10)` and `1:10`? Do they produce identical results?
7. What happens when you write `5:1`? (i.e., start > end with default step of +1.) Try it and describe the output.
8. Write a colon expression that generates the sequence `[100, 90, 80, 70, 60, 50]`.

---

### Task 3: Indexing and Slicing Vectors

**Concept**

MATLAB uses **1-based indexing** — the first element has index 1, unlike C, Python, or Java where indexing starts at 0. This is a common source of confusion for programmers coming from other languages.

**Indexing rules:**

| Expression | Meaning |
|------------|---------|
| `v(1)` | First element |
| `v(end)` | Last element |
| `v(end-1)` | Second-to-last element |
| `v(3)` | Third element |
| `v(2:5)` | Elements 2 through 5 (inclusive) |
| `v(1:2:end)` | Every other element, starting at 1 |
| `v([1 3 5])` | Elements at positions 1, 3, and 5 |
| `v(end:-1:1)` | Entire vector reversed |

**Modifying elements** is done by assignment:

```matlab
v(3) = 99;        % Set 3rd element to 99
v(2:4) = 0;       % Set elements 2–4 to zero
v(end) = v(1);    % Set last element equal to first
```

**MATLAB Commands**

```matlab
v = [4, 8, 15, 16, 23, 42];
fprintf('v = ')
disp(v)

% Single element access
fprintf('v(1)   = %d\n', v(1))
fprintf('v(end) = %d\n', v(end))
fprintf('v(3)   = %d\n', v(3))

% Slices
fprintf('\nv(2:4) = ')
disp(v(2:4))

fprintf('v(end-1:end) = ')
disp(v(end-1:end))

fprintf('v(1:2:end) = ')
disp(v(1:2:end))

% Reverse
fprintf('v(end:-1:1) = ')
disp(v(end:-1:1))

% Multiple index access
fprintf('v([1 3 5]) = ')
disp(v([1, 3, 5]))

% Modification
v(3) = 99;
fprintf('\nAfter v(3)=99:\nv = ')
disp(v)

v(2:4) = 0;
fprintf('\nAfter v(2:4)=0:\nv = ')
disp(v)

% Growing a vector by assignment
w = [1 2 3];
w(6) = 10;
fprintf('\nGrow w=[1 2 3] by setting w(6)=10:\nw = ')
disp(w)
```

**Expected Output**

```
v =
    4    8   15   16   23   42

v(1)   = 4
v(end) = 42
v(3)   = 15

v(2:4) =
    8   15   16

v(end-1:end) =
   23   42

v(1:2:end) =
    4   15   23

v(end:-1:1) =
   42   23   16   15    8    4

v([1 3 5]) =
    4   15   23

After v(3)=99:
v =
    4    8   99   16   23   42

After v(2:4)=0:
v =
    4    0    0    0   23   42

Grow w=[1 2 3] by setting w(6)=10:
w =
    1    2    3    0    0   10
```

**Analysis Questions**

9. What does MATLAB do when you assign to an index beyond the current length of a vector (as in the `w(6) = 10` example)? What values fill the gap?
10. What is the difference between `v(0)` and `v(1)` in MATLAB? Try `v(0)` and write down the exact error message.
11. How would you extract every third element of a vector `v` starting from the second element? Write the indexing expression.
12. If `v = [10 20 30 40 50]`, what is `v([5 3 1])`? Describe the operation in plain English.

---

### Task 4: Element-wise Operations

**Concept**

MATLAB's standard arithmetic operators (`*`, `/`, `^`) perform **matrix operations** when applied to arrays. For vectors and matrices, you almost always want **element-wise operations**, which are indicated by a dot prefix:

| Operator | Matrix operation | Element-wise |
|----------|-----------------|--------------|
| Multiplication | `A * B` (matrix multiply) | `A .* B` |
| Division | `A / B` (matrix right-divide) | `A ./ B` |
| Power | `A ^ n` (matrix power) | `A .^ n` |

**Scalar operations** (adding, subtracting a scalar, multiplying by a scalar) do not need the dot, because a scalar is broadcast to every element automatically:

```matlab
v + 1     % Adds 1 to every element
v * 3     % Multiplies every element by 3
v - mean(v)  % Subtracts the mean from every element (centering)
```

**MATLAB Commands**

```matlab
a = [1, 2, 3, 4, 5];
b = [10, 20, 30, 40, 50];

fprintf('a = ')
disp(a)
fprintf('b = ')
disp(b)

% Scalar operations
fprintf('\na + 10 = ')
disp(a + 10)

fprintf('a * 3 = ')
disp(a * 3)

fprintf('a .^ 2 = ')
disp(a .^ 2)

% Element-wise operations
fprintf('\na .* b = ')
disp(a .* b)

fprintf('b ./ a = ')
disp(b ./ a)

fprintf('a .^ b = ')
disp(a .^ b)

% Practical example: distance formula for paired points
x = [0, 1, 3, 6];
y = [0, 1, 4, 8];
distances = sqrt(x.^2 + y.^2);
fprintf('\nDistances from origin for (x,y) pairs:\n')
fprintf('  x = '); disp(x)
fprintf('  y = '); disp(y)
fprintf('  distances = '); disp(distances)

% Matrix multiplication vs element-wise (showing the difference)
u = [1 2 3];
w_vec = [4; 5; 6];   % column vector
dot_product = u * w_vec;    % matrix multiply: row * col = scalar
fprintf('\nDot product u*w (matrix): %d\n', dot_product)
ew_product = u .* w_vec';   % element-wise: requires same orientation
fprintf('Element-wise u.*w'' = ')
disp(ew_product)
```

**Expected Output**

```
a =
   1   2   3   4   5

b =
   10   20   30   40   50

a + 10 =
   11   12   13   14   15

a * 3 =
   3   6   9   12   15

a .^ 2 =
   1   4   9   16   25

a .* b =
   10   40   90   160   250

b ./ a =
   10   10   10   10   10

a .^ b =
          1       1024      59049    4194304    312500000

Distances from origin for (x,y) pairs:
  x =
   0   1   3   6

  y =
   0   1   4   8

  distances =
        0   1.4142   5.0000  10.0000

Dot product u*w (matrix): 32
Element-wise u.*w' =
   4   10   18
```

**Analysis Questions**

13. What error does MATLAB produce if you use `*` instead of `.*` for two same-length row vectors? Try `[1 2 3] * [4 5 6]` and write down the exact error message.
14. What does `v ./ v` return for a non-zero vector? What does it return if one element is zero?
15. How would you compute the sum of squares of a vector `v`? Give two equivalent expressions.
16. Is there a difference between `2 .^ v` and `2 ^ v` when `v` is a row vector of positive integers? Try both and explain.

---

### Task 5: Common Vector Functions

**Concept**

MATLAB includes a comprehensive library of functions that operate on vectors and return aggregate statistics or transformed vectors:

| Function | Description | Returns |
|----------|-------------|---------|
| `sum(v)` | Sum of all elements | Scalar |
| `prod(v)` | Product of all elements | Scalar |
| `min(v)` | Minimum value | Scalar |
| `max(v)` | Maximum value | Scalar |
| `[m,i] = min(v)` | Min value and its index | Scalar, scalar |
| `[m,i] = max(v)` | Max value and its index | Scalar, scalar |
| `mean(v)` | Arithmetic mean | Scalar |
| `median(v)` | Median value | Scalar |
| `std(v)` | Standard deviation | Scalar |
| `var(v)` | Variance | Scalar |
| `sort(v)` | Sort ascending | Vector |
| `sort(v,'descend')` | Sort descending | Vector |
| `cumsum(v)` | Cumulative sum | Vector |
| `cumprod(v)` | Cumulative product | Vector |
| `diff(v)` | First differences (`v(2)-v(1)`, etc.) | Vector of length n-1 |
| `fliplr(v)` | Reverse a row vector | Vector |
| `flipud(v)` | Reverse a column vector | Vector |
| `unique(v)` | Unique elements, sorted | Vector |
| `find(v > x)` | Indices where condition is true | Index vector |

**MATLAB Commands**

```matlab
v = [3, 1, 4, 1, 5, 9, 2, 6, 5, 3];
fprintf('v = ')
disp(v)

% Aggregates
fprintf('sum(v)    = %g\n', sum(v))
fprintf('prod(v)   = %g\n', prod(v))
fprintf('min(v)    = %g\n', min(v))
fprintf('max(v)    = %g\n', max(v))
fprintf('mean(v)   = %.4f\n', mean(v))
fprintf('median(v) = %.4f\n', median(v))
fprintf('std(v)    = %.4f\n', std(v))

% Min/max with index
[mn, mi] = min(v);
[mx, mxi] = max(v);
fprintf('\nmin value=%d at index %d\n', mn, mi)
fprintf('max value=%d at index %d\n', mx, mxi)

% Sorting
fprintf('\nsort ascending:  ')
disp(sort(v))
fprintf('sort descending: ')
disp(sort(v, 'descend'))

% Cumulative sum
fprintf('cumsum: ')
disp(cumsum(v))

% Differences
fprintf('diff:   ')
disp(diff(v))

% Unique elements
fprintf('unique: ')
disp(unique(v))

% find
idx = find(v > 4);
fprintf('\nIndices where v > 4: ')
disp(idx)
fprintf('Values where v > 4:  ')
disp(v(idx))
```

**Expected Output**

```
v =
   3   1   4   1   5   9   2   6   5   3

sum(v)    = 39
prod(v)   = 32400
min(v)    = 1
max(v)    = 9
mean(v)   = 3.9000
median(v) = 3.5000
std(v)    = 2.3238

min value=1 at index 2
max value=9 at index 6

sort ascending:
   1   1   2   3   3   4   5   5   6   9

sort descending:
   9   6   5   5   4   3   3   2   1   1

cumsum:
    3    4    8    9   14   23   25   31   36   39

diff:
  -2   3  -3   4   4  -7   4  -1  -2

unique:
   1   2   3   4   5   6   9

Indices where v > 4:
   5   6   8   9

Values where v > 4:
   5   9   6   5
```

**Analysis Questions**

17. What is the difference between `min(v)` (one output) and `[m, i] = min(v)` (two outputs)? When would you want the index?
18. The `std` function in MATLAB divides by `n-1` (sample standard deviation) by default. How would you get the population standard deviation (divide by `n`)? What argument would you pass to `std`?
19. What does `find(v == min(v))` return? In plain English, what is this expression doing?
20. If `v` has repeated elements (as in our example with two `1`s), what does `min(v)` return for the index? Does it return the first occurrence or the last?

---

### Task 6: Run the Demo and Complete Exercises

**Run the Demo**

1. Open `vectors_demo.m` in the Editor.
2. Press **F5** to run the entire script.
3. Compare your output with `expected_output/demo_output.txt`.
4. The demo covers all five sections above in sequence.

**Complete the Exercises**

Open `exercises.m` and implement the three stubs:

**Exercise 1: Vector Construction and Statistics**

Given the temperature readings (in Celsius) for a week:
```matlab
temps = [22.5, 19.3, 25.1, 28.4, 24.7, 21.0, 26.8];
```

Compute and print (with appropriate labels):
- Number of readings (`numel`)
- Minimum temperature and the day index it occurred (1 = Monday)
- Maximum temperature and the day index it occurred
- Mean temperature (2 decimal places)
- Standard deviation (2 decimal places)

Expected output:
```
=== Weekly Temperature Report ===
Readings:  7
Min temp:  19.30 C on day 2
Max temp:  28.40 C on day 4
Mean temp: 23.97 C
Std dev:   3.12 C
```

**Exercise 2: Colon and linspace**

- Create vector `odds` containing all odd integers from 1 to 19 using the colon operator.
- Create vector `angles` containing 7 equally-spaced angles from 0 to 360 degrees using `linspace`.
- Compute `sin_vals = sin(angles * pi / 180)` (convert degrees to radians first).
- Print the `odds` vector, the `angles` vector, and `sin_vals` rounded to 4 decimal places.

Expected output:
```
Odd integers 1 to 19:
    1    3    5    7    9   11   13   15   17   19
Angles (degrees):
     0    60   120   180   240   300   360
sin values:
    0.0000    0.8660    0.8660    0.0000   -0.8660   -0.8660   -0.0000
```

**Exercise 3: Element-wise Operations**

Given:
```matlab
prices = [12.99, 5.50, 8.75, 22.00, 3.15];
quantities = [2, 10, 4, 1, 8];
```

- Compute `totals` = `prices .* quantities` (element-wise cost per item)
- Compute `grand_total` = sum of `totals`
- Apply a 10% discount to all prices and store in `discounted`
- Print a formatted receipt table

Expected output:
```
=== Shopping Receipt ===
Item  Price  Qty  Total
1     12.99  2    25.98
2      5.50  10   55.00
3      8.75  4    35.00
4     22.00  1    22.00
5      3.15  8    25.20
Grand total: 163.18
After 10% discount: 146.86
```

---

## F. Check-off Criteria

- [ ] `vectors_demo.m` runs end-to-end without errors
- [ ] Demo output matches `expected_output/demo_output.txt` for all 5 sections
- [ ] Exercise 1 produces correct weekly temperature statistics
- [ ] Exercise 2 correctly generates `odds`, `angles`, and `sin_vals`
- [ ] Exercise 3 computes element-wise totals and grand total correctly
- [ ] All 20 analysis questions are answered
- [ ] Name and student ID appear in the header of both `.m` files

---

## G. What to Submit

| Item | File/Format | Where |
|------|-------------|-------|
| Demo script | `vectors_demo.m` with name in header | Submission portal |
| Exercises script | `exercises.m` fully completed | Submission portal |
| Analysis answers | PDF or typed `.txt` (20 questions) | Submission portal |
| Screenshot | Command Window after running `exercises.m` | Submission portal |

---

## H. Troubleshooting

| Problem | Likely Cause | Solution |
|---------|-------------|----------|
| `Index exceeds matrix dimensions` | Trying to access `v(0)` or `v(n+1)` | MATLAB is 1-based; check your index |
| `Nonconformant arguments` for `.*` | Vectors have different sizes or orientations | Check that both vectors are same size and same orientation (both row or both column) |
| `Inner matrix dimensions must agree` for `*` | Trying matrix multiply on incompatible shapes | Use `.*` for element-wise, not `*` |
| `cumsum` returns column instead of row | Input was a column vector | Transpose input first: `cumsum(v')` or use `cumsum(v(:)')` |
| `linspace` produces wrong number of points | Forgetting the third argument (n) | Always specify: `linspace(start, end, n)` |
| `find` returns empty `[]` | No elements satisfy condition | Check your condition; the result is valid (empty index set) |
| `sort` sorts column-by-column for a matrix | Default behaviour for 2D | For vectors this is fine; for matrices, specify dimension: `sort(M, 2)` |
| `std(v)` gives unexpected result | MATLAB uses n-1 by default (sample std) | For population std, use `std(v, 1)` |
