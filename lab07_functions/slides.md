---
marp: true
theme: default
paginate: true
backgroundColor: #ffffff
---

# Week 7: Functions

**MATLAB Programming — Lab 07**

Writing reusable, modular code with MATLAB functions

---

## Agenda

1. Why functions? (DRY Principle)
2. Function syntax
3. Where to put functions
4. Single-output function example
5. Multiple-output functions
6. Variable scope
7. Scope diagram
8. Anonymous functions — quick one-liners
9. Anonymous functions — capturing variables
10. Passing functions as arguments
11. Recursive functions
12. Recursion trace
13. When to use recursion
14. Common mistakes
15. Quick reference
16. Exercises overview
17. Key takeaways

---

## Why Functions? — The DRY Principle

**DRY = Don't Repeat Yourself**

Without functions:
- Copy-paste the same logic in 5 places
- Fix a bug? Fix it in 5 places (and miss one)
- Hard to read, hard to test

With functions:
- Write the logic **once**, call it **many times**
- Fix a bug in **one place** — all callers benefit
- Easier to test in isolation
- Gives a meaningful name to a block of logic
- Makes the main script shorter and more readable

> "Functions are the building blocks of good programs."

---

## Function Syntax

```matlab
function output = functionName(input1, input2)
% FUNCTIONNAME  Brief description (for help/doc)
    % function body
    output = input1 + input2;
end
```

**Key rules:**
- Starts with the `function` keyword
- Output variable(s) appear on the **left** of `=`
- Function name must **match the filename** if it is a standalone file
- Use the `%` comment on line 2 — this is what `help functionName` displays
- Every function block ends with `end`
- Input and output variable names are **local** to the function

---

## Where to Put Functions

**Option 1 — Standalone file (recommended)**

Create a file named exactly `myFunc.m`:
```matlab
function y = myFunc(x)
    y = x^2 + 1;
end
```
Call it from any script in the same folder: `result = myFunc(4);`

**Option 2 — End of a script file (local functions)**

```matlab
% --- main script code above ---
x = circleArea(5);
disp(x)

% --- local functions below all script code ---
function A = circleArea(r)
    A = pi * r^2;
end
```

Local functions are **only visible within that script file**.

---

## Single-Output Function Example

```matlab
function A = circleArea(r)
% CIRCLEAREA  Returns the area of a circle with radius r.
    A = pi * r^2;
end
```

Calling it from a script or the Command Window:

```matlab
area = circleArea(5);
fprintf('Area = %.4f\n', area)   % 78.5398

area10 = circleArea(10);
fprintf('Area = %.4f\n', area10) % 314.1593
```

**Notes:**
- `A` is the output variable — whatever value is assigned to `A` when the function ends is returned
- The variable name in the call (`area`) does not need to match `A`
- Works with any numeric input, including vectors and matrices

---

## Multiple-Output Functions

Use square brackets `[ ]` to declare multiple outputs:

```matlab
function [mn, mx, avg] = statsReport(data)
% STATSREPORT  Returns min, max, and mean of data.
    mn  = min(data);
    mx  = max(data);
    avg = mean(data);
end
```

**Calling with all outputs:**
```matlab
[lo, hi, mu] = statsReport([4, 8, 15, 16, 23, 42]);
fprintf('Min=%d  Max=%d  Mean=%.2f\n', lo, hi, mu)
% Min=4  Max=42  Mean=18.00
```

**Calling with only the first output:**
```matlab
lo_only = statsReport([4, 8, 15]);
% lo_only = 4
```

Use `~` to skip an output you don't need:
```matlab
[~, hi, ~] = statsReport([4, 8, 15, 16, 23, 42]);
```

---

## Variable Scope

Variables inside a function are **LOCAL** — they:
- Do **not** appear in the workspace
- Are **created** when the function is called
- Are **destroyed** when the function returns

```matlab
function y = double_it(x)
    result = x * 2;   % 'result' lives only inside this function
    y = result;
end

% In the script:
answer = double_it(6);   % answer = 12
% 'result' is NOT in the workspace — it no longer exists
% 'x' is NOT in the workspace either
```

This is called **function workspace isolation**.

**Why it matters:** functions cannot accidentally overwrite your script variables, and your script variables cannot accidentally interfere with the function.

---

## Scope Diagram

