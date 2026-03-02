---
marp: true
theme: default
paginate: true
backgroundColor: #ffffff
---

# Week 6: Loops
## for, while, break, continue

**MATLAB for Engineers**
Lab 06 — Repeating Actions Efficiently

---

## Agenda

1. Why Loops?
2. for Loop Syntax
3. for Loop Examples
4. Iterating over Vectors and Cell Arrays
5. while Loop Syntax
6. while Loop Examples
7. for vs while — When to Use Each
8. break — Exit Early
9. continue — Skip One Iteration
10. Nested Loops — Multiplication Table
11. Pre-allocation — The Golden Rule
12. Why Pre-allocation Matters (Performance)
13. The Collatz Sequence — Real-world while Loop
14. Vectorization — The MATLAB Way
15. When You Must Use a Loop
16. Common Mistakes
17. Quick Reference
18. Exercises Overview
19. Key Takeaways

---

## Why Loops?

Loops let you **repeat an action** without writing it out every time.

```matlab
% Without a loop — tedious and doesn't scale:
fprintf('Line %d\n', 1)
fprintf('Line %d\n', 2)
fprintf('Line %d\n', 3)
% ... what if you need 1000 lines?

% With a loop — scales to any size:
for i = 1:1000
    fprintf('Line %d\n', i)
end
```

When you need loops:
- Process **every element** of a vector or matrix
- Repeat a calculation a **known number of times** (for)
- Repeat until a **condition changes** (while)
- Build sequences where each value **depends on the previous** one

---

## for Loop Syntax

The `for` loop iterates over every value in a range or vector:

```matlab
for variable = start : step : stop
    % loop body — executes once per value
end
```

- `variable` takes each value from `start` to `stop` with increment `step`
- `step` defaults to `1` if omitted: `for i = 1:10`
- `step` can be negative for counting down: `for i = 10:-1:1`
- `end` (lowercase) is **required** — it closes the loop
- The loop variable can be **any name** — `i`, `k`, `idx`, `row`, etc.

```matlab
for i = 1:5             % i = 1, 2, 3, 4, 5
for k = 0:2:10          % k = 0, 2, 4, 6, 8, 10
for j = 10:-1:1         % j = 10, 9, 8, ..., 1
for t = 0:0.1:1.0       % t = 0.0, 0.1, 0.2, ..., 1.0
```

---

## for Loop Examples

```matlab
% Example 1: Count from 1 to 5
for i = 1:5
    fprintf('i = %d\n', i)
end

% Example 2: Sum of integers 1 to 100
total = 0;
for k = 1:100
    total = total + k;
end
fprintf('Sum 1 to 100 = %d\n', total)   % 5050

% Example 3: Count down from 5 to 1
for n = 5:-1:1
    fprintf('Countdown: %d\n', n)
end
disp('Liftoff!')

% Example 4: Sum of even numbers up to 20
even_sum = 0;
for k = 2:2:20
    even_sum = even_sum + k;
end
fprintf('Sum of evens: %d\n', even_sum)  % 110
```

---

## Iterating over Vectors and Cell Arrays

Loop over a **numeric vector** directly:

```matlab
grades = [85, 92, 78, 96, 65];

total = 0;
for g = grades          % g takes each value: 85, 92, 78, 96, 65
    total = total + g;
end
fprintf('Average: %.1f\n', total / length(grades))
```

Loop over a **cell array** (use index, not direct iteration):

```matlab
fruits = {'apple', 'banana', 'cherry', 'date'};

for j = 1:length(fruits)
    fprintf('Fruit %d: %s\n', j, fruits{j})
end
```

Output:
```
Fruit 1: apple
Fruit 2: banana
Fruit 3: cherry
Fruit 4: date
```

---

## while Loop Syntax

The `while` loop runs as long as a condition remains true:

```matlab
while condition
    % loop body
    % MUST update something that affects the condition!
end
```

Key rules:
- Condition is evaluated **before** each iteration
- If condition is false at the start, the body **never runs**
- You **must** update a variable that affects the condition
- Forgetting the update causes an **infinite loop** — use Ctrl+C to stop

```matlab
% Dangerous — infinite loop:
x = 1;
while x > 0
    x = x + 1;   % x always positive, loop never ends!
end

% Correct — condition will eventually become false:
x = 1;
while x < 100
    x = x * 2;   % x grows until it exceeds 100
end
```

---

## while Loop Examples

