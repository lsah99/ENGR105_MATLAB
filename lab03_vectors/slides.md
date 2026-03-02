---
marp: true
theme: default
paginate: true
backgroundColor: #ffffff
---

<!-- Slide 1 -->
# MATLAB Introductory Labs
## Week 3: Vectors

**Working with One-Dimensional Arrays in MATLAB**

---

<!-- Slide 2 -->
## Agenda

1. What is a Vector?
2. Creating Row and Column Vectors
3. The Colon Operator
4. `linspace` — Evenly Spaced Points
5. 1-Based Indexing
6. Slicing Sub-Vectors
7. Modifying Elements
8. Element-wise Operations — The Dot Operators
9. Scalar Operations on Vectors
10. Matrix vs Element-wise (Preview)
11. Aggregate Vector Functions
12. Sorting and Finding
13. Logical Indexing
14. The `find()` Function
15. Practical Example: Sine Wave
16. Common Mistakes / Pitfalls
17. Quick Reference
18. Exercises Overview
19. Key Takeaways

---

<!-- Slide 3 -->
## What is a Vector?

A **vector** is a one-dimensional ordered collection of numbers.

**Two orientations:**

| Orientation | Shape | Created with |
|-------------|-------|-------------|
| **Row vector** | 1 × N | Commas or spaces between elements |
| **Column vector** | N × 1 | Semicolons between elements |

**Why vectors matter in MATLAB:**
- MATLAB is built around array operations
- Applying a function to a vector applies it to **every element at once**
- No need for loops to process arrays — vectorized code is faster and cleaner
- Vectors are the building block for matrices (2D arrays)

> MATLAB is **column-major**: internally, columns are stored contiguously. Column vectors are the "natural" orientation for many matrix operations.

---

<!-- Slide 4 -->
## Creating Row and Column Vectors

```matlab
v = [1, 2, 3, 4, 5]        % row vector  (1×5)
u = [10; 20; 30; 40]        % column vector  (4×1)
w = v'                       % transpose: row -> column  (5×1)

disp(size(v))    % [1 5]
disp(size(u))    % [4 1]
disp(size(w))    % [5 1]
```

**Spaces and commas are equivalent row separators:**
```matlab
r1 = [1 2 3 4]       % same as [1, 2, 3, 4]
```

**Key size-query functions:**
```matlab
length(v)    % 5 — length of the longest dimension
numel(v)     % 5 — total number of elements
size(v)      % [1 5] — [rows, cols]
size(v, 1)   % 1 — number of rows
size(v, 2)   % 5 — number of columns
```

---

<!-- Slide 5 -->
## The Colon Operator

Syntax: `start : step : end` (step is optional; default = 1)

```matlab
a = 1:5             % [1 2 3 4 5]             (step = 1)
b = 0:2:10          % [0 2 4 6 8 10]          (step = 2)
c = 10:-1:1         % [10 9 8 7 6 5 4 3 2 1]  (step = -1)
d = 0:0.25:1        % [0 0.25 0.50 0.75 1.00] (fractional step)
e = 1:1             % [1]                      (single element)
f = 5:1             % []                       (empty! start > end with positive step)
```

**Practical uses:**
```matlab
% Indices for a loop
for k = 1:10
    fprintf('%d ', k)
end

% Quickly build test data
odds  = 1:2:99     % odd numbers 1–99
evens = 2:2:100    % even numbers 2–100
```

> The colon operator is one of MATLAB's most frequently used features. Master it early!

---

<!-- Slide 6 -->
## linspace — Evenly Spaced Points

`linspace(start, end, n)` generates **n** equally spaced points from start to end (inclusive).

```matlab
e = linspace(0, 1, 5)        % [0 0.25 0.5 0.75 1]
f = linspace(0, 2*pi, 100)   % 100 points for plotting
g = linspace(0, 1, 1)        % [0]  (single point = start)
h = linspace(0, 1, 2)        % [0 1]  (just endpoints)
```

