# Lab 06: Loops

**Estimated Time:** 75–90 minutes | **Points:** 10

---

## A. Overview

Loops are the mechanism by which a program performs repetitive work. Instead of writing out the same code fifty times, you write it once inside a loop body and let the loop engine handle the repetition. MATLAB provides two fundamental loop constructs: `for` loops, which iterate a fixed number of times over a sequence, and `while` loops, which repeat as long as a condition remains true.

This lab goes beyond simple loop syntax. You will learn when to use each loop type, how to control loop flow with `break` and `continue`, how nested loops build 2D structures, and — crucially — why **pre-allocating** output arrays before a loop is a professional practice that dramatically improves performance in MATLAB. The lab concludes with two classic algorithmic applications: generating Fibonacci numbers and tracing the Collatz sequence.

---

## B. Learning Objectives

- [ ] Write syntactically correct `for` loops using both index ranges and vector iteration
- [ ] Write `while` loops with a clear termination condition
- [ ] Use `break` to exit a loop early and `continue` to skip iterations
- [ ] Build a 2D matrix using nested `for` loops
- [ ] Explain why pre-allocation improves performance and implement it correctly with `zeros()`
- [ ] Generate the Collatz sequence using a `while` loop
- [ ] Complete four exercises: factorial, threshold search, matrix builder, Fibonacci sequence

---

## C. Prerequisites

| Tool / Concept | Check Command | Expected Output |
|---|---|---|
| MATLAB installed | `ver` | Lists MATLAB version |
| Labs 01–05 completed | Review notes | Variables, vectors, matrices, conditionals understood |
| Colon operator | Type `1:5` | `ans = 1 2 3 4 5` |
| `length()` function | Type `length([10 20 30])` | `ans = 3` |
| Lab folder structure | `ls ~/MATLAB_LABS/lab06_loops/` | `starter_code/  expected_output/  submission/` |

---

## D. Setup

1. Set your working directory:
   ```matlab
   cd ~/MATLAB_LABS/lab06_loops/starter_code
   ```

2. Open both scripts:
   ```matlab
   edit loops_demo.m
   edit exercises.m
   ```

3. Run the demo to confirm it works:
   ```matlab
   run loops_demo.m
   ```

4. Open expected output for reference:
   ```
   expected_output/demo_output.txt
   expected_output/exercises_expected.txt
   ```

5. Time a loop with pre-allocation vs without using `tic/toc`:
   ```matlab
   % WITHOUT pre-allocation (slow — each iteration resizes the array)
   tic
   v = [];
   for i = 1:100000
       v(end+1) = i^2;
   end
   t1 = toc;
   fprintf('Without pre-allocation: %.4f s\n', t1)

   % WITH pre-allocation (fast — memory already reserved)
   tic
   v = zeros(1, 100000);
   for i = 1:100000
       v(i) = i^2;
   end
   t2 = toc;
   fprintf('With pre-allocation:    %.4f s\n', t2)
   fprintf('Speedup: %.1fx\n', t1/t2)
   ```

---

## E. Tasks

---

### Task 1: for Loops

**Concept:**

A `for` loop iterates over a sequence of values. In MATLAB, the sequence is most commonly a range like `1:n` or an explicit vector. On each iteration, the loop variable takes the next value in the sequence and the body executes once.

**Syntax:**
```matlab
for variable = sequence
    % loop body — executes once per value in sequence
end
```

The sequence can be:
- A range: `1:10`, `0:2:20`, `10:-1:1`
- An explicit vector: `[2 5 11 17]`
- The columns of a matrix (advanced)

**MATLAB Commands:**