```matlab
% Example 1: Countdown
n = 5;
while n > 0
    fprintf('Countdown: %d\n', n)
    n = n - 1;   % update: n decreases each iteration
end
disp('Done!')

% Example 2: First power of 2 greater than 1000
p = 1;
count = 0;
while p <= 1000
    p = p * 2;
    count = count + 1;
end
fprintf('2^%d = %d (first power of 2 > 1000)\n', count, p)
% Output: 2^10 = 1024

% Example 3: Read until a valid value
x = -1;
while x < 0 || x > 100
    x = input('Enter a value between 0 and 100: ');
end
fprintf('Valid input: %d\n', x)
```

---

## for vs while — When to Use Each

Choose the right loop for the job:

| Situation | Use | Reason |
|-----------|-----|--------|
| Known number of iterations | `for` | Clean, explicit range |
| Iterate over each element of a vector | `for` | Natural index stepping |
| Run until a condition changes | `while` | Condition-driven stopping |
| Unknown number of steps | `while` | Can't write a fixed range |
| Convergence / tolerance loops | `while` | Stop when error is small enough |
| Reading until user quits | `while` | Open-ended repetition |

```matlab
% Clear case for for: process each student
for i = 1:num_students; process(student(i)); end

% Clear case for while: iterate to convergence
while abs(error) > tolerance
    error = update(error);
end
```

---

## break — Exit Early

`break` immediately **exits the innermost loop**, skipping all remaining iterations:

```matlab
% Find the first element greater than 7
v = [2, 5, 9, 3, 1, 8];
found = -1;

for i = 1:length(v)
    if v(i) > 7
        found = v(i);
        fprintf('Found %d at index %d\n', found, i)
        break       % no need to check the rest
    end
end

% Also works in while loops:
n = 1;
while true       % infinite loop structure
    if n^2 > 500
        break    % exits when condition is met
    end
    n = n + 1;
end
fprintf('Smallest n where n^2 > 500: n = %d\n', n)
```

---

## continue — Skip One Iteration

`continue` **jumps to the next iteration**, skipping the rest of the current one:

```matlab
% Print only odd numbers from 1 to 10
for i = 1:10
    if mod(i, 2) == 0
        continue    % skip even numbers, jump to next i
    end
    fprintf('Odd: %d\n', i)
end
% Output: 1  3  5  7  9

% Skip negative values when processing
data = [3, -1, 7, -5, 2, 9, -3, 4];
total = 0;
count = 0;
for k = 1:length(data)
    if data(k) < 0
        continue    % skip negative values
    end
    total = total + data(k);
    count = count + 1;
end
fprintf('Mean of positive values: %.2f\n', total/count)
```

---

## Nested Loops — Multiplication Table

Loops can be **nested** inside other loops. The inner loop completes fully for each iteration of the outer loop:

```matlab
% Build and display a 3×3 multiplication table
for row = 1:3
    for col = 1:3
        fprintf('%4d', row * col)   % print value with 4-char width
    end
    fprintf('\n')   % newline after each row
end
```

Output:
```
   1   2   3
   2   4   6
   3   6   9
```

Nested loops also work for filling matrices:

```matlab
N = 4;
M = zeros(N, N);
for i = 1:N
    for j = 1:N
        M(i,j) = i + j - 1;   % fill based on position
    end
end
```

---

## Pre-allocation — The Golden Rule

**Always pre-allocate arrays before filling them in a loop.**

Growing an array dynamically forces MATLAB to copy the entire array on every iteration — this is very slow for large arrays:

```matlab
N = 10000;

% BAD — grows dynamically, copies array each time:
result = [];
for i = 1:N
    result(end+1) = i^2;   % reallocates memory every iteration
end

% GOOD — allocate the full array once, then fill it:
result = zeros(1, N);      % allocate once: 10000 elements
for i = 1:N
    result(i) = i^2;       % just assign — no reallocation
end
```

**Rule:** If you know the final size of the output array, always create it with `zeros(M, N)`, `ones(M, N)`, or `NaN(M, N)` before the loop starts.

---

## Why Pre-allocation Matters — Timing

Demonstrate the performance difference with `tic` / `toc`:

```matlab
N = 100000;

% Time the BAD approach:
tic
result_bad = [];
for i = 1:N
    result_bad(end+1) = sqrt(i);
end
t_bad = toc;
fprintf('Without pre-allocation: %.3f seconds\n', t_bad)

% Time the GOOD approach:
tic
result_good = zeros(1, N);
for i = 1:N
    result_good(i) = sqrt(i);
end
t_good = toc;
fprintf('With pre-allocation:    %.3f seconds\n', t_good)

fprintf('Speedup: %.1f×\n', t_bad / t_good)
% Typical result: 10× to 100× faster with pre-allocation
```

