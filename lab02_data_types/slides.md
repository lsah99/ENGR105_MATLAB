---
marp: true
theme: default
paginate: true
backgroundColor: #ffffff
---

<!-- Slide 1 -->
# MATLAB Introductory Labs
## Week 2: Data Types & Formatted Output

**Understanding How MATLAB Stores and Displays Data**

---

<!-- Slide 2 -->
## Agenda

1. MATLAB's Default Type: `double`
2. Integer Types
3. Characters vs Strings
4. String Concatenation
5. Useful String Functions
6. Logical Values
7. Relational Operators
8. Logical Operators (Scalars)
9. Formatted Output with `fprintf`
10. `disp` vs `fprintf` Comparison
11. Type Conversion Functions
12. Checking Types with `class` and `isa`
13. Common Mistakes / Pitfalls
14. Quick Reference
15. Exercises Overview
16. Key Takeaways

---

<!-- Slide 3 -->
## MATLAB's Default Type: double

Every number you type in MATLAB is a **64-bit floating-point double** by default.

```matlab
x = 42;
disp(class(x))          % 'double'
disp(isa(x, 'double'))  % 1  (true)

y = 3.14;
disp(class(y))          % 'double'
disp(class(2 + 3))      % 'double'  (result is also double)
```

**Why does this matter?**
- `double` can represent integers exactly up to 2^53
- Very large or very small numbers use scientific notation
- Arithmetic is always floating-point (not integer division)

```matlab
1 / 3        % 0.3333  (not 0, unlike C/Java int division)
2^53 + 1     % may lose precision beyond this point
```

---

<!-- Slide 4 -->
## Integer Types

MATLAB provides 8 integer types for memory-efficient storage:

| Type | Range | Use case |
|------|-------|---------|
| `int8` | −128 to 127 | Signed small values |
| `int16` | −32768 to 32767 | Signed medium values |
| `int32` | −2.1B to 2.1B | Signed large values |
| `int64` | very large signed | Counters, IDs |
| `uint8` | 0 to 255 | Image pixel values |
| `uint16` | 0 to 65535 | 16-bit images |
| `uint32` | 0 to ~4.3B | Unsigned counters |

```matlab
n = int32(100);
disp(class(n))    % 'int32'
disp(uint8(300))  % 255  (saturates at maximum — no wraparound!)
disp(uint8(-5))   % 0    (saturates at minimum)
```

> **Saturation arithmetic**: integer types clamp to their min/max instead of overflowing.

---

<!-- Slide 5 -->
## Integer Types — Why They Matter

```matlab
%% Image pixel example
pixel = uint8(200);
bright = pixel + uint8(100);   % 255 (saturates, not 300)
disp(bright)

%% Mixing integer and double
n = int32(10);
x = 3.7;
result = n + x;         % result is int32(14) — rounds x first!
disp(class(result))     % 'int32'

%% Safe conversion
n_as_double = double(n);
result2 = n_as_double + x;   % 13.7  (double arithmetic)
disp(class(result2))         % 'double'
```

**Key rule:** when you mix `int` with `double`, the result is the integer type (the double is rounded first). To preserve decimal precision, convert to `double` first.

---

<!-- Slide 6 -->
## Characters vs Strings

MATLAB has **two** text types — knowing the difference matters:

```matlab
c = 'Hello';      % char array (single quotes) — legacy type
s = "Hello";      % string object (double quotes) — modern type

disp(class(c))    % char
disp(class(s))    % string
```

| Feature | `char` (single quotes) | `string` (double quotes) |
|---------|------------------------|--------------------------|
| Type name | `char` | `string` |
| Introduced | Original MATLAB | R2016b+ |
| Index into characters | `c(1)` = `'H'` | `s{1}` or `extractBefore` |
| Comparison | `strcmp(a,b)` required | `==` or `strcmp` both work |
| Built-in function compat | Nearly all functions | Growing support |

> **Recommendation:** use `string` (double quotes) for new code; use `char` when interfacing with older functions.

