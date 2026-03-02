---
marp: true
theme: default
paginate: true
backgroundColor: #ffffff
---

<!-- Slide 1 -->
# MATLAB Introductory Labs
## Week 1: Introduction to MATLAB

**Getting Started with the World's Leading Technical Computing Environment**

---

<!-- Slide 2 -->
## Agenda

1. What is MATLAB?
2. The MATLAB Interface
3. MATLAB as a Calculator
4. Variables and Assignment
5. The Semicolon Rule
6. Variable Naming Rules
7. Built-in Constants
8. Built-in Math Functions
9. The Workspace
10. Code Sections with `%%`
11. Using `disp()` vs `fprintf()`
12. Common Mistakes / Pitfalls
13. Quick Reference
14. Exercises Overview
15. Key Takeaways

---

<!-- Slide 3 -->
## What is MATLAB?

**MATLAB** = **Mat**rix **Lab**oratory

- Developed by MathWorks, first released in 1984
- High-level **interpreted** language — no compilation needed
- Built around **matrices and vectors** as first-class citizens
- Widely used in engineering, science, finance, and data analysis

**Typical use cases:**
- Signal and image processing
- Control systems design
- Numerical simulation
- Data analysis and visualization
- Machine learning prototyping

> "If you can express your problem in terms of matrices, MATLAB can solve it."

---

<!-- Slide 4 -->
## The MATLAB Interface

MATLAB's desktop has **four main panels**:

| Panel | Purpose |
|-------|---------|
| **Command Window** | Type and run commands interactively |
| **Editor** | Write, save, and run `.m` script files |
| **Workspace** | See all current variables and their values |
| **Current Folder** | Browse and manage your project files |

**Essential keyboard shortcuts:**
- `F5` — Run the entire script in the Editor
- `Ctrl+Enter` — Run only the current section
- `Ctrl+C` — Interrupt a running computation
- `Tab` — Auto-complete variable/function names

---

<!-- Slide 5 -->
## MATLAB as a Calculator — Basic Arithmetic

MATLAB follows standard **operator precedence**: `^` → `* /` → `+ -`

```matlab
2 + 3          % 5        (addition)
10 - 4         % 6        (subtraction)
6 * 7          % 42       (multiplication)
15 / 4         % 3.7500   (division — always float!)
2 ^ 8          % 256      (exponentiation)
sqrt(81)       % 9        (square root)
abs(-15)       % 15       (absolute value)
mod(10, 3)     % 1        (remainder after division)
```

**Parentheses control precedence:**
```matlab
2 + 3 * 4      % 14  (multiplication first)
(2 + 3) * 4    % 20  (addition first via parens)
```

---

<!-- Slide 6 -->
## MATLAB as a Calculator — More Examples

MATLAB handles floating-point arithmetic transparently:

```matlab
pi             % 3.1416  (built-in constant)
exp(1)         % 2.7183  (Euler's number e)
1 / 3          % 0.3333  (NOT integer division!)
0.1 + 0.2      % 0.3000  (watch for floating-point issues)
1 / 0          % Inf     (infinity)
0 / 0          % NaN     (Not a Number)
```

**Format control — how many digits to display:**
```matlab
format short    % default — 4 decimal places
format long     % 15 significant digits
format short e  % scientific notation
```

> Note: `format` changes display only — internal precision is always 64-bit double.

---

<!-- Slide 7 -->
## Variables — Assignment

Use `=` to assign a value to a named variable.

```matlab
x = 5
y = 3.14
name = 'Alice'   % character string (single quotes)
```

**Key rules:**
- No type declaration needed — MATLAB infers the type
- If you omit the semicolon, MATLAB **prints** the result immediately
- Variables live in the **Workspace** until cleared

**Output when no semicolon:**
```
x =
     5
y =
    3.1400
name =
    'Alice'
```

---

<!-- Slide 8 -->
## Variables — The Semicolon Rule

A **semicolon** at the end of a statement suppresses output (stores silently).

```matlab
radius = 7;           % stored silently — nothing printed
area = pi * radius^2  % no semicolon — prints result
```

**Output:**
```
area =
   153.9380
```

