# Lab 07: Functions in MATLAB

**Estimated Time:** 60–90 minutes | **Points:** 10

---

## A. Overview

Functions are the building blocks of every serious MATLAB program. A function
is a named, self-contained block of code that accepts inputs, performs a
computation, and returns outputs. Once you define a function you can call it
from anywhere — a script, the Command Window, or another function — without
copy-pasting the same logic repeatedly.

This lab takes you from the very first principles ("why bother with functions?")
all the way to recursive functions and anonymous functions. By the end you will
have written four complete functions of your own and used them to process real
data.

Key ideas covered:

- The DRY principle (Don't Repeat Yourself) and why it matters
- MATLAB function syntax: `function out = name(in)`
- Multiple input and output arguments
- Variable scope — why a variable inside a function is invisible outside it
- Anonymous functions with the `@(x)` syntax
- Recursive functions and the importance of a base case

---

## B. Learning Objectives

By the end of this lab you will be able to:

- [ ] Explain why functions improve code quality compared to copy-paste coding
- [ ] Write a syntactically correct MATLAB function with inputs and outputs
- [ ] Define a function with multiple output arguments and unpack them with `[]`
- [ ] Explain variable scope and predict which variables are visible where
- [ ] Create and call an anonymous function using `@(x)` syntax
- [ ] Apply an anonymous function element-wise to a vector with `.` operators
- [ ] Write a recursive function with a correct base case
- [ ] Complete the four exercise stubs in `exercises.m` and verify their output

---

## C. Prerequisites

| Topic | Where covered |
|-------|---------------|
| Scripts and the `%%` section marker | Lab 01 – Introduction |
| Variables, arithmetic operators | Lab 02 – Variables and Types |
| `if`/`elseif`/`else` | Lab 04 – Control Flow |
| `for` loops | Lab 05 – Loops |
| `fprintf` for formatted output | Lab 02, Lab 03 |
| Character arrays and string comparison | Lab 03 – Strings |

You do **not** need any toolboxes beyond base MATLAB.

---

## D. Setup

1. Open MATLAB (or GNU Octave 7+).
2. In the toolbar click **Home → Set Path**, confirm that
   `/root/MATLAB_LABS/lab07_functions/starter_code` is on the path, or simply
   navigate there with `cd`:
   ```matlab
   cd /root/MATLAB_LABS/lab07_functions/starter_code
   ```
3. Open `functions_demo.m` in the Editor.
4. Open `exercises.m` in the Editor (you will fill in the stubs later).
5. Keep the **Command Window** visible — most outputs appear there.

---

## E. Tasks

---

### Task 1: Why Functions?

#### Concept

Imagine you need to compute the area of a circle at five different points in
your script.  Without functions you would write:

```matlab
area1 = pi * r1^2;
area2 = pi * r2^2;
area3 = pi * r3^2;
```

That is three copies of the same formula. Now suppose you later discover you
should have used `pi * (r/2)^2` (a different formula). You must hunt down and
fix every copy. Miss one and your results are silently wrong.

The **DRY principle** — Don't Repeat Yourself — says: every piece of knowledge
should have exactly one authoritative representation in the codebase. Functions
are MATLAB's primary mechanism for applying DRY.

Advantages of functions over copy-paste:

| Problem with copy-paste | How a function solves it |
|------------------------|--------------------------|
| Bug must be fixed in N places | Fix once; all callers benefit |
| Typo in one copy causes silent error | One implementation, easy to test |
| Hard to read long scripts | Descriptive function name documents intent |
| Can't reuse across projects | Put function in a file, import anywhere |

#### MATLAB Commands

```matlab
% Without a function — brittle
r1 = 3; r2 = 5; r3 = 7;
area1 = pi * r1^2;
area2 = pi * r2^2;
area3 = pi * r3^2;
fprintf('Areas: %.2f, %.2f, %.2f\n', area1, area2, area3)

% With a function — clean, testable
areas = arrayfun(@(r) pi*r^2, [3 5 7]);
fprintf('Areas: %.2f, %.2f, %.2f\n', areas)
```

#### Expected Output

```
Areas: 28.27, 78.54, 153.94
Areas: 28.27, 78.54, 153.94
```

#### Analysis Questions

1. If you needed to compute circle areas at 50 different radii, which approach
   scales better — copy-paste or a function? Why?
2. What happens to the readability of a 500-line script when you extract
   logical sections into named functions?

#### Save Output

Run the two blocks above in the Command Window. Note that both produce
identical results. This confirms the function-based approach is correct.

---

### Task 2: Function Syntax

#### Concept

Every MATLAB function has the same skeleton:

```matlab
function outputVar = functionName(input1, input2)
    % FUNCTIONNAME  One-line summary (shown by 'help functionName').
    %   Longer description if needed.

    % ... body of the function ...
    outputVar = someExpression;
end
```

Rules:
- The word `function` must be the very first token on the line.
- `outputVar` is assigned inside the function; the caller receives its value.
- `input1`, `input2` are local copies — changing them does not affect the
  caller's variables.
- The `end` keyword closes the function (required when multiple functions are
  in one file; strongly recommended always).
- For **multiple outputs** use square brackets:
  ```matlab
  function [mn, mx, rng] = myStats(v)
      mn  = min(v);
      mx  = max(v);
      rng = mx - mn;
  end
  ```
  Caller unpacks with: `[lo, hi, span] = myStats(data);`

- For **no output**, omit the `outputVar =` part entirely:
  ```matlab
  function printGreeting(name)
      fprintf('Hello, %s!\n', name)
  end
  ```

#### MATLAB Commands

Type these directly in the Command Window **after** running `functions_demo.m`
(which defines the local functions) or after adding the starter_code folder to
your path.

```matlab
% Single output
a = circleArea(4);
fprintf('Area of radius-4 circle: %.4f\n', a)

% Multiple outputs
[mn, mx, rng] = statsReport([10, 20, 30, 40, 50]);

% Ignore one output with ~
[~, mx2] = statsReport([3 1 4 1 5 9]);
fprintf('Max value: %d\n', mx2)
```

#### Expected Output

```
Area of radius-4 circle: 50.2655
Max value: 9
```

#### Analysis Questions

1. What does `~` mean on the left-hand side of an assignment? When would you
   use it?
2. Can you define a function that has three outputs but only ask for one when
   calling it? What happens to the other two?

#### Save Output

Copy and paste the Command Window output for this task into your submission
notes.

---

### Task 3: Provided Functions Demo

#### Concept

The file `functions_demo.m` contains a complete, runnable script that
demonstrates five helper functions defined at the bottom of the same file.
Reading working code is one of the fastest ways to internalize new syntax.

The five functions defined in `functions_demo.m`:

| Function | Signature | Purpose |
|----------|-----------|---------|
| `circleArea` | `A = circleArea(r)` | Area of circle with radius r |
| `celsiusToFahrenheit` | `F = celsiusToFahrenheit(C)` | Temperature conversion |
| `statsReport` | `[mn,mx,rng] = statsReport(v)` | Min, max, range of vector |
| `isPrime_custom` | `tf = isPrime_custom(n)` | True if n is prime |
| `factorialRecursive` | `f = factorialRecursive(n)` | n! via recursion |

#### MATLAB Commands

```matlab
% Run the full demo
run('functions_demo.m')
```

Or press **Run** (F5) with `functions_demo.m` open in the Editor.

#### Expected Output

```
========================================
 Lab 07: Functions Demo
========================================

--- Section 1: circleArea ---
Circle area (r=5): 78.5398
Circle area (r=10): 314.1593

--- Section 2: celsiusToFahrenheit ---
0 C = 32.0 F
100 C = 212.0 F
-40 C = -40.0 F
37 C = 98.6 F

--- Section 3: statsReport ---
Data: 4 8 15 16 23 42
Min = 4, Max = 42, Range = 38

--- Section 4: isPrime_custom ---
2 is prime: YES
17 is prime: YES
18 is prime: NO
1 is prime: NO
97 is prime: YES

--- Section 5: factorialRecursive ---
0! = 1
1! = 1
5! = 120
10! = 3628800

--- Section 6: Anonymous Functions ---
Double of 7: 14
Square of 5: 25
Cubed vector: 1 8 27 64 125
```

#### Analysis Questions

1. Open `functions_demo.m` and locate where `circleArea` is defined. Is it at
   the top or bottom of the file? Why does MATLAB allow this ordering?
2. Look at the `statsReport` function. How does MATLAB know which variable to
   return when there are three output variables listed?
3. The `isPrime_custom` function uses a `for` loop internally. Could you replace
   that loop with a vectorised approach? What would it look like?

#### Save Output

Run `functions_demo.m`, copy the full Command Window output, and save it as
`my_demo_output.txt` in the `submission/` folder.

---

### Task 4: Variable Scope

#### Concept

**Scope** describes which parts of a program can see (read and write) a
particular variable.

In MATLAB every function has its **own private workspace**. Variables created
inside a function are completely invisible outside it — they disappear when the
function returns. Similarly, the function cannot see variables in the calling
script unless they are passed as arguments.

```
Script workspace          circleArea workspace
------------------        -----------------------
r = 5                     r = 5   (a copy of the caller's r)
A = circleArea(5)  --->   A_local = pi * r^2   (A_local stays here)
                  <---    returns value of A_local
A = 78.5398               78.5398 is now in A
```

This isolation is a **feature**, not a bug. It means:
- You can name your loop variable `i` inside a function without clashing with
  any `i` in the script.
- Functions can be tested in isolation — you do not need to recreate the entire
  script context.

#### MATLAB Commands

```matlab
% Demonstrate scope
x = 100;               % x in the script workspace

function result = addFive(val)
    val = val + 5;     % modifies local copy, not the caller's variable
    result = val;
end

y = addFive(x);
fprintf('x is still: %d\n', x)   % x is unchanged
fprintf('y is: %d\n', y)
```

Paste the above into a new script file called `scope_test.m` and run it.

#### Expected Output

```
x is still: 100
y is: 105
```

#### Analysis Questions

1. What error do you get if you try to access a variable that was created inside
   a function from the Command Window after the function returns?
2. MATLAB has a `global` keyword that allows variables to be shared across
   workspaces. Why is its use generally discouraged?
3. When you run `whos` in the Command Window after calling a function, do you
   see the function's internal variables? Why or why not?

#### Save Output

Run `scope_test.m` and note the output in your lab notebook.

---

### Task 5: Anonymous Functions

#### Concept

An **anonymous function** is a one-line function stored in a variable. It uses
the `@` ("at") symbol followed by the argument list and then the expression:

```matlab
f = @(x) x.^2 + 3*x - 2;
```

Now `f` is callable like any function:

```matlab
f(4)      % ans = 26
f([1 2 3]) % ans = [2  8 16]
```

Anonymous functions are powerful because:
- You can pass them as arguments to other functions (`arrayfun`, `fplot`, etc.)
- They can capture ("close over") variables from the current workspace at the
  moment they are created
- They keep simple, throwaway computations out of separate files

**Capturing variables:**

```matlab
a = 3;
b = 7;
linear = @(x) a*x + b;   % a and b are captured now
a = 999;                  % changing a does NOT affect linear
linear(10)                % still returns 3*10 + 7 = 37
```

#### MATLAB Commands

```matlab
%% Anonymous function examples

% Basic
square = @(x) x.^2;
fprintf('3 squared: %d\n', square(3))

% Multiple arguments
hypotenuse = @(a, b) sqrt(a.^2 + b.^2);
fprintf('Hypotenuse of 3-4: %.4f\n', hypotenuse(3, 4))

% Applied to a vector
x = 1:5;
cubed = @(v) v.^3;
fprintf('Cubes: ')
fprintf('%d ', cubed(x))
fprintf('\n')

% Passing to arrayfun
words = {'cat', 'elephant', 'ox'};
lengths = cellfun(@length, words);
fprintf('Word lengths: %d %d %d\n', lengths)

% Composing functions
double_then_square = @(x) square(2*x);
fprintf('double_then_square(3) = %d\n', double_then_square(3))
```

#### Expected Output

```
3 squared: 9
Hypotenuse of 3-4: 5.0000
Cubes: 1 8 27 64 125
Word lengths: 3 8 2
double_then_square(3) = 36
```

#### Analysis Questions

1. What is the difference between writing `@(x) x^2` and `@(x) x.^2`? When
   does the difference matter?
2. Can an anonymous function call another anonymous function? Try composing
   two anonymous functions in MATLAB and report what happens.
3. What happens if you define `f = @(x) a*x` and then clear the variable `a`
   from the workspace? Does `f(2)` still work?

#### Save Output

Run these commands in the Command Window. Copy the output to your notes.

---

### Task 6: Recursive Functions

#### Concept

A **recursive function** calls itself. Every recursive function needs:

1. **A base case** — a condition where the function returns directly without
   calling itself again. Without a base case the recursion runs forever (until
   MATLAB throws a "maximum recursion limit exceeded" error).
2. **A recursive case** — where the function reduces the problem to a smaller
   version of itself and delegates to the recursive call.

The canonical example is the factorial:

```
n! = n × (n−1)!     for n ≥ 1
0! = 1              (base case)
```

Translated to MATLAB:

```matlab
function f = factorialRecursive(n)
    if n <= 0
        f = 1;          % base case
    else
        f = n * factorialRecursive(n - 1);   % recursive case
    end
end
```

**Call stack visualisation for `factorialRecursive(4)`:**

```
factorialRecursive(4)
  = 4 * factorialRecursive(3)
          = 3 * factorialRecursive(2)
                  = 2 * factorialRecursive(1)
                          = 1 * factorialRecursive(0)
                                  = 1  (base case)
                          = 1 * 1 = 1
                  = 2 * 1 = 2
          = 3 * 2 = 6
  = 4 * 6 = 24
```

#### MATLAB Commands

```matlab
% Factorial values — compare to MATLAB's built-in factorial()
for n = 0:7
    fprintf('%d! = %d  (built-in check: %d)\n', ...
        n, factorialRecursive(n), factorial(n))
end
```

(Run this after `functions_demo.m` has been executed so the function is defined.)

#### Expected Output

```
0! = 1  (built-in check: 1)
1! = 1  (built-in check: 1)
2! = 2  (built-in check: 2)
3! = 6  (built-in check: 6)
4! = 24  (built-in check: 24)
5! = 120  (built-in check: 120)
6! = 720  (built-in check: 720)
7! = 5040  (built-in check: 5040)
```

#### Analysis Questions

1. What error do you get if you call `factorialRecursive(0)`? Run it and check
   — is the result 1 as expected?
2. What happens if you call `factorialRecursive(-1)`? Does it terminate? Run it
   (be ready to press Ctrl+C) and explain the result.
3. Why does MATLAB (and most languages) set a maximum recursion depth? What
   practical limit does MATLAB use? (Hint: type `get(0,'RecursionLimit')` in
   the Command Window.)

#### Save Output

Run the loop above and copy the output into your submission notes.

---

### Task 7: Complete the Exercises

#### Concept

Now you will write four functions of your own. Open `exercises.m`. The top half
contains test calls that are already written for you. Scroll to the bottom
where you will find four function stubs marked `% YOUR CODE HERE:`.

Fill in each function body. When your implementations are correct the test
output at the top of the file will match `exercises_expected.txt`.

#### The Four Functions

**Exercise 1 — `rectanglePerimeter(w, h)`**

Returns the perimeter of a rectangle with width `w` and height `h`.
Formula: `P = 2*(w + h)`.

Test cases:
- `rectanglePerimeter(6, 4)` should return `20`
- `rectanglePerimeter(3, 7)` should return `20`

**Exercise 2 — `gradeToGPA(grade)`**

Converts a letter grade (character `'A'`, `'B'`, `'C'`, `'D'`, or `'F'`) to
its GPA equivalent (4.0, 3.0, 2.0, 1.0, 0.0).

Use a `switch` statement or a chain of `if/elseif`. Remember that MATLAB string
comparison uses `strcmp(grade, 'A')` or `strcmp(grade, "A")`.

**Exercise 3 — `isPalindrome(str)`**

Returns `true` if the string `str` reads the same forwards and backwards,
`false` otherwise.

Hint: `fliplr(str)` reverses a character array. `strcmp(str, fliplr(str))`
returns 1 (true) if they are equal.

Test cases: `'radar'` → true, `'level'` → true, `'hello'` → false.

**Exercise 4 — `sumDigits(n)`**

Returns the sum of all decimal digits of the positive integer `n`, using
recursion.

Hint:
- Base case: if `n < 10`, return `n` (single digit).
- Recursive case: `sumDigits(n) = mod(n, 10) + sumDigits(floor(n/10))`.

Test cases: `sumDigits(123)` → 6, `sumDigits(9999)` → 36.

#### MATLAB Commands

```matlab
% After filling in the stubs, run:
run('exercises.m')
```

Compare your output to `exercises_expected.txt`.

#### Expected Output

```
=== Lab 07 Exercises ===

--- Exercise 1: rectanglePerimeter ---
Perimeter of 6x4 rectangle: 20
Perimeter of 3x7 rectangle: 20

--- Exercise 2: gradeToGPA ---
A -> 4.0
B -> 3.0
C -> 2.0
D -> 1.0
F -> 0.0

--- Exercise 3: isPalindrome ---
'radar' IS a palindrome
'level' IS a palindrome
'hello' is NOT a palindrome
'racecar' IS a palindrome
'world' is NOT a palindrome

--- Exercise 4: sumDigits ---
sumDigits(123) = 6
sumDigits(9999) = 36
sumDigits(1) = 1
sumDigits(456) = 15
```

#### Analysis Questions

1. What error do you get if you call a function before defining it in the same
   script file? (Try calling `rectanglePerimeter(2,3)` before the function
   definition block and observe the error message.)
2. What is the return value of a function that has no output arguments? Test
   this by creating a tiny function `function printHi(); fprintf('Hi\n'); end`
   and assigning its return value to a variable: `x = printHi()`. What is `x`?
3. What happens if you call `factorialRecursive(0)`? And `factorialRecursive(-1)`?
   Explain both results.

#### Save Output

After your exercises pass all tests, copy the full output to `submission/`.

---

## F. Check-off Criteria

To receive full credit you must demonstrate ALL of the following:

- [ ] `functions_demo.m` runs without errors and produces the expected output
- [ ] `exercises.m` runs without errors
- [ ] `rectanglePerimeter(6,4)` returns `20`
- [ ] `rectanglePerimeter(3,7)` returns `20`
- [ ] `gradeToGPA` returns correct GPA for all five letter grades
- [ ] `isPalindrome('radar')` returns `true` (logical 1)
- [ ] `isPalindrome('hello')` returns `false` (logical 0)
- [ ] `sumDigits(123)` returns `6`
- [ ] `sumDigits(9999)` returns `36`
- [ ] Analysis questions answered in written submission (3 questions from any 3 tasks)
- [ ] Output files saved in `submission/` folder

---

## G. What to Submit

| File | Description |
|------|-------------|
| `submission/my_demo_output.txt` | Copy-paste of Command Window output from `functions_demo.m` |
| `submission/my_exercises_output.txt` | Copy-paste of Command Window output from `exercises.m` |
| `submission/exercises.m` | Your completed exercise file with all four function stubs filled in |
| `submission/analysis_answers.txt` | Written answers to the analysis questions (at least 3 questions) |

---

## H. Troubleshooting

| Symptom | Likely Cause | Fix |
|---------|--------------|-----|
| `Undefined function 'circleArea'` | Functions defined below where they are called in a script | Run the whole script with F5 rather than line-by-line with F9; or move function defs to a separate file |
| `Not enough output arguments` | Called a multi-output function but didn't provide enough left-hand-side variables | `[mn, mx, rng] = statsReport(v)` — must capture all outputs or use `~` |
| `Maximum recursion limit exceeded` | Missing or incorrect base case in recursive function | Add `if n <= 0; result = 1; end` before the recursive call |
| `error: subscript indices must...` | Trying to index into a non-array return value | Check that your function returns a numeric type, not a cell or struct |
| `Undefined variable 'x' in function` | Tried to use a script-workspace variable inside a function | Pass the variable as a function argument instead |
| Anonymous function gives scalar, not vector | Used `^` instead of `.^` | Replace `x^2` with `x.^2` inside the anonymous function |
| `switch` does not match string grades | Used `==` instead of `strcmp` for string comparison | Use `switch grade` with `case 'A'` — MATLAB switch works with strings |

---

*End of Lab 07*