---

<!-- Slide 7 -->
## String Concatenation

The method of combining strings differs between `char` and `string`:

**`char` array — use square brackets:**
```matlab
first = 'John';
last  = 'Doe';
full_char = [first, ' ', last]    % 'John Doe'
disp(class(full_char))            % char
```

**`string` object — use the `+` operator:**
```matlab
fn = "Jane";
ln = "Smith";
full_str = fn + " " + ln          % "Jane Smith"
disp(class(full_str))             % string
```

**Other concatenation options:**
```matlab
strcat('Hello', ' ', 'World')     % 'Hello World' (char)
sprintf('%s %s', 'Hello', 'World')% 'Hello World' (char)
```

> `strcat` with char arrays **trims trailing spaces** from each input — a common surprise!

---

<!-- Slide 8 -->
## Useful String Functions

| Function | Example | Result |
|----------|---------|--------|
| `upper(s)` | `upper('hello')` | `'HELLO'` |
| `lower(s)` | `lower('WORLD')` | `'world'` |
| `length(s)` | `length('MATLAB')` | `6` |
| `strtrim(s)` | `strtrim('  hi  ')` | `'hi'` |
| `strcmp(a,b)` | `strcmp('x','x')` | `1` |
| `strcmpi(a,b)` | `strcmpi('Hi','hi')` | `1` (case-insensitive) |
| `contains(s,sub)` | `contains("hello","ell")` | `1` |
| `strsplit(s,delim)` | `strsplit('a,b,c',',')` | `{'a','b','c'}` |
| `strrep(s,old,new)` | `strrep('abc','b','X')` | `'aXc'` |
| `num2str(n)` | `num2str(3.14)` | `'3.14'` |

---

<!-- Slide 9 -->
## String Functions — Code Examples

```matlab
sentence = 'The quick brown fox';

% Case conversion
disp(upper(sentence))          % 'THE QUICK BROWN FOX'
disp(lower(sentence))          % 'the quick brown fox'

% Length and search
fprintf('Length: %d\n', length(sentence))   % 19
fprintf('Contains fox: %d\n', contains(sentence, 'fox'))  % 1

% Splitting and replacing
words = strsplit(sentence, ' ');   % cell array of words
disp(words{1})                     % 'The'
disp(words{end})                   % 'fox'

modified = strrep(sentence, 'fox', 'cat');
disp(modified)                     % 'The quick brown cat'
```

---

<!-- Slide 10 -->
## Logical Values

Logical values represent **true** (`1`) or **false** (`0`):

```matlab
t = true;
f = false;

disp(class(t))      % logical
disp(class(f))      % logical

% Logical values behave as numbers in arithmetic
disp(t + 0)         % 1  (true converts to 1)
disp(f + 0)         % 0  (false converts to 0)
disp(true + true)   % 2
disp(sum([true, false, true, true]))   % 3 — counts trues!
```

**Creating logicals from comparisons:**
```matlab
x = 10;
result = x > 5;     % true (logical 1)
disp(class(result)) % logical
```

> `sum(logical_array)` is a common idiom for **counting** how many elements satisfy a condition.

---

<!-- Slide 11 -->
## Relational Operators

Relational operators compare two values and return a **logical** result:

| Operator | Meaning | Example | Result |
|----------|---------|---------|--------|
| `==` | equal to | `5 == 5` | `1` |
| `~=` | not equal to | `5 ~= 4` | `1` |
| `>` | greater than | `7 > 3` | `1` |
| `<` | less than | `2 < 1` | `0` |
| `>=` | greater than or equal | `5 >= 5` | `1` |
| `<=` | less than or equal | `4 <= 3` | `0` |

```matlab
x = 7;
disp(x == 7)     % 1
disp(x ~= 7)     % 0
disp(x > 10)     % 0
disp(x <= 7)     % 1
```

> **MATLAB uses `~=` for "not equal"** — not `!=` as in C, Java, or Python.