**When to use semicolons:**
- Use `;` on intermediate calculations you don't need to see
- Omit `;` (or use `disp`/`fprintf`) when you want to inspect a result
- In loops and scripts, always use `;` to avoid flooding the output

> Rule of thumb: add `;` everywhere, then remove it when you need to see a value.

---

<!-- Slide 9 -->
## Variable Naming Rules

| Rule | Good Example | Bad Example |
|------|-------------|-------------|
| Must start with a **letter** | `speed1` | `1speed` |
| Only letters, digits, underscores | `max_value` | `max-value` |
| **Case-sensitive** | `Area` ≠ `area` | — |
| No spaces | `my_age` | `my age` |
| Avoid reserved words | `total_sum` | `if`, `for`, `end` |
| Avoid built-in names | `my_pi` | `pi`, `i`, `j` |

**Recommended naming style:**
```matlab
studentCount = 30;       % camelCase
boiling_point = 100;     % snake_case (also common)
MAX_SIZE = 1000;         % ALL_CAPS for constants
```

> MATLAB is case-sensitive: `Pi`, `PI`, and `pi` are three different names. Only `pi` is the built-in constant.

---

<!-- Slide 10 -->
## Built-in Constants

MATLAB provides several important mathematical constants:

| Constant | Approximate Value | Meaning |
|----------|-------------------|---------|
| `pi` | 3.14159265358979… | The ratio π |
| `exp(1)` | 2.71828182845905… | Euler's number *e* |
| `Inf` | ∞ | Infinity (result of e.g. `1/0`) |
| `-Inf` | −∞ | Negative infinity |
| `NaN` | Not a Number | Result of `0/0`, `Inf-Inf` |
| `eps` | 2.2204e-16 | Machine epsilon (smallest distinguishable increment) |
| `i` or `j` | √−1 | Imaginary unit |

```matlab
2 * pi         % 6.2832
exp(1) ^ 2     % 7.3891  (e²)
isnan(0/0)     % 1  (check for NaN)
isinf(1/0)     % 1  (check for Inf)
```

---

<!-- Slide 11 -->
## Built-in Math Functions

MATLAB has a rich library of mathematical functions:

```matlab
sin(pi/2)    % 1.0000        cos(0)       % 1.0000
tan(pi/4)    % 1.0000        asin(1)      % 1.5708 (pi/2)
log(exp(1))  % 1.0000        log10(100)   % 2.0000
log2(8)      % 3.0000        exp(0)       % 1.0000
ceil(4.2)    % 5             floor(4.9)   % 4
round(4.5)   % 5             fix(4.9)     % 4 (truncate toward zero)
sqrt(16)     % 4             abs(-7)      % 7
mod(10, 3)   % 1             rem(10, 3)   % 1
```

**Getting help on any function:**
```matlab
help sqrt        % brief description in Command Window
doc sqrt         % full documentation in Help browser
```

---

<!-- Slide 12 -->
## The Workspace — Inspecting Variables

The **Workspace** panel shows all live variables. From the Command Window:

```matlab
whos
```

**Example output:**
```
  Name      Size      Bytes    Class
  area      1x1           8    double
  name      1x5          10    char
  radius    1x1           8    double
  x         1x1           8    double
```

| Command | Effect |
|---------|--------|
| `whos` | List all variables with size, bytes, class |
| `who` | List variable names only |
| `clear` | Delete **all** variables from workspace |
| `clear x` | Delete only variable `x` |
| `clc` | Clear the Command Window display |

---

<!-- Slide 13 -->
## The Workspace — whos in Detail

```matlab
x = 42;
greeting = 'Hello, World!';
flag = true;
whos
```

**Output:**
```
  Name          Size      Bytes    Class      Attributes
  flag          1x1           1    logical
  greeting      1x13         26    char
  x             1x1           8    double
```

- **Size**: rows × columns (scalars are 1×1)
- **Bytes**: memory used
- **Class**: data type (`double`, `char`, `logical`, etc.)

**Useful pattern — check before clearing:**
```matlab
who          % quick name list
whos x       % info on one specific variable
clear x      % remove just x
```

---

<!-- Slide 14 -->
## Code Sections with %%