```matlab
% --- Task 1: for Loops ---
fprintf('=== Task 1: for Loops ===\n\n')

% Basic counting loop
fprintf('Counting 1 to 5:\n')
for i = 1:5
    fprintf('  i = %d\n', i)
end
fprintf('\n')

% Sum of 1 through 100 (classic exercise)
total = 0;
for i = 1:100
    total = total + i;
end
fprintf('Sum of 1 to 100 = %d  (formula gives %d)\n\n', total, 100*101/2)

% Step other than 1: even numbers only
fprintf('Even numbers from 2 to 10:\n')
for k = 2:2:10
    fprintf('  %d', k)
end
fprintf('\n\n')

% Counting down
fprintf('Countdown: ')
for k = 5:-1:1
    fprintf('%d ', k)
end
fprintf('Liftoff!\n\n')

% Iterating over an explicit vector
primes_small = [2, 3, 5, 7, 11, 13];
fprintf('Squares of small primes:\n')
for p = primes_small
    fprintf('  %2d^2 = %d\n', p, p^2)
end
fprintf('\n')

% Iterating over a cell array of strings (common pattern)
names = {'Alice', 'Bob', 'Carol'};
for i = 1:length(names)
    fprintf('Hello, %s!\n', names{i})
end
fprintf('\n')
```

**Expected Output:**

```
=== Task 1: for Loops ===

Counting 1 to 5:
  i = 1
  i = 2
  i = 3
  i = 4
  i = 5

Sum of 1 to 100 = 5050  (formula gives 5050)

Even numbers from 2 to 10:
  2  4  6  8  10

Countdown: 5 4 3 2 1 Liftoff!

Squares of small primes:
   2^2 = 4
   3^2 = 9
   5^2 = 25
   7^2 = 49
  11^2 = 121
  13^2 = 169

Hello, Alice!
Hello, Bob!
Hello, Carol!
```

**Analysis Questions:**

1. What is the value of the loop variable `i` after the loop `for i = 1:5` completes? Does it still exist in the workspace?
2. What happens if you write `for i = 5:1`? Does the loop body execute at all?
3. Can you modify the loop variable `i` inside the loop body? What effect does it have?
4. MATLAB vectors can be iterated directly. What does `for v = [1 4 9 16]` produce as values of `v` each iteration?
5. How would you iterate over each row of a matrix? What about each column?

**Save output:**

```matlab
diary task1_output.txt
% run commands
diary off
```

---

### Task 2: while Loops

**Concept:**

A `while` loop repeats as long as its condition remains true. Unlike a `for` loop where the number of iterations is known in advance, a `while` loop runs an unknown number of times — it stops when the condition becomes false. This makes `while` ideal for:
- Searching (stop when you find it)
- Convergence (stop when a value is close enough)
- User input (stop when valid input received)
- Counting without knowing the bound ahead of time

**Warning:** Always ensure the loop condition eventually becomes false. An infinite loop hangs MATLAB. If you suspect an infinite loop, press `Ctrl+C` to interrupt.

**MATLAB Commands:**

```matlab
% --- Task 2: while Loops ---
fprintf('=== Task 2: while Loops ===\n\n')

% Countdown using while
fprintf('Countdown with while:\n')
count = 5;
while count > 0
    fprintf('  %d\n', count)
    count = count - 1;   % CRITICAL: update the condition variable!
end
fprintf('  Liftoff!\n\n')

% Find the first power of 2 that exceeds 1000
power = 1;
exponent = 0;
while power <= 1000
    exponent = exponent + 1;
    power = power * 2;
end
fprintf('First power of 2 exceeding 1000: 2^%d = %d\n\n', exponent, power)

% Newton's method: integer square root approximation
% Find x such that x^2 is close to target
target = 50;
x = target / 2;   % initial guess
tolerance = 1e-6;
iterations = 0;
while abs(x^2 - target) > tolerance
    x = (x + target/x) / 2;   % Newton-Raphson update
    iterations = iterations + 1;
end
fprintf('sqrt(%d) ≈ %.8f  (computed in %d iterations)\n', target, x, iterations)
fprintf('MATLAB sqrt(%d) = %.8f\n\n', target, sqrt(target))

% Guess accumulator: sum until total exceeds threshold
fprintf('Summing random numbers until total > 5:\n')
rng(7);
total = 0;
count = 0;
while total <= 5
    r = rand();
    total = total + r;
    count = count + 1;
    fprintf('  Added %.4f  ->  total = %.4f\n', r, total)
end
fprintf('Needed %d numbers to exceed 5.\n\n', count)
```