---

## The Collatz Sequence — Real-world while Loop

The Collatz conjecture: starting from any positive integer, apply these rules repeatedly until you reach 1:
- If n is **even**: divide by 2
- If n is **odd**: multiply by 3 and add 1

```matlab
n = 27;
seq = n;       % store the sequence

while n ~= 1
    if mod(n, 2) == 0
        n = n / 2;
    else
        n = 3*n + 1;
    end
    seq(end+1) = n;   % append to sequence
end

fprintf('Starting from 27: %d steps to reach 1\n', length(seq))
fprintf('Maximum value reached: %d\n', max(seq))

% Plot the sequence
plot(seq);  title('Collatz Sequence Starting from 27')
xlabel('Step');  ylabel('Value')
```

---

## Fibonacci Numbers Using a for Loop

A classic sequence where each term is the sum of the two before it:

```matlab
N = 20;   % generate first 20 Fibonacci numbers
fib = zeros(1, N);   % pre-allocate
fib(1) = 1;
fib(2) = 1;

for k = 3:N
    fib(k) = fib(k-1) + fib(k-2);
end

disp(fib)
% 1 1 2 3 5 8 13 21 34 55 89 144 233 377 610 987 1597 2584 4181 6765

% Find the first Fibonacci number greater than 100:
idx = find(fib > 100, 1);   % index of first match
fprintf('First Fibonacci > 100: fib(%d) = %d\n', idx, fib(idx))
```

This loop **must** use a for loop because each value depends on the two previous values — it cannot be vectorized directly.

---

## Vectorization — The MATLAB Way

In MATLAB, **vectorized operations are faster and shorter** than loops:

```matlab
% Sum integers 1 to 100
% Loop version:
s = 0;
for i = 1:100; s = s + i; end

% Vectorized (preferred):
s = sum(1:100);   % one line, much faster

% Compute sqrt of each element
N = 10000;
v = 1:N;

% Loop version:
result = zeros(1,N);
for i = 1:N; result(i) = sqrt(v(i)); end

% Vectorized (preferred):
result = sqrt(v);   % MATLAB applies sqrt to every element
```

Whenever possible, replace loops with built-in functions like `sum`, `cumsum`, `sqrt`, `sin`, `exp`, and arithmetic operations on whole arrays.

---

## When You Must Use a Loop

Some computations **cannot be vectorized** and require explicit loops:

**1. Each iteration depends on the previous result:**
```matlab
% Numerical integration (Euler method) — depends on previous step
y(1) = 1;
for k = 1:N-1
    y(k+1) = y(k) + h * f(t(k), y(k));
end
```

**2. Unknown number of iterations:**
```matlab
% Newton's method — stop when converged
x = x0;
while abs(f(x)) > tolerance
    x = x - f(x)/df(x);
end
```

**3. Building sequences where length is unknown:**
```matlab
% Collatz — can't know length in advance
seq = [n];
while n ~= 1; ...; seq(end+1) = n; end
```

---

## Loop Control Flow Summary

```matlab
% break: exit the loop immediately
for i = 1:10
    if i == 5; break; end
    disp(i)
end
% prints 1 2 3 4, then exits

% continue: skip to next iteration
for i = 1:10
    if mod(i,2) == 0; continue; end
    disp(i)
end
% prints 1 3 5 7 9

% break in while loop
x = 1;
while true
    x = x * 2;
    if x > 100; break; end
end
% first power of 2 > 100: x = 128

% continue in while loop
n = 0;
while n < 20
    n = n + 1;
    if mod(n, 3) == 0; continue; end
    fprintf('%d ', n)
end
% prints numbers 1-20 that are not multiples of 3
```

---

## Common Mistakes

**1. Infinite while loop — forgot to update the condition**
```matlab
x = 1;
while x < 10
    disp(x)
    % forgot: x = x + 1;  <-- loop runs forever!
end
```

**2. Using `i` or `j` as loop variables**
```matlab
% In MATLAB, i and j are the imaginary unit: sqrt(-1)
for i = 1:5   % shadows the built-in i — can cause subtle bugs
% Better: use k, n, idx, row, col
for k = 1:5
```

**3. Off-by-one errors**
```matlab
v = [10, 20, 30, 40, 50];
for i = 1:length(v)-1    % iterate 1 to 4 (pairs)
    diff = v(i+1) - v(i);
end
% Using 1:length(v) then accessing v(i+1) would error on last step
```