**Colon vs linspace — when to use each:**

| Use `start:step:end` when… | Use `linspace(a,b,n)` when… |
|----------------------------|------------------------------|
| You know the step size | You know how many points you need |
| Generating integer sequences | Generating plotting grids |
| `step` divides range evenly | You want exact control over count |

```matlab
% Equivalent results — different approaches:
colon_way    = 0 : 0.1 : 1;      % 11 points, step=0.1
linspace_way = linspace(0,1,11); % 11 points, same values
```

---

<!-- Slide 7 -->
## 1-Based Indexing

**MATLAB indices start at 1**, not 0 (unlike Python, C, Java).

```matlab
v = [10, 20, 30, 40, 50];

v(1)       % 10   — first element
v(2)       % 20   — second element
v(3)       % 30
v(5)       % 50   — last element (when length is known)
v(end)     % 50   — 'end' always refers to the last index
v(end-1)   % 40   — second to last
v(end-2)   % 30   — third to last
```

**The `end` keyword:**
- `end` automatically equals `length(v)` inside indexing brackets
- Works for any size vector without hard-coding the length
- Very useful when vector length may change

```matlab
% This works regardless of v's length:
last_three = v(end-2 : end);   % [30 40 50]
```

> `v(0)` causes an **error** in MATLAB. Index-out-of-bounds also errors (no silent out-of-range like Python).

---

<!-- Slide 8 -->
## 1-Based Indexing — Visual Map

For `v = [10, 20, 30, 40, 50]`:

```
Index:    1    2    3    4    5
          |    |    |    |    |
Value:   10   20   30   40   50
          |                   |
        v(1)               v(end)
                  |
                v(3) = 30
```

**Comparison with Python:**

| Operation | MATLAB | Python |
|-----------|--------|--------|
| First element | `v(1)` | `v[0]` |
| Last element | `v(end)` | `v[-1]` |
| Second to last | `v(end-1)` | `v[-2]` |
| Index error | `v(0)` → error | `v[len(v)]` → error |

---

<!-- Slide 9 -->
## Slicing Sub-Vectors

Extract a **contiguous range** or a **strided subset** using the colon inside parentheses:

```matlab
v = [10, 20, 30, 40, 50];

v(2:4)        % [20 30 40]   — elements 2, 3, 4
v(1:3)        % [10 20 30]   — first three
v(3:end)      % [30 40 50]   — from third to last
v(1:2:5)      % [10 30 50]   — every other element (odd indices)
v(2:2:end)    % [20 40]      — even indices
v(end:-1:1)   % [50 40 30 20 10]  — reversed
```

**Selecting specific elements by index list:**
```matlab
v([1, 3, 5])    % [10 30 50]  — pick by index vector
v([end, 1])     % [50 10]     — last then first
```

**Getting all elements (useful in matrix context):**
```matlab
v(:)            % all elements as a column vector
```

---

<!-- Slide 10 -->
## Modifying Elements

You can assign to a single element or a slice:

```matlab
v = [10, 20, 30, 40, 50];

% Modify a single element
v(3) = 99;
disp(v)             % [10 20 99 40 50]

% Modify a range
v(1:2) = [0, 0];
disp(v)             % [0 0 99 40 50]

% Replace every other element
v(1:2:end) = -1;
disp(v)             % [-1 0 -1 0 -1]

% Grow a vector by assigning past the end
v(7) = 100;
disp(v)             % [-1 0 -1 0 -1 0 100]
                    % gap filled with zeros!
```

> Assigning beyond `end` **extends** the vector and fills the gap with zeros. This is valid but can be a sign of a logic error — use with intention.

---

<!-- Slide 11 -->
## Element-wise Operations — The Dot

For vectors and matrices, `*`, `/`, `^` perform **matrix** operations.
Add a `.` prefix to perform the operation **element by element**:

```matlab
a = [1, 2, 3, 4];
b = [5, 6, 7, 8];

a .* b      % [ 5 12 21 32]    — multiply each pair
a ./ b      % [0.2 0.33 0.43 0.5]  — divide each pair
a .^ 2      % [1 4 9 16]       — square each element
b .^ a      % [5 36 343 4096]  — b(i) raised to a(i)
```

**Why `.` matters:**
```matlab
a * b       % ERROR: inner dimensions must agree (for matrix mult)
a .* b      % OK: element-wise (what you usually want for data)
```

> Always use `.*`, `./`, `.^` when you intend element-by-element operations on arrays. This is one of the most common sources of bugs in MATLAB code.

---

<!-- Slide 12 -->
## Scalar Operations on Vectors

When you apply arithmetic between a **vector and a scalar**, MATLAB applies the operation to **every element** automatically:

```matlab
a = [1, 2, 3, 4];

a + 10      % [11 12 13 14]   — add 10 to each
a - 1       % [0  1  2  3]    — subtract 1 from each
a * 3       % [ 3  6  9 12]   — multiply each by 3
a / 2       % [0.5 1.0 1.5 2.0]  — divide each by 2
a .^ 2      % [ 1  4  9 16]   — square each element
2 .^ a      % [ 2  4  8 16]   — 2 raised to each element
```

**This enables vectorized computation — no loops needed:**
```matlab
% Convert Celsius array to Fahrenheit
temps_C = [0, 20, 37, 100];
temps_F = temps_C * (9/5) + 32;
disp(temps_F)     % [32 68 98.6 212]
```

---

<!-- Slide 13 -->
## Matrix vs Element-wise (Preview)

For 1D vectors, the distinction is critical:

```matlab
a = [1, 2, 3];
b = [4, 5, 6];

% Matrix multiplication — requires compatible dimensions
a * b       % ERROR: 1x3 times 1x3 is not defined
a * b'      % 32  — dot product (1x3 times 3x1 = 1x1 scalar)
a' * b      % 3x3 outer product matrix

% Element-wise — always works on same-size arrays
a .* b      % [4 10 18]  (usually what you want for data)
```

**Rule of thumb for vectors:**
- Use `.*`, `./`, `.^` for **data processing** (element-by-element)
- Use `*` only when you explicitly need a **dot product** or matrix operation

---

<!-- Slide 14 -->
## Aggregate Vector Functions

These functions reduce a vector to a **single summary value**:

```matlab
data = [4, 7, 2, 9, 1, 5];

sum(data)       % 28       — total
prod(data)      % 2520     — product of all elements
min(data)       % 1        — smallest value
max(data)       % 9        — largest value
mean(data)      % 4.6667   — arithmetic mean
median(data)    % 4.5      — middle value (sorted)
std(data)       % 2.8048   — standard deviation
var(data)       % 7.8667   — variance
range(data)     % 8        — max - min
numel(data)     % 6        — count of elements
```

**Cumulative versions:**
```matlab
cumsum(data)    % [4 11 13 22 23 28]  — running total
cumprod(data)   % running product
```

---

<!-- Slide 15 -->
## Sorting and Finding

```matlab
data = [4, 7, 2, 9, 1, 5];

% Basic sorting
sort(data)                  % [1 2 4 5 7 9]  — ascending (default)
sort(data, 'descend')       % [9 7 5 4 2 1]  — descending

% Sort and get the original indices
[sorted, idx] = sort(data);
disp(sorted)   % [1 2 4 5 7 9]
disp(idx)      % [5 3 1 6 2 4]  — where each came from

% Min and max with index
[val_min, i_min] = min(data)    % val=1, idx=5
[val_max, i_max] = max(data)    % val=9, idx=4

% Count and membership
numel(data)                 % 6
ismember(7, data)           % 1 (7 is in data)
ismember(99, data)          % 0
```

---

<!-- Slide 16 -->
## Logical Indexing

Use a **logical condition** directly as an index to filter elements:

```matlab
scores = [88, 72, 95, 61, 83];

% Return elements satisfying condition
scores(scores > 80)      % [88 95 83]
scores(scores < 70)      % [61]
scores(scores == 72)     % [72]

% Count elements satisfying condition
sum(scores > 80)         % 3
sum(scores < 70)         % 1

% Percentage satisfying condition
mean(scores >= 80) * 100 % 60.0  (60% scored 80+)

% Replace elements that fail a condition
scores(scores < 70) = 70;  % clamp minimum score to 70
disp(scores)               % [88 72 95 70 83]
```

---

<!-- Slide 17 -->
## Logical Indexing — How It Works

The condition generates a **logical vector** of the same size:

```matlab
v = [10, 20, 30, 40, 50];
mask = v > 25
```

```
mask =
  0  0  1  1  1
```

```matlab
v(mask)    % [30 40 50]  — only elements where mask = 1
```

**Combining conditions:**
```matlab
v = [10, 20, 30, 40, 50];

% Between 15 and 45 (inclusive)
v(v >= 15 & v <= 45)    % [20 30 40]

% Outside the range [15, 45]
v(v < 15 | v > 45)      % [10 50]
```

> Logical indexing is one of MATLAB's most powerful features — it replaces many `for` loops with a single readable expression.

---

<!-- Slide 18 -->
## The find() Function

`find()` returns the **indices** where a condition is true:

```matlab
v = [10, 20, 30, 40, 50];

find(v > 25)         % [3 4 5]   — positions where condition holds
find(v == 30)        % [3]
find(v < 15)         % [1]
find(v > 100)        % []  (empty — no match)

% First and last matches
find(v > 15, 1, 'first')   % 2  — index of first match
find(v > 15, 1, 'last')    % 5  — index of last match
find(v > 15, 2)             % [2 3]  — first 2 matches
```

**`find` vs logical indexing:**
```matlab
% Equivalent — get the values above 25:
v(v > 25)              % logical indexing (returns values)
v(find(v > 25))        % find (returns indices, then index)
```

> Use **logical indexing** when you want values. Use **`find`** when you need the positions themselves.

---

<!-- Slide 19 -->
## Practical Example — Sine Wave

Combine `linspace`, element-wise math, and vector functions:

```matlab
%% Sine Wave Analysis

t = linspace(0, 2*pi, 100);   % 100 time points
y = sin(t);                    % apply sin to every element

% Basic statistics
fprintf('Min value:  %.4f\n', min(y))
fprintf('Max value:  %.4f\n', max(y))
fprintf('Mean value: %.4f\n', mean(y))

% Find the peak
[peak_val, peak_idx] = max(y);
fprintf('Peak: %.4f at t = %.4f\n', peak_val, t(peak_idx))

% Count samples above 0.5
above_half = sum(y > 0.5);
fprintf('Samples above 0.5: %d\n', above_half)
```

**Output:**
```
Min value:  -1.0000
Max value:   1.0000
Mean value:  0.0000
Peak: 1.0000 at t = 1.5866
Samples above 0.5: 33
```

---

<!-- Slide 20 -->
## Practical Example — Temperature Data

```matlab
%% Daily temperature analysis

temps = [18, 22, 25, 30, 27, 20, 15, 12, 19, 24, 28, 31];

fprintf('=== Temperature Report ===\n')
fprintf('Days recorded:   %d\n',    numel(temps))
fprintf('Mean temp:       %.1f C\n', mean(temps))
fprintf('Hottest day:     %.1f C\n', max(temps))
fprintf('Coldest day:     %.1f C\n', min(temps))
fprintf('Std deviation:   %.2f C\n', std(temps))

% Classify days
hot_days  = sum(temps > 27);
cold_days = sum(temps < 18);
fprintf('\nHot days (>27):  %d\n', hot_days)
fprintf('Cold days (<18): %d\n', cold_days)

% Values on hot days
fprintf('Hot day temps: ')
disp(temps(temps > 27))   % [30 28 31]
```

---