**Expected Output:**

```
=== Task 2: while Loops ===

Countdown with while:
  5
  4
  3
  2
  1
  Liftoff!

First power of 2 exceeding 1000: 2^10 = 1024

sqrt(50) ≈ 7.07106781  (computed in 6 iterations)
MATLAB sqrt(50) = 7.07106781

Summing random numbers until total > 5:
  (values vary with random seed — example below)
  Added 0.0760  ->  total = 0.0760
  Added 0.9271  ->  total = 1.0031
  ...
Needed X numbers to exceed 5.
```

**Analysis Questions:**

1. What is the danger of writing a `while true` loop? When is it appropriate to use one?
2. If you forget to update `count = count - 1` in the countdown loop, what happens?
3. In the power-of-2 loop, what is the value of `exponent` when `power` first exceeds 1000?
4. Can a `while` loop be rewritten as a `for` loop? If so, when is one preferred over the other?
5. What does MATLAB's `tic` and `toc` measure? How would you use them to time a `while` loop?

---

### Task 3: break and continue

**Concept:**

Two special keywords modify normal loop execution:

- `break` — immediately exits the innermost loop, regardless of the loop condition or remaining iterations
- `continue` — skips the rest of the current iteration and jumps to the next one

These are used to write loops that are cleaner and more efficient by avoiding unnecessary computation.

**MATLAB Commands:**

```matlab
% --- Task 3: break and continue ---
fprintf('=== Task 3: break and continue ===\n\n')

% continue: skip even numbers, print only odds
fprintf('Odd numbers from 1 to 15 (using continue to skip evens):\n')
for k = 1:15
    if mod(k, 2) == 0
        continue   % skip this iteration — go to next k
    end
    fprintf('  %d', k)
end
fprintf('\n\n')

% break: stop when we find the first multiple of 7 greater than 20
fprintf('First multiple of 7 greater than 20:\n')
for k = 21:100
    if mod(k, 7) == 0
        fprintf('  Found: %d\n\n', k)
        break   % exit the loop immediately
    end
end

% break in a while loop: exit when condition met mid-loop
fprintf('Searching for first element > 0.8 in random array:\n')
rng(3);
data = rand(1, 20);
for i = 1:length(data)
    if data(i) > 0.8
        fprintf('  Found data(%d) = %.4f > 0.8\n\n', i, data(i))
        break
    end
end

% continue: accumulate only positive numbers
fprintf('Sum of positive elements in [-3, 1, -2, 4, -1, 6, -5, 2]:\n')
values = [-3, 1, -2, 4, -1, 6, -5, 2];
pos_sum = 0;
for v = values
    if v <= 0
        continue   % skip negatives and zero
    end
    pos_sum = pos_sum + v;
    fprintf('  Added %d  ->  running sum = %d\n', v, pos_sum)
end
fprintf('Total of positives: %d\n\n', pos_sum)
```

**Expected Output:**

```
=== Task 3: break and continue ===

Odd numbers from 1 to 15 (using continue to skip evens):
  1  3  5  7  9  11  13  15

First multiple of 7 greater than 20:
  Found: 21

Searching for first element > 0.8 in random array:
  Found data(3) = 0.8213 > 0.8

Sum of positive elements in [-3, 1, -2, 4, -1, 6, -5, 2]:
  Added 1  ->  running sum = 1
  Added 4  ->  running sum = 5
  Added 6  ->  running sum = 11
  Added 2  ->  running sum = 13
Total of positives: 13
```

**Analysis Questions:**

1. In a nested loop, does `break` exit all loops or only the innermost one?
2. Is it possible to achieve the same result as `continue` using an `if` statement instead? Which style is cleaner?
3. What does the code `for k = 1:10; if k == 5; break; end; end` leave as the value of `k` in the workspace?
4. When is `break` preferable over adjusting the loop's range or while-condition?

---

### Task 4: Nested Loops

**Concept:**

A nested loop is a loop inside another loop. The inner loop runs completely for each single iteration of the outer loop. This is the natural way to build 2D structures (matrices) or process all pairs from two sequences.