**4. Dynamic array growth inside a loop**
```matlab
result = [];
for i = 1:N; result(end+1) = i; end   % slow!
% Fix: result = zeros(1,N); then result(i) = i;
```

---

## Quick Reference

**for loop:**
```matlab
for var = start:step:stop
    % body
end
```

**while loop:**
```matlab
while condition
    % body (must update condition!)
end
```

**break and continue:**
```matlab
break      % exit loop immediately
continue   % skip to next iteration
```

**Pre-allocation pattern:**
```matlab
result = zeros(1, N);    % allocate first
for i = 1:N
    result(i) = f(i);    % fill in
end
```

**Useful tools inside loops:**
| Function | Purpose |
|----------|---------|
| `mod(n, k)` | remainder of n/k |
| `tic` / `toc` | measure elapsed time |
| `length(v)` | number of elements |
| `numel(A)` | total elements in array |

---

## Running Totals and Accumulators

A common loop pattern is building a running total or accumulating results:

```matlab
% Running sum with history
N = 10;
values = rand(1, N) * 100;   % 10 random values 0-100
cumulative = zeros(1, N);    % pre-allocate
running_total = 0;

for k = 1:N
    running_total = running_total + values(k);
    cumulative(k) = running_total;
end

fprintf('Final total: %.2f\n', running_total)
fprintf('Running average at step 5: %.2f\n', cumulative(5)/5)

% Note: MATLAB has a built-in for this:
cumulative_builtin = cumsum(values);
% Both give the same result — but understanding the loop version
% is essential before relying on the built-in
```

The accumulator pattern appears in integration, signal processing, and statistics.

---

## Newton's Method — Convergence Loop

A classic while loop: iterate until the result converges to within a tolerance:

```matlab
% Solve x^2 - 2 = 0 using Newton's method (find sqrt(2))
% f(x) = x^2 - 2,  f'(x) = 2x
% Update: x_new = x - f(x)/f'(x) = x - (x^2-2)/(2x)

x = 1.0;           % initial guess
tolerance = 1e-10; % stop when change is this small
max_iter = 50;     % safety limit
iter = 0;

while true
    x_new = x - (x^2 - 2) / (2 * x);
    iter = iter + 1;

    if abs(x_new - x) < tolerance
        break
    end
    if iter >= max_iter
        warning('Did not converge in %d iterations', max_iter)
        break
    end
    x = x_new;
end

fprintf('sqrt(2) ≈ %.15f  (after %d iterations)\n', x_new, iter)
fprintf('Error: %.2e\n', abs(x_new - sqrt(2)))
```

---

## Processing Matrix Rows and Columns with Loops

Loops pair naturally with matrices when row-by-row or column-by-column processing is needed:

```matlab
M = magic(4);   % 4×4 magic square

[nrows, ncols] = size(M);

% Process each row
fprintf('Row sums:\n')
for r = 1:nrows
    row_sum = sum(M(r, :));
    fprintf('  Row %d: %d\n', r, row_sum)
end

% Process each column
fprintf('Column means:\n')
for c = 1:ncols
    col_mean = mean(M(:, c));
    fprintf('  Col %d: %.2f\n', c, col_mean)
end

% Find the row index of the maximum value in each column
fprintf('Row of max per column:\n')
for c = 1:ncols
    [~, idx] = max(M(:, c));   % ~ discards the max value itself
    fprintf('  Col %d: max at row %d\n', c, idx)
end
```

---

## do-while Pattern in MATLAB

MATLAB has no `do...while` construct, but you can simulate one with `while true` and `break`:

```matlab
% Standard do-while: execute body at least once, then check condition
% MATLAB idiom:
while true
    % --- body executes here ---
    n = input('Enter a positive number: ');
    fprintf('You entered: %d\n', n)
    % --- check condition at end ---
    if n > 0
        break   % exit if condition is satisfied
    end
    disp('Invalid — must be positive. Try again.')
end

fprintf('Accepted value: %d\n', n)
```

This is equivalent to C's `do { ... } while (!condition);`. The body always runs at least once, and the loop continues until the user provides valid input.

Use this pattern when the loop body must run before the exit condition can be tested.

---

## Bubble Sort — Classic Nested Loop Algorithm

Sorting illustrates how nested loops and conditional logic combine:

```matlab
v = [64, 34, 25, 12, 22, 11, 90];
n = length(v);

% Outer loop: n-1 passes needed
for pass = 1:n-1
    % Inner loop: compare adjacent pairs
    for k = 1:n-pass
        if v(k) > v(k+1)
            % Swap v(k) and v(k+1)
            temp    = v(k);
            v(k)    = v(k+1);
            v(k+1)  = temp;
        end
    end
end

disp(v)   % [11  12  22  25  34  64  90]
```