<!-- Slide 21 -->
## Built-in Functions Applied Element-wise

Mathematical functions applied to a vector operate on **every element**:

```matlab
angles = [0, pi/6, pi/4, pi/3, pi/2];

sin(angles)    % [0  0.5  0.7071  0.8660  1.0000]
cos(angles)    % [1  0.8660  0.7071  0.5  0]
abs(angles)    % same (all already non-negative)

data = [1, 4, 9, 16, 25];
sqrt(data)     % [1 2 3 4 5]

values = [-3, -1, 0, 2, 5];
abs(values)    % [3 1 0 2 5]
sign(values)   % [-1 -1 0 1 1]
```

**Round functions on arrays:**
```matlab
x = [1.2, 2.5, 3.7, 4.1];
floor(x)   % [1 2 3 4]
ceil(x)    % [2 3 4 5]
round(x)   % [1 3 4 4]
fix(x)     % [1 2 3 4]  (truncate toward zero)
```

---

<!-- Slide 22 -->
## Vector Operations Summary Table

| Operation | Syntax | Example | Result |
|-----------|--------|---------|--------|
| Element multiply | `a .* b` | `[1,2] .* [3,4]` | `[3 8]` |
| Element divide | `a ./ b` | `[6,8] ./ [2,4]` | `[3 2]` |
| Element power | `a .^ n` | `[2,3] .^ 2` | `[4 9]` |
| Add scalar | `a + c` | `[1,2] + 10` | `[11 12]` |
| Dot product | `dot(a,b)` | `dot([1,2],[3,4])` | `11` |
| Transpose | `a'` | `[1,2,3]'` | column vector |
| Concatenate | `[a, b]` | `[1,2], [3,4]` | `[1 2 3 4]` |
| Length | `length(a)` | `length([1,2,3])` | `3` |
| Sum | `sum(a)` | `sum([1,2,3])` | `6` |
| Sort | `sort(a)` | `sort([3,1,2])` | `[1 2 3]` |

---

<!-- Slide 23 -->
## Common Mistakes / Pitfalls

1. **0-based indexing** — MATLAB starts at 1, not 0
   ```matlab
   v(0)    % ERROR: index must be >= 1
   v(1)    % correct: first element
   ```

2. **Forgetting `.` for element-wise operations**
   ```matlab
   [1,2,3] * [4,5,6]      % ERROR: matrix multiply fails
   [1,2,3] .* [4,5,6]     % correct: [4 10 18]
   ```

3. **`length` vs `numel` vs `size`**
   ```matlab
   m = [1 2 3; 4 5 6];   % 2×3 matrix
   length(m)    % 3  — largest dimension (NOT total elements!)
   numel(m)     % 6  — total elements
   size(m)      % [2 3]
   ```

4. **Row vs column vector mismatch** — operations between a row and column vector broadcast or error depending on context; be explicit with `'` (transpose)

5. **Growing a vector in a loop** — pre-allocate instead of appending for performance:
   ```matlab
   v = zeros(1, 1000);   % pre-allocate
   for k = 1:1000, v(k) = k^2; end
   ```

---

<!-- Slide 24 -->
## Quick Reference — Vector Operations

| Category | Function/Syntax | What it does |
|----------|----------------|-------------|
| **Create** | `1:n`, `a:s:b`, `linspace(a,b,n)` | Generate sequences |
| **Index** | `v(i)`, `v(end)`, `v(i:j)` | Access elements |
| **Size** | `length(v)`, `numel(v)`, `size(v)` | Dimensions |
| **Math** | `v .* w`, `v ./ w`, `v .^ n` | Element-wise ops |
| **Aggregate** | `sum`, `prod`, `min`, `max`, `mean`, `std` | Statistics |
| **Sort** | `sort(v)`, `sort(v,'descend')` | Ordering |
| **Find** | `find(v > c)` | Indices of matches |
| **Filter** | `v(v > c)` | Values matching condition |
| **Count** | `sum(v > c)` | How many match |
| **Modify** | `v(v < 0) = 0` | Replace by condition |
| **Shape** | `v'` (transpose), `v(:)` (to column) | Reshape |
| **Combine** | `[a, b]` (horizontal), `[a; b]` (vertical) | Concatenate |

