# Week 01: Introduction to MATLAB

**Estimated Time:** 60–90 minutes | **Points:** 10

---

## A. Overview

Welcome to your first MATLAB lab. MATLAB (Matrix Laboratory) is a high-level programming language and interactive environment used extensively in engineering, science, and applied mathematics. In this lab you will get comfortable with the MATLAB interface, perform arithmetic calculations, assign and inspect variables, and use built-in mathematical constants and functions.

By the end of this session you will have run your first complete MATLAB script and solved three short coding exercises independently.

---

## B. Learning Objectives

By the end of this lab you should be able to:

- [ ] Launch MATLAB and navigate the Command Window, Workspace, and Editor panels
- [ ] Use MATLAB as an interactive calculator (addition, subtraction, multiplication, division, exponentiation)
- [ ] Apply built-in mathematical functions: `sqrt`, `abs`, `exp`, `sin`, `cos`, `log`, `log10`, `ceil`, `floor`, `round`, `mod`
- [ ] Assign scalar values to named variables and understand the role of the semicolon
- [ ] Use `whos` to inspect workspace variables (name, size, bytes, class)
- [ ] Recognise and use built-in constants `pi` and `exp(1)` (Euler's number)
- [ ] Write and run a multi-section MATLAB script using the `%%` cell delimiter
- [ ] Format printed output with `fprintf` using `%d`, `%f`, and `%s` conversion specifiers
- [ ] Complete guided coding exercises and verify output against expected results

---

## C. Prerequisites

| Requirement | Details |
|-------------|---------|
| Software | MATLAB R2021a or later (student or campus licence) |
| Prior knowledge | No programming experience required; basic algebra helpful |
| Hardware | Any computer capable of running MATLAB; 4 GB RAM minimum |
| Files | `intro_demo.m` and `exercises.m` from `starter_code/` |

> **No MATLAB licence?** Use MATLAB Online at https://matlab.mathworks.com — it is free with a MathWorks account linked to your university email.

---

## D. Setup

1. **Open MATLAB.** Confirm you see the Command Window (bottom or centre pane), the Workspace panel (top right), and the Current Folder panel (left).

2. **Set your working directory.** In the Current Folder bar at the top, navigate to the folder containing this lab's `starter_code/` files. Alternatively, type in the Command Window:

   ```matlab
   cd('/path/to/lab01_introduction/starter_code')
   ```

3. **Open the demo script.** In the Current Folder panel, double-click `intro_demo.m`. It opens in the Editor.

4. **Verify MATLAB version.** In the Command Window type:

   ```matlab
   version
   ```

   You should see a version string such as `9.10.0.1739362 (R2021a)` or later. Earlier versions may not support all string functions used in Lab 02.

5. **Clear the environment** before starting so previous variables do not interfere:

   ```matlab
   clear all
   clc
   ```

---

## E. Tasks

---

### Task 1: MATLAB as a Calculator

**Concept**

The MATLAB Command Window behaves like an intelligent scientific calculator. Every expression you type is evaluated immediately and the result is stored in the automatic variable `ans` (unless you assign it to a named variable). You can use standard mathematical operators:

| Operator | Symbol | Example | Result |
|----------|--------|---------|--------|
| Addition | `+` | `2 + 3` | `5` |
| Subtraction | `-` | `10 - 4` | `6` |
| Multiplication | `*` | `6 * 7` | `42` |
| Division | `/` | `20 / 4` | `5` |
| Exponentiation | `^` | `2 ^ 8` | `256` |
| Square root | `sqrt()` | `sqrt(81)` | `9` |
| Absolute value | `abs()` | `abs(-15)` | `15` |

**MATLAB Commands**

Type each of the following lines in the Command Window and press Enter after each one. Observe the result before moving to the next line.

```matlab
2 + 3
10 - 4
6 * 7
20 / 4
2 ^ 8
sqrt(81)
abs(-15)
```

**Expected Output**

```
ans =
   5

ans =
   6

ans =
  42

ans =
   5

ans =
 256

ans =
   9

ans =
  15
```

**Analysis Questions**

1. What is the default numeric type that MATLAB uses to store numbers? (Hint: type `class(2 + 3)` and observe the result.)
2. What happens when you type `1 / 0` in the Command Window? Is this an error or a special value?
3. What is the difference between `^` and `**`? Does `**` work in MATLAB?
4. Type `sqrt(-4)` in the Command Window. What does MATLAB return, and what does that value represent mathematically?

**Save output**

In the Command Window, run your seven expressions, then type:

```matlab
diary('task1_output.txt')
2 + 3
10 - 4
6 * 7
20 / 4
2 ^ 8
sqrt(81)
abs(-15)
diary off
```

This saves the session to `task1_output.txt` in your working directory. You do not need to submit this file, but it is good practice.

---

### Task 2: Variables and the Workspace

**Concept**

MATLAB uses the `=` sign to assign a value to a named variable. Variable names must start with a letter, can contain letters, digits, and underscores, and are case-sensitive (`Radius` and `radius` are different variables). Naming rules:

- Start with a letter
- No spaces (use underscores: `my_variable`)
- Case-sensitive: `X` ≠ `x`
- Avoid names that shadow built-in functions (do not name a variable `sin`, `pi`, etc.)

**The semicolon rule:** If you end a line with `;`, MATLAB executes the statement but suppresses the printed output. Without `;`, the result is echoed to the Command Window. Use `;` to keep output tidy when a value is an intermediate step.

**MATLAB Commands**

```matlab
% Assignment without semicolon — value is echoed
x = 5
y = 3
z = x + y

% Assignment with semicolon — value is stored silently
radius = 7;
area   = pi * radius^2;

% Display the silently-computed area with fprintf
fprintf('Circle area (radius=7): %.4f\n', area)

% Inspect the workspace
whos
```

**Expected Output**

```
x =
   5

y =
   3

z =
   8

Circle area (radius=7): 153.9380

  Name      Size            Bytes  Class     Attributes

  area      1x1                 8  double
  radius    1x1                 8  double
  x         1x1                 8  double
  y         1x1                 8  double
  z         1x1                 8  double
```

**Analysis Questions**

5. After running `whos`, what is the `Size` column showing for each scalar variable? What would `Size` show for a 3-element row vector like `v = [1 2 3]`?
6. What happens if you type `clear x` followed by `whos`? Write down the new workspace listing.
7. Can a variable name start with a digit (e.g., `3x`)? Try it and write down the error message MATLAB produces.
8. What is the difference between `disp(area)` and `fprintf('%.4f\n', area)`? When would you choose each?

---

### Task 3: Built-in Constants and Functions

**Concept**

MATLAB provides a rich library of mathematical constants and functions. The most commonly used ones are:

| Constant / Function | MATLAB syntax | Mathematical meaning |
|---------------------|---------------|----------------------|
| Pi | `pi` | 3.14159265… |
| Euler's number | `exp(1)` | 2.71828182… |
| Exponential | `exp(x)` | e^x |
| Natural log | `log(x)` | ln(x) |
| Base-10 log | `log10(x)` | log₁₀(x) |
| Sine | `sin(x)` | sin(x), x in radians |
| Cosine | `cos(x)` | cos(x), x in radians |
| Tangent | `tan(x)` | tan(x), x in radians |
| Ceiling | `ceil(x)` | smallest integer ≥ x |
| Floor | `floor(x)` | largest integer ≤ x |
| Round | `round(x)` | nearest integer |
| Modulo | `mod(a,b)` | remainder of a ÷ b |

> **Important:** MATLAB's trigonometric functions work in **radians**, not degrees. To convert degrees to radians, multiply by `pi/180`. To convert radians to degrees, multiply by `180/pi`.

**MATLAB Commands**

```matlab
fprintf('pi       = %.8f\n', pi)
fprintf('e        = %.8f\n', exp(1))
fprintf('sin(pi/2)= %.4f\n', sin(pi/2))
fprintf('cos(0)   = %.4f\n', cos(0))
fprintf('log(e)   = %.4f\n', log(exp(1)))
fprintf('log10(100)=%.4f\n', log10(100))
fprintf('ceil(4.2)= %d\n',   ceil(4.2))
fprintf('floor(4.9)=%d\n',   floor(4.9))
fprintf('round(4.5)=%d\n',   round(4.5))
fprintf('mod(10,3)= %d\n',   mod(10,3))
```

**Expected Output**

```
pi       = 3.14159265
e        = 2.71828183
sin(pi/2)= 1.0000
cos(0)   = 1.0000
log(e)   = 1.0000
log10(100)=2.0000
ceil(4.2)= 5
floor(4.9)=4
round(4.5)=5
mod(10,3)= 1
```

**Analysis Questions** (continued from Task 2)

Refer back to your analysis answer sheet and add answers for:

- What would `sin(90)` return in MATLAB, and why is it not equal to 1?
- What does `mod(-7, 3)` return? Is the sign of the result based on the dividend or the divisor in MATLAB?
- How would you compute log base 2 of 64 using only `log` or `log10`? Write the expression.
- What is `round(2.5)` in MATLAB? What rounding convention does MATLAB use for exact half-way cases?

---

### Task 4: Run the Demo Script

**Concept**

A MATLAB **script** is a plain text file with the `.m` extension containing a sequence of MATLAB commands. The double-percent symbol `%%` creates a **cell boundary**, allowing you to run individual sections with Ctrl+Enter (Windows/Linux) or Cmd+Enter (macOS) without re-running the whole file.

**Steps**

1. Ensure `intro_demo.m` is open in the Editor.
2. Press **F5** (or click the green **Run** button) to execute the entire script.
3. Observe the output in the Command Window.
4. Compare your output line-by-line with `expected_output/demo_output.txt`.
5. If any section differs, read the section header comment in `intro_demo.m` carefully — the most common mistakes are a wrong path or a leftover variable from a previous session.

**Checkpoint**

Your Command Window output should match the expected output exactly, including:
- Numeric values (all decimal places shown)
- Spacing and alignment produced by `fprintf` format strings
- The `whos` table at the bottom (column widths may differ slightly between MATLAB versions)

---

### Task 5: Complete the Exercises

**Concept**

Open `exercises.m` in the Editor. The file contains three exercise stubs. Replace each `% YOUR CODE HERE` comment with working MATLAB code. Do not delete or modify any other lines.

**Exercise 1: Volume of a Sphere**

The volume of a sphere is:

```
V = (4/3) * pi * r^3
```

- Set `r = 5`
- Compute `V`
- Print: `Sphere volume (r=5): 523.5988`

```matlab
% Template:
r = 5;
V = (4/3) * pi * r^3;
fprintf('Sphere volume (r=5): %.4f\n', V)
```

**Exercise 2: Temperature Conversion**

Convert 100 degrees Fahrenheit to Celsius:

```
C = (F - 32) * 5/9
```

- Set `F = 100`
- Compute `C`
- Print: `100 F = 37.78 C`

```matlab
% Template:
F = 100;
C = (F - 32) * 5/9;
fprintf('100 F = %.2f C\n', C)
```

**Exercise 3: Personal Variable**

- Assign your age (as an integer) to a variable named `my_age`
- Print: `My age is: XX years` (where XX is your age)
- You **must** use `fprintf`, not `disp`
- The variable **must** be named `my_age` (exact spelling, exact case)

```matlab
% Template:
my_age = 20;          % replace 20 with your actual age
fprintf('My age is: %d years\n', my_age)
```

**Running and verifying**

After completing all three exercises, press **F5** to run `exercises.m`. Compare your output with `expected_output/exercises_expected.txt` (note that Exercise 3 will differ by your age — that is expected).

---

## F. Check-off Criteria

Before submitting, verify each item:

- [ ] `intro_demo.m` runs from start to finish with **F5** without any red error messages
- [ ] Command Window output of `intro_demo.m` matches `expected_output/demo_output.txt` (all values correct)
- [ ] `exercises.m` runs without errors
- [ ] Exercise 1 prints `Sphere volume (r=5): 523.5988`
- [ ] Exercise 2 prints `100 F = 37.78 C`
- [ ] Exercise 3 prints `My age is: XX years` using `fprintf` with variable `my_age`
- [ ] All 8 analysis questions are answered in writing (on paper or in a separate document)
- [ ] Your name and student ID appear as comments at the top of both `.m` files

---

## G. What to Submit

| Item | File/Format | Where |
|------|-------------|-------|
| Demo script | `intro_demo.m` with your name in header comment | Submission portal |
| Exercises script | `exercises.m` fully completed | Submission portal |
| Analysis answers | PDF or typed `.txt`, one answer per question number | Submission portal |
| Screenshot | Screenshot of Command Window after running `exercises.m` | Submission portal |

> **Naming convention:** Rename files as `lab01_LASTNAME_FIRSTNAME_intro_demo.m` and `lab01_LASTNAME_FIRSTNAME_exercises.m` before uploading.

---

## H. Troubleshooting

| Problem | Likely Cause | Solution |
|---------|-------------|----------|
| `'intro_demo' is not found` | Working directory is wrong | Use `cd` or Current Folder panel to navigate to `starter_code/` |
| `Undefined function or variable 'pi'` | Variable `pi` was overwritten | Type `clear pi` to restore the built-in constant |
| `fprintf` produces no output | Missing `\n` newline at end of format string | Add `\n` to every `fprintf` format string |
| `whos` table looks different | MATLAB version difference | Minor cosmetic differences are acceptable; values must match |
| `round(4.5)` returns `4` not `5` | Banker's rounding in MATLAB R2019a+ | MATLAB uses round-half-to-even; document your MATLAB version |
| Script seems to do nothing | Script file is not saved | Press Ctrl+S to save before running |
| Red underlines in Editor | Syntax error | Check for missing parentheses, mismatched quotes, or typos |
| `exercises.m` produces wrong sphere volume | Integer division issue | Ensure `(4/3)` is written correctly — in MATLAB `4/3` is `1.3333`, not `1` |