When you have a nested loop, the total number of iterations is `(outer iterations) × (inner iterations)`. For large data, this can become very slow — which is why MATLAB's vectorized operations (which do the looping in optimized C code) are preferred whenever possible.

**MATLAB Commands:**

```matlab
% --- Task 4: Nested Loops ---
fprintf('=== Task 4: Nested Loops ===\n\n')

% Build a multiplication table using nested loops
n = 5;
fprintf('%dx%d Multiplication Table:\n', n, n)

% Print column headers
fprintf('    ')
for j = 1:n
    fprintf('%4d', j)
end
fprintf('\n    ')
for j = 1:n
    fprintf('----')
end
fprintf('\n')

% Print each row
for i = 1:n
    fprintf('%2d |', i)
    for j = 1:n
        fprintf('%4d', i * j)
    end
    fprintf('\n')
end
fprintf('\n')

% Build a matrix where element (i,j) = i * j
M = zeros(n, n);    % pre-allocate
for i = 1:n
    for j = 1:n
        M(i,j) = i * j;
    end
end
fprintf('Matrix where M(i,j) = i*j:\n')
disp(M)

% Pattern: lower-triangular matrix of 1s
fprintf('Lower triangular matrix (1s where i >= j):\n')
L = zeros(4, 4);
for i = 1:4
    for j = 1:4
        if i >= j
            L(i,j) = 1;
        end
    end
end
disp(L)
```

**Expected Output:**

```
=== Task 4: Nested Loops ===

5x5 Multiplication Table:
        1   2   3   4   5
    --------------------
 1 |    1   2   3   4   5
 2 |    2   4   6   8  10
 3 |    3   6   9  12  15
 4 |    4   8  12  16  20
 5 |    5  10  15  20  25

Matrix where M(i,j) = i*j:
    1    2    3    4    5
    2    4    6    8   10
    3    6    9   12   15
    4    8   12   16   20
    5   10   15   20   25

Lower triangular matrix (1s where i >= j):
   1   0   0   0
   1   1   0   0
   1   1   1   0
   1   1   1   1
```

**Analysis Questions:**

1. For a nested loop with outer range `1:m` and inner range `1:n`, how many total iterations are there?
2. The multiplication table matrix can be computed without loops as `(1:n)' * (1:n)`. Try it. What does the `'` (transpose) do here?
3. If you have a triple-nested loop over an `n×n×n` cube, how does the number of iterations scale with `n`? What does this mean for large `n`?
4. When would you prefer nested loops over a vectorized operation?

---

### Task 5: Pre-allocation (Best Practice)

**Concept:**

When you build a vector or matrix inside a loop by appending elements, MATLAB must reallocate memory on every iteration — moving the entire array to a new, larger memory block. For large arrays, this becomes extremely slow.

The solution is **pre-allocation**: create the full array with the correct size filled with zeros (or some placeholder) before the loop starts. Then, inside the loop, simply assign values to the pre-allocated slots.

This is one of the most important performance habits in MATLAB.

**MATLAB Commands:**

```matlab
% --- Task 5: Pre-allocation ---
fprintf('=== Task 5: Pre-allocation ===\n\n')

n = 50000;

% BAD: growing an array inside a loop (slow!)
tic
v_bad = [];                     % start with empty array
for i = 1:n
    v_bad(end+1) = i^2;         % append: forces reallocation every time!
end
t_bad = toc;
fprintf('WITHOUT pre-allocation (%d elements): %.4f seconds\n', n, t_bad)

% GOOD: pre-allocate then fill (fast!)
tic
v_good = zeros(1, n);           % reserve all memory upfront
for i = 1:n
    v_good(i) = i^2;            % direct assignment — no reallocation
end
t_good = toc;
fprintf('WITH    pre-allocation (%d elements): %.4f seconds\n', n, t_good)

fprintf('Speedup from pre-allocation: %.1fx\n\n', t_bad / t_good)

% Verify both methods give same result
fprintf('Results match: %s\n\n', mat2str(isequal(v_bad, v_good)))

% Pre-allocation for a matrix
rows = 100; cols = 200;
M = zeros(rows, cols);   % pre-allocate the matrix
for i = 1:rows
    for j = 1:cols
        M(i,j) = (i-1)*cols + j;   % fill with sequential values
    end
end
fprintf('Pre-allocated %dx%d matrix — top-left 3x4:\n', rows, cols)
disp(M(1:3, 1:4))

% NaN pre-allocation: useful when 0 is a valid data value
result = nan(1, 5);
data = [3, -1, 7, -4, 2];
for i = 1:5
    if data(i) > 0
        result(i) = sqrt(data(i));
    end
    % NaN stays if data is not positive — signals "no result"
end
fprintf('Sqrt of positives (NaN for negatives): ')
disp(result)
```