---

<!-- Slide 25 -->
## Exercises Overview

### Exercise 1 — Even Numbers & Statistics
Generate a vector of even numbers from 2 to 50 using the colon operator.
Compute and print: max, min, mean, std, and count of numbers above 30.

---

### Exercise 2 — Scores Analysis with Logical Indexing
Given a vector of 10 student scores (mix of values between 40 and 100):
- Print all scores above 80
- Count failing scores (below 60)
- Replace failing scores with exactly 60 (clamp from below)
- Print the updated scores and the new mean

---

### Exercise 3 — linspace + Sine Wave, Find Peak
Create 200 points from 0 to 4π using `linspace`.
Compute `y = sin(t)`.
Find and print the index and value of the maximum.
Find all indices where `y > 0.9` and print how many there are.

---

<!-- Slide 26 -->
## Exercise 1 — Worked Solution

```matlab
%% Exercise 1: Even Numbers 2–50

evens = 2:2:50;    % [2, 4, 6, ..., 50]

fprintf('=== Even Numbers 2 to 50 ===\n')
fprintf('Count:  %d\n',   numel(evens))
fprintf('Max:    %d\n',   max(evens))
fprintf('Min:    %d\n',   min(evens))
fprintf('Mean:   %.1f\n', mean(evens))
fprintf('Std:    %.4f\n', std(evens))

above30 = sum(evens > 30);
fprintf('Above 30: %d values\n', above30)
fprintf('Values:   ')
disp(evens(evens > 30))
```

**Output:**
```
=== Even Numbers 2 to 50 ===
Count:  25
Max:    50
Min:    2
Mean:   26.0
Std:    14.7902
Above 30: 10 values
Values:   32   34   36   38   40   42   44   46   48   50
```

---

<!-- Slide 27 -->
## Exercise 3 — Worked Solution

```matlab
%% Exercise 3: Sine Wave Peak Analysis

t = linspace(0, 4*pi, 200);
y = sin(t);

% Peak detection
[peak_val, peak_idx] = max(y);
fprintf('Peak value: %.6f\n', peak_val)
fprintf('Peak index: %d\n',   peak_idx)
fprintf('Peak time:  %.4f\n', t(peak_idx))

% Count samples above 0.9
count_high = sum(y > 0.9);
fprintf('Samples with y > 0.9: %d\n', count_high)

% Indices where y > 0.9
high_idx = find(y > 0.9);
fprintf('First index above 0.9: %d\n', high_idx(1))
fprintf('Last  index above 0.9: %d\n', high_idx(end))
```

---

<!-- Slide 28 -->
## Key Takeaways

1. **Vectors are the foundation of MATLAB** — a scalar is just a 1×1 vector. Understanding vectors unlocks matrices, operations, and plotting.

2. **Use `:` for integer sequences and `linspace` for plotting grids** — colon specifies the step; linspace specifies the count. Both are essential tools.

3. **MATLAB uses 1-based indexing** — the first element is `v(1)`, not `v(0)`. Use the `end` keyword to reference the last element without knowing the length.

4. **Always use `.` for element-wise arithmetic on arrays** — `.*`, `./`, `.^` apply the operation to each element pair. Using `*` on row/column vectors performs matrix multiplication.

5. **Logical indexing replaces many loops** — `v(v > threshold)` is concise, readable, and fast. Use `sum(condition)` to count matching elements.

6. **Know your size functions** — `length` returns the largest dimension; `numel` returns the total element count; `size` returns rows and columns. Use the right one for your task.

7. **Vectorized code is faster and cleaner** — rather than looping over elements, apply functions and operators directly to vectors. This is the idiomatic MATLAB style.