```
┌──────────────────────────────┐
│        SCRIPT WORKSPACE      │
│   x = 5                      │
│   answer = double_it(x)  ────┼──► input: x = 5
└──────────────────────────────┘       │
          ▲                            ▼
          │ output               ┌────────────────────┐
          │ (y = 10)             │  FUNCTION WORKSPACE│
          └──────────────────────│   x      = 5       │
                                 │   result = 10      │
                                 │   y      = 10      │
                                 └────────────────────┘
```

- The function receives a **copy** of the input value
- The function returns its output value(s) to the caller
- All other local variables are invisible to the caller
- Two functions can each have a variable named `x` — they do not interfere

---

## Anonymous Functions — Quick One-Liners

**Syntax:** `handleName = @(inputs) expression`

```matlab
square  = @(x) x.^2;
add     = @(a, b) a + b;
hyp     = @(a, b) sqrt(a.^2 + b.^2);

square(5)            % ans = 25
square([1, 2, 3, 4]) % ans = [1 4 9 16]  (element-wise)
add(3, 7)            % ans = 10
hyp(3, 4)            % ans = 5
```

**When to use anonymous functions:**
- Short one-line expressions
- Passing a function to another function (`fzero`, `integral`, etc.)
- Creating customized versions of a general function

**Note:** the expression must be a **single expression** — no `if`, `for`, or multi-line logic. Use a full function for anything complex.

---

## Anonymous Functions — Capturing Variables

Anonymous functions **capture** (close over) variables from the surrounding workspace **at the moment of creation**:

```matlab
m = 2;
b = 3;
line_fn = @(x) m*x + b;   % captures m=2, b=3 right now

line_fn(5)    % ans = 13   (2*5 + 3)

m = 10;          % changing m in the workspace...
line_fn(5)    % still 13 — captured value is NOT updated
```

**Key insight:** the anonymous function stores its own private copy of `m` and `b` from the time it was created. Later changes to those workspace variables have no effect.

To update the captured values, re-create the anonymous function:
```matlab
m = 10;
line_fn = @(x) m*x + b;   % now captures m=10
line_fn(5)    % ans = 53
```

---

## Passing Functions as Arguments

In MATLAB, a function handle (`@`) lets you pass a function as a value to another function.

```matlab
% fzero finds where a function equals zero
f = @(x) x^2 - 4;
root = fzero(f, 1)      % starts search near x=1 → root = 2

% integral computes a definite integral numerically
result = integral(@(x) sin(x), 0, pi)   % result ≈ 2.0000

% You can also pass named functions
area = integral(@sqrt, 0, 1)            % ∫√x dx from 0 to 1
```

**Built-in functions that accept function handles:**

| Function | Purpose |
|----------|---------|
| `fzero(f, x0)` | Find zero of f near x0 |
| `fminbnd(f, a, b)` | Find minimum of f on [a,b] |
| `integral(f, a, b)` | Numerical integration |
| `arrayfun(f, array)` | Apply f to each element |

---

## Recursive Functions

A function that **calls itself**. Every recursive function needs:

1. **Base case** — a condition that stops the recursion
2. **Recursive case** — reduces the problem and calls itself

```matlab
function f = factorialRecursive(n)
% FACTORIALRECURSIVE  Computes n! recursively.
    if n <= 1
        f = 1;                              % base case
    else
        f = n * factorialRecursive(n - 1); % recursive case
    end
end
```

```matlab
factorialRecursive(5)   % 5 * 4 * 3 * 2 * 1 = 120
factorialRecursive(0)   % 1
```

The recursive case **must always move toward the base case** — otherwise you get infinite recursion.

---

## Recursion Trace — factorialRecursive(4)

```
factorialRecursive(4)
  → 4 * factorialRecursive(3)
          → 3 * factorialRecursive(2)
                  → 2 * factorialRecursive(1)
                              → returns 1   (base case)
                  → 2 * 1 = 2
          → 3 * 2 = 6
  → 4 * 6 = 24
```

**Call stack builds up (going in):**
```
[factorialRecursive(4)]
[factorialRecursive(3)]
[factorialRecursive(2)]
[factorialRecursive(1)]  ← base case reached
```

**Unwinds (coming out):** 1 → 2 → 6 → 24

Each function call waits for the one below it to finish before completing its own multiplication.