---

<!-- Slide 12 -->
## Logical Operators (Scalars)

Combine logical conditions with `&&` (AND), `||` (OR), and `~` (NOT):

```matlab
x = 7;

% AND: both conditions must be true
x > 5 && x < 10      % 1  (7 is between 5 and 10)
x > 5 && x > 10      % 0  (second condition is false)

% OR: at least one condition must be true
x < 0 || x > 6       % 1  (second is true)
x < 0 || x > 100     % 0  (neither is true)

% NOT: inverts the logical value
~(x == 7)             % 0  (x IS 7, negated = false)
~(x == 0)             % 1  (x is NOT 0, negated = true)
```

**Short-circuit evaluation:**
- `&&` stops at first `false` (no need to check the rest)
- `||` stops at first `true`
- Use `&` and `|` (no short-circuit) for **array** operations

---

<!-- Slide 13 -->
## Logical Operators — Element-wise vs Scalar

| Operator | Type | Used for | Short-circuit? |
|----------|------|----------|----------------|
| `&&` | Scalar | Single true/false | Yes |
| `\|\|` | Scalar | Single true/false | Yes |
| `&` | Element-wise | Arrays | No |
| `\|` | Element-wise | Arrays | No |
| `~` | NOT (both) | Scalar or array | N/A |

```matlab
% Element-wise on arrays
a = [1, 0, 1, 0];
b = [1, 1, 0, 0];

a & b    % [1 0 0 0]  — AND element by element
a | b    % [1 1 1 0]  — OR element by element
~a       % [0 1 0 1]  — NOT each element
```

> Use `&&`/`||` in `if` statements with scalars. Use `&`/`|` when working with arrays.

---

<!-- Slide 14 -->
## Formatted Output: fprintf

`fprintf` controls **exactly** how text and numbers are displayed:

```matlab
name = 'Maria';
age  = 20;
gpa  = 3.75;

fprintf('Name: %s\n',     name)
fprintf('Age:  %d\n',     age)
fprintf('GPA:  %.2f\n',   gpa)
fprintf('%s is %d years old with GPA %.2f.\n', name, age, gpa)
```

**Output:**
```
Name: Maria
Age:  20
GPA:  3.75
Maria is 20 years old with GPA 3.75.
```

| Specifier | Meaning | Example |
|-----------|---------|---------|
| `%s` | String | `'Maria'` |
| `%d` | Integer | `20` |
| `%f` | Float (6 decimals) | `3.750000` |
| `%.2f` | Float, 2 decimals | `3.75` |
| `%e` | Scientific notation | `3.75e+00` |
| `\n` | Newline | — |

---

<!-- Slide 15 -->
## fprintf — Width and Padding

You can control field width for aligned output:

```matlab
fprintf('%-15s %5d %8.2f\n', 'Alice',   92, 3.85)
fprintf('%-15s %5d %8.2f\n', 'Bob',     78, 3.20)
fprintf('%-15s %5d %8.2f\n', 'Charlie', 85, 3.55)
```

**Output (aligned columns):**
```
Alice             92     3.85
Bob               78     3.20
Charlie           85     3.55
```

**Format width syntax:** `%[flags][width][.precision]specifier`
- `%-15s` — left-align string in 15-character field
- `%5d` — right-align integer in 5-character field
- `%8.2f` — float in 8-char field, 2 decimal places

---

<!-- Slide 16 -->
## disp vs fprintf — Comparison

| Feature | `disp(x)` | `fprintf(fmt, ...)` |
|---------|-----------|---------------------|
| Syntax | Simple | Requires format string |
| Newline | Automatic | Must add `\n` explicitly |
| Decimal control | No | Yes (`%.2f`, etc.) |
| Mixed text/values | No | Yes |
| Column alignment | No | Yes (width specifiers) |
| Printing arrays | Yes (auto-formatted) | Need a loop |