The `%%` marker divides a script into **runnable sections**:

```matlab
%% Section 1: Setup
radius = 7;
height = 10;
fprintf('Cylinder: r=%.1f, h=%.1f\n', radius, height)

%% Section 2: Volume and Surface Area
volume = pi * radius^2 * height;
surface = 2*pi*radius*(radius + height);
fprintf('Volume:       %.4f\n', volume)
fprintf('Surface Area: %.4f\n', surface)
```

**Running sections:**
- `Ctrl+Enter` — run the section your cursor is in
- `F5` — run the entire script
- Click the **Run Section** button in the toolbar

> Sections are great for exploratory work: run one part at a time without re-running everything.

---

<!-- Slide 15 -->
## Using disp() vs fprintf()

Both print output, but they serve different purposes:

**`disp()`** — simple, no formatting control:
```matlab
x = 42;
disp(x)           % prints:  42
disp('Done!')     % prints:  Done!
disp([x, x+1])    % prints:  42   43
```

**`fprintf()`** — formatted output with full control:
```matlab
name = 'Carlos';
score = 97.5;
fprintf('Student: %s\n', name)
fprintf('Score:   %.1f%%\n', score)
fprintf('Result:  %d out of 100\n', round(score))
```

| Use `disp` when… | Use `fprintf` when… |
|------------------|---------------------|
| Quick inspection | Formatted reports |
| Printing matrices | Mixing text and numbers |
| No format needed | Controlling decimal places |

---

<!-- Slide 16 -->
## Combining Variables into Expressions

MATLAB lets you chain calculations naturally:

```matlab
%% Physics: kinetic energy
mass   = 5.0;    % kg
speed  = 20.0;   % m/s
KE = 0.5 * mass * speed^2;
fprintf('Kinetic Energy: %.2f J\n', KE)

%% Finance: compound interest
principal = 1000;
rate      = 0.05;    % 5% annual
years     = 10;
final = principal * (1 + rate)^years;
fprintf('After %d years: $%.2f\n', years, final)
```

**Output:**
```
Kinetic Energy: 1000.00 J
After 10 years: $1628.89
```

---

<!-- Slide 17 -->
## Numeric Display Formats

```matlab
x = 1 / 3;
format short       % 0.3333   (default, 4 decimals)
disp(x)
format long        % 0.333333333333333   (15 sig. digits)
disp(x)
format short e     % 3.3333e-01  (scientific)
disp(x)
format rat         % 1/3  (rational approximation)
disp(x)
format short       % reset to default
```

> `format` only changes how numbers are **displayed** — the stored value always retains full 64-bit precision.

---

<!-- Slide 18 -->
## The help and doc Commands

Never memorize everything — use MATLAB's built-in help system:

```matlab
help mod        % short description in Command Window
doc mod         % full docs with examples in Help browser
help ops        % list of operators
help elfun      % list of elementary math functions
lookfor sine    % search all help text for the word "sine"
```

**In the Help browser (`doc`):**
- Each function page shows syntax, description, and worked examples
- "See Also" links related functions
- Search bar finds functions by keyword

> Tip: typing `doc` with no argument opens the full documentation browser where you can browse by category.

---

<!-- Slide 19 -->
## Practical Example — Putting It Together

```matlab
%% Circle Calculator
% Compute properties of a circle given its radius

radius = 5;       % meters

% Derived quantities
diameter    = 2 * radius;
circumf     = 2 * pi * radius;
area        = pi * radius^2;

% Display results
fprintf('=== Circle (r = %.1f m) ===\n', radius)
fprintf('Diameter:      %.4f m\n',   diameter)
fprintf('Circumference: %.4f m\n',   circumf)
fprintf('Area:          %.4f m^2\n', area)
```

**Output:**
```
=== Circle (r = 5.0 m) ===
Diameter:      10.0000 m
Circumference: 31.4159 m
Area:          78.5398 m^2
```

---

<!-- Slide 20 -->
## Common Mistakes / Pitfalls

1. **Using `=` instead of `==` for comparison**
   ```matlab
   x = 5;
   x = 5     % assignment — always true, assigns 5 to x
   x == 5    % comparison — returns 1 (true)
   ```