---

## When to Use Recursion

**Good candidates for recursion:**
- Tree or graph traversal
- Divide-and-conquer algorithms (merge sort, binary search)
- Mathematical sequences defined recursively (Fibonacci, factorial)
- Parsing nested structures

**Caution:**
- MATLAB's default call stack limit is around **500 levels** deep
- For simple sequences (factorial, Fibonacci), a **loop is usually clearer and faster**
- Each recursive call uses memory for its own local frame

**Example — iterative factorial (often preferred):**
```matlab
function f = factorialLoop(n)
    f = 1;
    for k = 2:n
        f = f * k;
    end
end
```

Use recursion when it makes the logic **significantly clearer**, not just because you can.

---

## Fibonacci — Recursion Example

Another classic recursive function: the Fibonacci sequence.
F(1)=1, F(2)=1, F(n) = F(n-1) + F(n-2)

```matlab
function f = fib(n)
% FIB  Returns the n-th Fibonacci number (recursive).
    if n <= 2
        f = 1;               % base case: F(1)=1, F(2)=1
    else
        f = fib(n-1) + fib(n-2);   % recursive case
    end
end
```

```matlab
for k = 1:10
    fprintf('F(%2d) = %d\n', k, fib(k))
end
% F( 1) = 1
% F( 2) = 1
% F( 3) = 2
% ...
% F(10) = 55
```

**Warning:** naive recursive Fibonacci is very slow for large `n` — `fib(40)` makes over 300 million calls. An iterative version or memoization is far more efficient.

---

## nargin and nargout — Flexible Functions

`nargin` returns the number of input arguments actually passed.
`nargout` returns the number of output arguments requested.

```matlab
function result = flexAdd(a, b, c)
% FLEXADD  Adds two or three numbers. c is optional (default = 0).
    if nargin < 3
        c = 0;   % default value when c is not supplied
    end
    result = a + b + c;
end
```

```matlab
flexAdd(2, 3)      % result = 5  (c defaults to 0)
flexAdd(2, 3, 10)  % result = 15
```

**Using `nargout` to avoid expensive computation:**
```matlab
function [vals, stats] = processData(x)
    vals = sort(x);
    if nargout > 1        % only compute stats if caller wants them
        stats.mean = mean(x);
        stats.std  = std(x);
    end
end
```

---

## Input Validation — Making Functions Robust

Good functions check that their inputs are valid before doing work.

```matlab
function A = circleArea(r)
% CIRCLEAREA  Returns the area of a circle with radius r.
%   r must be a positive real number.
    if ~isnumeric(r)
        error('circleArea: r must be numeric.')
    end
    if any(r <= 0)
        error('circleArea: r must be positive. Got: %g', r)
    end
    A = pi * r.^2;
end
```

```matlab
circleArea(5)     % works fine: 78.5398
circleArea(-3)    % Error: r must be positive. Got: -3
circleArea('hi')  % Error: r must be numeric.
```

**Useful validation functions:**
| Function | Checks |
|----------|--------|
| `isnumeric(x)` | Is x a numeric type? |
| `ischar(x)` | Is x a character array? |
| `isscalar(x)` | Is x a 1x1 value? |
| `isvector(x)` | Is x a 1D array? |
| `error('msg')` | Throw an error and stop |

---

## Function Handles and cellfun / arrayfun

Apply a function to every element of an array without a loop.

```matlab
% arrayfun: apply f to each element of a numeric array
values = [1, 4, 9, 16, 25];
roots  = arrayfun(@sqrt, values)
% roots = [1 2 3 4 5]

% With an anonymous function:
results = arrayfun(@(x) x^2 + 2*x + 1, 1:5)
% results = [4 9 16 25 36]

% cellfun: apply f to each element of a cell array
words = {'hello', 'world', 'matlab'};
lens  = cellfun(@length, words)
% lens = [5 5 6]
```

**`arrayfun` vs a loop:**
```matlab
% Loop version (explicit):
for k = 1:numel(values)
    results(k) = myFunc(values(k));
end

% arrayfun version (concise):
results = arrayfun(@myFunc, values);
```

Both produce identical results. `arrayfun` is more concise; a loop is easier to debug.

---

## Subfunctions vs Nested Functions

**Subfunctions** (local functions) — defined in the same `.m` file, after the main function:

```matlab
function y = mainFunc(x)
    y = helper(x) * 2;
end

function h = helper(x)   % subfunction — only visible to mainFunc
    h = x + 1;
end
```

**Nested functions** — defined **inside** another function's body, between `end` statements:

```matlab
function y = outerFunc(x)
    scale = 3;
    y = innerFunc(x);     % can call inner function
    function v = innerFunc(u)
        v = u * scale;    % CAN access 'scale' from outer scope
    end
end
```

**Key difference:** nested functions share the enclosing function's workspace (can read and write `scale`). Subfunctions cannot access the parent function's variables.

Use nested functions sparingly — they make code harder to follow. Prefer subfunctions or standalone files.

---

## Common Mistakes

**1. Function name does not match filename**
```matlab
% File: myCalculator.m
function y = calculateStuff(x)  % WRONG — name mismatch causes error
```

**2. Returning the wrong variable**
```matlab
function result = addTwo(a, b)
    total = a + b;
    % forgot: result = total;  → result is undefined → error
end
```

**3. Forgetting `end` to close the function block**
```matlab
function y = myFunc(x)
    y = x + 1;
% missing end → MATLAB may misinterpret following code
```

**4. Infinite recursion — missing or unreachable base case**
```matlab
function f = bad(n)
    f = n * bad(n - 1);   % no base case → stack overflow
end
```

**5. Expecting captured variable to update automatically**
```matlab
m = 5;  f = @(x) m*x;  m = 10;
f(2)   % returns 10, not 20 — captured m=5 at creation
```

---

## Quick Reference

```matlab
% Named function (standalone file or end of script)
function [out1, out2] = funcName(in1, in2)
    out1 = ...;
    out2 = ...;
end

% Anonymous function
f = @(x) expression_using_x;
g = @(x, y) expression_using_x_and_y;

% Calling with multiple outputs
[a, b] = funcName(x, y);

% Skip an output with ~
[~, b] = funcName(x, y);

% Function handle for built-ins
fzero(@sin, 3)              % finds zero of sin near x=3
integral(@(x) x.^2, 0, 1)  % integrates x^2 from 0 to 1

% help uses the first comment line
% >> help circleArea
% CIRCLEAREA  Returns the area of a circle with radius r.
```

---

## Exercises Overview

**Exercise 1 — `rectanglePerimeter(w, h)`**
- Returns the perimeter: `2*(w + h)`
- Test: `rectanglePerimeter(4, 6)` → `20`

**Exercise 2 — `gradeToGPA(grade)`**
- Input: letter grade as a string (`'A'`, `'B'`, `'C'`, `'D'`, `'F'`)
- Uses `switch` to return: `4.0 / 3.0 / 2.0 / 1.0 / 0.0`
- Handle unrecognized input with `otherwise`

**Exercise 3 — `isPalindrome(str)`**
- Returns `true` if `str` reads the same forwards and backwards
- Hint: compare `str` with `fliplr(str)`
- Test: `isPalindrome('racecar')` → `1`, `isPalindrome('hello')` → `0`

**Exercise 4 — `sumDigits(n)` (recursive)**
- Returns sum of digits of positive integer `n`
- Base case: `n < 10` → return `n`
- Recursive case: `mod(n, 10) + sumDigits(floor(n/10))`
- Test: `sumDigits(1234)` → `10`

---

## Key Takeaways

**Functions are the foundation of reusable code:**

- Use the `function` keyword; output(s) go on the left of `=`
- Function name **must match** the filename for standalone files
- Variables inside a function are **local** — isolated from the workspace
- Return **multiple outputs** with `[out1, out2] = func(...)`

**Anonymous functions for quick expressions:**
- `@(x) expression` — captures surrounding variables at creation time
- Pass function handles to `fzero`, `integral`, `arrayfun`, etc.

**Recursion:**
- Always needs a **base case** and a **recursive case**
- The recursive case must move **toward** the base case
- For simple sequences, prefer iteration over recursion

**Best practice:** write small, focused functions — one function, one job. Name them clearly. Add a `help` comment on line 2.

---

## End of Week 7

**Coming up — Week 8: 2D Plotting**

Visualizing data with `plot`, `scatter`, `bar`, `histogram`, and more.

Questions? Office hours or post on the course forum.