```matlab
x = 3.14159;

disp(x)                      % 3.1416  (auto format)
fprintf('%.8f\n', x)         % 3.14159265  (precise)
fprintf('%e\n', x)           % 3.141593e+00

disp('Result:')              % simple label
fprintf('Result: %.4f\n', x) % label + value together
```

> **Rule of thumb:** use `disp` for quick debugging; use `fprintf` for final output and reports.

---

<!-- Slide 17 -->
## Type Conversion Functions

Convert between types explicitly when needed:

```matlab
% Number to string
s = num2str(3.14);
disp(class(s))          % char
disp(s)                 % '3.14'

% String to number
n = str2double('2.718');
disp(n)                 % 2.7180
disp(class(n))          % double

% String/num2str with format
s2 = num2str(pi, '%.6f');
disp(s2)                % '3.141593'

% Type casting
x  = double(int32(42)); % int32 -> double
b  = logical(0);        % 0 -> false
b2 = logical(5);        % 5 -> true (any nonzero = true)
```

---

<!-- Slide 18 -->
## Type Conversion — Common Scenarios

```matlab
%% Building a filename string
run_number = 7;
filename = ['data_run_', num2str(run_number), '.csv'];
disp(filename)          % 'data_run_7.csv'

%% Reading a number from user input (returns char)
input_str = '42.5';     % simulating user input
value = str2double(input_str);
fprintf('You entered: %.1f\n', value)

%% Checking if conversion succeeded
bad_input = 'abc';
result = str2double(bad_input);
if isnan(result)
    disp('Input was not a valid number')
end
```

---

<!-- Slide 19 -->
## Checking Types: class, isa, and is* Functions

```matlab
x  = 3.14;
n  = int32(10);
c  = 'hello';
s  = "world";
tf = true;

% class() returns a string name of the type
disp(class(x))    % 'double'
disp(class(n))    % 'int32'
disp(class(c))    % 'char'
disp(class(s))    % 'string'
disp(class(tf))   % 'logical'

% isa() tests for a specific type (returns logical)
disp(isa(x, 'double'))   % 1
disp(isa(n, 'integer'))  % 1  (matches any int type)
```

---

<!-- Slide 20 -->
## Checking Types: is* Predicate Functions

```matlab
x  = 3.14;
n  = int32(10);
c  = 'hello';
s  = "world";
tf = true;

isnumeric(x)    % 1  (double counts as numeric)
isnumeric(n)    % 1  (integer types count too)
isnumeric(tf)   % 0  (logical is not numeric)

ischar(c)       % 1
ischar(s)       % 0  (string object is NOT char)

isstring(s)     % 1
isstring(c)     % 0  (char array is NOT string)

islogical(tf)   % 1
islogical(1)    % 0  (the number 1 is not logical)

isinteger(n)    % 1
isinteger(x)    % 0  (double is not integer type)
```

---

<!-- Slide 21 -->
## Practical Example — Type-Safe Report

```matlab
%% Student grade report

name  = "Taylor";
score = 87.5;
grade = 'B';
passed = score >= 60;

fprintf('=== Grade Report ===\n')
fprintf('Student: %s\n',  name)
fprintf('Score:   %.1f\n', score)
fprintf('Grade:   %s\n',  grade)
fprintf('Passed:  %s\n',  mat2str(passed))

% Type verification
fprintf('\nType check:\n')
fprintf('name is string:  %d\n', isstring(name))
fprintf('score is double: %d\n', isa(score,'double'))
fprintf('passed is logical: %d\n', islogical(passed))
```

---

<!-- Slide 22 -->
## Common Mistakes / Pitfalls

1. **Using `=` instead of `==` in conditions**
   ```matlab
   x = 5;
   if x = 5   % SYNTAX ERROR — must use ==
   if x == 5  % correct
   ```

2. **Comparing `char` arrays with `==`** — use `strcmp` instead
   ```matlab
   strcmp('yes', 'yes')   % 1 (correct)
   'yes' == 'yes'          % [1 1 1] — compares character codes!
   ```