2. **Forgetting semicolons** — causes output flood in loops and long scripts

3. **Case sensitivity** — `Pi`, `PI`, and `pi` are all different; only `pi` is built-in

4. **Division is always floating-point** — `1/3` gives `0.3333`, never `0`

5. **Undefined variable errors** — always check spelling and run setup sections first

6. **Overwriting built-ins** — assigning `pi = 3` shadows the constant; use `clear pi` to restore

7. **Confusing `mod` and integer division** — `mod(10,3)` = 1 (remainder); `floor(10/3)` = 3 (quotient)

---

<!-- Slide 21 -->
## Quick Reference Card

| Command | Purpose | Example |
|---------|---------|---------|
| `whos` | List all variables with details | `whos` |
| `who` | List variable names only | `who` |
| `clear` | Delete all variables | `clear` |
| `clear x` | Delete variable `x` | `clear radius` |
| `clc` | Clear Command Window | `clc` |
| `help f` | Short help for function `f` | `help sqrt` |
| `doc f` | Full docs for function `f` | `doc mod` |
| `format long` | Show more decimal digits | `format long` |
| `format short` | Reset to default display | `format short` |
| `disp(x)` | Print value of `x` | `disp(area)` |
| `fprintf(...)` | Formatted print | `fprintf('%d\n', n)` |
| `class(x)` | Show data type of `x` | `class(3.14)` |

---

<!-- Slide 22 -->
## Exercises Overview

### Exercise 1 — Volume of a Sphere
Compute the volume of a sphere with radius `r = 5`.

Formula: V = (4/3) × π × r³

Expected output: `Volume = 523.5988 cubic units`

---

### Exercise 2 — Temperature Conversion
Convert 100°F to Celsius.

Formula: C = (F − 32) × 5/9

Expected output: `100°F = 37.7778°C`

---

### Exercise 3 — Personal Info with fprintf
Assign your age to `my_age` and your name to `my_name`.
Print a sentence using `fprintf` in the format:
`My name is Alice and I am 20 years old.`

---

<!-- Slide 23 -->
## Exercise 1 — Worked Solution

```matlab
%% Exercise 1: Volume of a Sphere

r = 5;                        % radius in arbitrary units
V = (4/3) * pi * r^3;         % volume formula

fprintf('Sphere with radius r = %d\n', r)
fprintf('Volume = %.4f cubic units\n', V)
```

**Output:**
```
Sphere with radius r = 5
Volume = 523.5988 cubic units
```

**Key concepts practiced:**
- Variable assignment
- Using `pi` constant
- Exponentiation with `^`
- `fprintf` with `%.4f` format specifier

---

<!-- Slide 24 -->
## Exercise 2 — Worked Solution

```matlab
%% Exercise 2: Fahrenheit to Celsius

F = 100;                    % temperature in Fahrenheit
C = (F - 32) * (5/9);      % conversion formula

fprintf('%d degrees F = %.4f degrees C\n', F, C)
```

**Output:**
```
100 degrees F = 37.7778 degrees C
```

**Key concepts practiced:**
- Arithmetic with parentheses for correct precedence
- Mixed integer and floating-point arithmetic
- `%d` for integer, `%.4f` for float in `fprintf`

---

<!-- Slide 25 -->
## Key Takeaways

1. **MATLAB is interpreted and interactive** — type commands directly in the Command Window to experiment; save working code to `.m` scripts.

2. **Semicolons control output** — use `;` to suppress printing; omit it (or use `fprintf`/`disp`) when you need to see a result.

3. **Variables are untyped by declaration** — MATLAB infers the type. The default numeric type is 64-bit `double`.

4. **MATLAB is case-sensitive** — `area`, `Area`, and `AREA` are three separate variables. Only lowercase `pi` is the built-in constant.

5. **Use `whos`, `clear`, and `clc`** — inspect your workspace regularly, clear it between scripts, and keep the Command Window tidy.

6. **`fprintf` is your friend** — it gives precise control over how results are displayed and is essential for well-formatted reports.

7. **Use `help` and `doc`** — MATLAB's documentation is comprehensive; always check it before assuming a function doesn't exist.