**Expected Output:**

```
=== Task 5: Pre-allocation ===

WITHOUT pre-allocation (50000 elements): X.XXXX seconds
WITH    pre-allocation (50000 elements): X.XXXX seconds
Speedup from pre-allocation: XX.Xx

Results match: 1

Pre-allocated 100x200 matrix — top-left 3x4:
     1     2     3     4
   201   202   203   204
   401   402   403   404

Sqrt of positives (NaN for negatives):
   1.7321      NaN   2.6458      NaN   1.4142
```

Note: Timing values will vary by machine.

**Analysis Questions:**

1. Why does growing an array with `v(end+1) = x` inside a loop cause repeated memory reallocation?
2. MATLAB sometimes uses a doubling strategy for dynamic arrays (similar to C++ `std::vector`). Does this change the O(n) vs O(n^2) performance argument?
3. When is it acceptable to grow an array dynamically? (Hint: when don't you know the final size?)
4. What is the idiomatic MATLAB approach for many tasks instead of writing explicit loops at all?
5. If you pre-allocate with `zeros(1, n)` but your loop only fills half the elements, what happens to the unfilled slots?

---

### Task 6: Collatz Sequence

**Concept:**

The Collatz conjecture is an unsolved problem in mathematics. Start with any positive integer n:
- If n is even: divide by 2 (n = n/2)
- If n is odd: multiply by 3 and add 1 (n = 3*n + 1)

Repeat until n reaches 1. The sequence of values is called the Collatz sequence. The conjecture states that this process always terminates at 1 — but no proof exists for all integers.

This is a perfect application for a `while` loop because you don't know how many steps it will take.

**MATLAB Commands:**

```matlab
% --- Task 6: Collatz Sequence ---
fprintf('=== Task 6: Collatz Sequence ===\n\n')

start = 27;
n = start;
sequence = n;            % store the sequence (pre-allocate not possible here!)
steps = 0;

fprintf('Collatz sequence starting at %d:\n', start)

while n ~= 1
    if mod(n, 2) == 0
        n = n / 2;       % even: halve it
    else
        n = 3*n + 1;     % odd: triple and add one
    end
    sequence(end+1) = n; % OK to grow here: we don't know final length
    steps = steps + 1;
end

fprintf('  Reached 1 in %d steps.\n', steps)
fprintf('  Max value reached: %d\n\n', max(sequence))

% Print the sequence (first 20 values if long)
display_len = min(20, length(sequence));
fprintf('  First %d values: ', display_len)
fprintf('%d ', sequence(1:display_len))
if length(sequence) > 20
    fprintf('...')
end
fprintf('\n\n')

% Compare stopping times for several starting values
fprintf('Starting value  ->  Steps to reach 1\n')
fprintf('-------------       -----------------\n')
for start_val = [1, 2, 5, 10, 27, 100]
    n = start_val;
    count = 0;
    while n ~= 1
        if mod(n, 2) == 0
            n = n / 2;
        else
            n = 3*n + 1;
        end
        count = count + 1;
    end
    fprintf('  %3d               ->  %d\n', start_val, count)
end
fprintf('\n')
```

**Expected Output:**

```
=== Task 6: Collatz Sequence ===

Collatz sequence starting at 27:
  Reached 1 in 111 steps.
  Max value reached: 9232

  First 20 values: 27 82 41 124 62 31 94 47 142 71 214 107 322 161 484 242 121 364 182 91 ...

Starting value  ->  Steps to reach 1
-------------       -----------------
    1               ->  0
    2               ->  1
    5               ->  5
   10               ->  6
   27               ->  111
  100               ->  25
```

**Analysis Questions:**

1. Why is a `while` loop (rather than a `for` loop) the appropriate choice for generating the Collatz sequence?
2. Starting value 27 produces a surprisingly long sequence (111 steps). What is the largest value the sequence reaches before coming back down to 1?
3. The `sequence` array is grown with `sequence(end+1) = n`. This violates the pre-allocation rule from Task 5. Why is it acceptable here?
4. How would you find the starting value between 1 and 100 that has the longest Collatz sequence? Write the outer loop.
5. What happens if you start with a non-integer or a negative number? Try `n = 0` — will the loop terminate?

---

### Task 7: Complete the Exercises

Open `starter_code/exercises.m` and complete all four exercises:

**Exercise 1: Factorial**
Compute `10!` (ten factorial) using a `for` loop. Do NOT use the built-in `factorial()` function. The answer is 3,628,800.

**Exercise 2: Find Threshold**
Use a `while` loop to find the smallest integer n >= 1 such that `n^2 > 500`. Print both n and n^2. The answer is n = 23 (23^2 = 529).

**Exercise 3: Build i+j Matrix**
Use nested `for` loops to create a 5×5 matrix where `M(i,j) = i + j`. Pre-allocate the matrix first. Display the result.

**Exercise 4: Fibonacci Sequence**
Pre-allocate a vector of length 20. Compute the first 20 Fibonacci numbers (F(1)=1, F(2)=1, F(n)=F(n-1)+F(n-2)). Then:
- Display all 20 numbers on one line
- Print the first Fibonacci number greater than 100

---

## F. Check-off Criteria

- [ ] `loops_demo.m` runs without errors and matches `demo_output.txt`
- [ ] Exercise 1 computes `10! = 3628800` without using `factorial()`
- [ ] Exercise 2 finds `n = 23` using a `while` loop
- [ ] Exercise 3 uses nested loops and pre-allocation to build the 5×5 matrix
- [ ] Exercise 4 pre-allocates the Fibonacci vector and correctly identifies 144 as the first Fibonacci > 100
- [ ] Student can explain why pre-allocation matters for performance
- [ ] Student can explain the difference between `break` and `continue`
- [ ] All four exercises saved in `exercises.m` and submitted

---

## G. What to Submit

| Filename | Description |
|---|---|
| `exercises.m` | Completed exercise script with all four exercises |
| `task1_output.txt` | Optional diary output from Task 1 |

---

## H. Troubleshooting

| Problem | Likely Cause | Fix |
|---|---|---|
| Script hangs / runs forever | Infinite `while` loop | Press `Ctrl+C`; check that condition variable is updated in loop body |
| `for i = 5:1` — loop body never runs | Empty range | Use `5:-1:1` for countdown |
| Exercise 3 matrix has wrong size | Loop indices wrong | Check `for i = 1:5` and `for j = 1:5`; pre-allocate with `zeros(5,5)` |
| Exercise 4 Fibonacci off by one | Wrong initialization | `F(1) = 1; F(2) = 1;` then loop starts at `i = 3` |
| `index exceeds matrix dimensions` | Array not pre-allocated | Add `v = zeros(1, n)` before the loop |
| Pre-allocation speedup not visible | n too small | Try n = 100000 or larger |
| Exercise 1 gives 0 | Initialized `result = 0` and never multiplied | Initialize `result = 1` for factorial |
| Exercise 2 finds wrong n | Wrong comparison direction | `while n^2 <= 500` — stop WHEN n^2 > 500 |
| Collatz loop doesn't stop for n=1 | Loop entered even when n=1 | Check that `while n ~= 1` is tested BEFORE entering the loop |
| `break` exits outer loop unexpectedly | `break` in nested loop | `break` only exits the innermost enclosing loop |