The inner loop shrinks by 1 each pass because the largest unsorted element "bubbles" to its final position. Total comparisons: O(n²) — note how `sort(v)` (vectorized) is much faster for large arrays.

---

## Loop Efficiency: tic/toc Profiling

Always measure before optimizing. Use `tic` and `toc` to time sections of code:

```matlab
N = 50000;

% Method 1: loop with dynamic growth
tic
v1 = [];
for k = 1:N
    v1(end+1) = k^2;
end
t1 = toc;

% Method 2: loop with pre-allocation
tic
v2 = zeros(1, N);
for k = 1:N
    v2(k) = k^2;
end
t2 = toc;

% Method 3: vectorized
tic
v3 = (1:N).^2;
t3 = toc;

fprintf('Dynamic growth:  %.4f s\n', t1)
fprintf('Pre-allocated:   %.4f s\n', t2)
fprintf('Vectorized:      %.4f s\n', t3)
fprintf('Speedup (vec vs dynamic): %.0f×\n', t1/t3)
```

---

## Searching with Loops vs Built-ins

Implement a linear search, then compare to MATLAB's built-in tools:

```matlab
data = [15, 8, 42, 3, 27, 8, 99, 42];
target = 42;

% Manual linear search:
found_at = [];
for k = 1:length(data)
    if data(k) == target
        found_at(end+1) = k;   % collect all positions
    end
end
fprintf('Found %d at indices: ', target)
disp(found_at)   % [3  8]

% MATLAB built-in (vectorized — preferred):
indices = find(data == target)   % [3  8]

% Find first occurrence only:
first = find(data == target, 1)   % 3

% Find minimum and its location:
[min_val, min_idx] = min(data)    % min_val=3, min_idx=4
```

---

## Error Handling Inside Loops: try/catch

When a loop processes many items, one failure should not stop all processing:

```matlab
data = {4, -9, 16, 'bad', 25, 0, 36};
results = nan(1, length(data));    % pre-allocate with NaN

for k = 1:length(data)
    try
        val = data{k};
        if ~isnumeric(val)
            error('Not a number')
        end
        if val < 0
            error('Cannot take sqrt of negative number')
        end
        results(k) = sqrt(val);
    catch err
        fprintf('Item %d failed: %s\n', k, err.message)
        % results(k) remains NaN
    end
end

fprintf('Results: ')
disp(results)   % [2  NaN  4  NaN  5  0  6]
fprintf('Successful: %d of %d\n', sum(~isnan(results)), length(data))
```

---

## Exercises Overview

**Exercise 1 — Factorial with for**
Compute the factorial of 10 using a `for` loop. Do not use the built-in `factorial()` function. Verify your result with `factorial(10)`.

**Exercise 2 — Find n² > 500 with while**
Use a `while` loop to find the smallest positive integer `n` such that `n^2 > 500`. Print both `n` and `n^2`.

**Exercise 3 — Build a Matrix with Nested Loops**
Create a 5×5 matrix `M` where `M(i, j) = i + j`. Use nested `for` loops and pre-allocate the matrix with `zeros(5, 5)` before the loop.

**Exercise 4 — Fibonacci Sequence**
Generate the first 20 Fibonacci numbers using a `for` loop with pre-allocation. Then use a `while` loop (or `find`) to determine which is the first Fibonacci number greater than 100. Print its value and its position in the sequence.

---

## Key Takeaways

1. **Use `for` when the number of iterations is known; use `while` when you run until a condition changes.** Choosing the right loop type makes code clearer and prevents bugs.

2. **Always pre-allocate arrays before filling them in a loop.** Dynamic growth with `result(end+1) = ...` forces MATLAB to copy the entire array on every step. Pre-allocating with `zeros(1, N)` gives 10–100× speedup for large arrays.

3. **`break` exits the loop immediately; `continue` skips to the next iteration.** Use them to avoid unnecessary computation and write cleaner logic.

4. **Vectorize whenever possible.** Replace `for i = 1:N; s = s + v(i); end` with `s = sum(v)`. Vectorized code is shorter, faster, and more readable.

5. **Avoid using `i` and `j` as loop variable names.** In MATLAB, `i` and `j` are the imaginary unit. Use `k`, `n`, `idx`, `row`, or `col` to avoid subtle complex-number bugs.