3. **Mixing `char` and `string` types** — can cause unexpected errors; be consistent

4. **Using `%d` for a float** — truncates the decimal part silently
   ```matlab
   fprintf('%d\n', 3.99)   % prints 3, not 3.99!
   fprintf('%.2f\n', 3.99) % prints 3.99 (correct)
   ```

5. **Forgetting `\n` in `fprintf`** — output runs together without line breaks

6. **`str2num` vs `str2double`** — prefer `str2double`; `str2num` uses `eval` internally and is a security risk

---

<!-- Slide 23 -->
## Quick Reference — Type Functions

| Function | What it checks | Returns |
|----------|---------------|---------|
| `class(x)` | Type name of `x` | `char` string |
| `isa(x, 'type')` | Is `x` of given type? | `logical` |
| `isnumeric(x)` | Is `x` any numeric type? | `logical` |
| `isinteger(x)` | Is `x` an integer type? | `logical` |
| `isfloat(x)` | Is `x` float (double/single)? | `logical` |
| `ischar(x)` | Is `x` a char array? | `logical` |
| `isstring(x)` | Is `x` a string object? | `logical` |
| `islogical(x)` | Is `x` a logical? | `logical` |
| `isnan(x)` | Is `x` NaN? | `logical` |
| `isinf(x)` | Is `x` Inf? | `logical` |

**Type conversion quick list:**
`double()`, `int32()`, `uint8()`, `char()`, `string()`, `logical()`, `num2str()`, `str2double()`

---

<!-- Slide 24 -->
## Exercises Overview

### Exercise 1 — Type Inspector
Create four variables: a `double`, an `int32`, a `char`, and a `logical`.
For each, print its value, class, and whether it is numeric using `fprintf`.

---

### Exercise 2 — String Builder
Assign first and last name strings.
Build a full name with concatenation.
Build the sentence: `"Hello, my name is [name]."`.
Test `contains` for a substring. Print in uppercase.

---

### Exercise 3 — Logical Classifier
Given a temperature value, use relational and logical operators to classify it:
- Below 0 → "Freezing"
- 0–15 → "Cold"
- 16–25 → "Comfortable"
- Above 25 → "Hot"

Print the classification with `fprintf`.

---

<!-- Slide 25 -->
## Exercise 2 — Worked Solution

```matlab
%% Exercise 2: String Builder

first = "Emma";
last  = "Johnson";

% Concatenation
full_name = first + " " + last;
fprintf('Full name: %s\n', full_name)

% Build sentence
sentence = "Hello, my name is " + full_name + ".";
fprintf('%s\n', sentence)

% Search
fprintf('Contains "Johnson": %d\n', contains(full_name, "Johnson"))

% Uppercase
fprintf('Uppercase: %s\n', upper(full_name))
```

**Output:**
```
Full name: Emma Johnson
Hello, my name is Emma Johnson.
Contains "Johnson": 1
Uppercase: EMMA JOHNSON
```

---

<!-- Slide 26 -->
## Key Takeaways

1. **`double` is the default** — all numeric literals are 64-bit floating-point unless explicitly cast. Integer types (`int32`, `uint8`, etc.) are used for memory efficiency and have saturation arithmetic.

2. **Two text types exist** — `char` (single quotes, legacy) and `string` (double quotes, modern). Use `strcmp` to compare char arrays, not `==`.

3. **Logical values are their own type** — `true`/`false` (or `1`/`0` logicals) are returned by comparisons. Use `&&`/`||` for scalar logic, `&`/`|` for arrays.

4. **`fprintf` gives full formatting control** — use `%s`, `%d`, `%.2f`, `\n` and field-width specifiers to produce clean, aligned output.

5. **`class()` and `isa()` reveal types** — always verify a variable's type before performing operations that depend on it.

6. **Type conversion is explicit and safe** — use `str2double`, `num2str`, `double()`, `int32()` etc. Check for `NaN` after `str2double` to detect invalid input.
