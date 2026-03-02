# Week 02: Data Types in MATLAB

**Estimated Time:** 60–90 minutes | **Points:** 10

---

## A. Overview

In Lab 01 you worked exclusively with numbers. MATLAB, however, supports a rich variety of data types: different classes of numbers (integers, floating-point), text (character arrays and the newer `string` type), and logical (Boolean) values. Understanding data types is essential because:

- Mathematical operations behave differently on `int32` vs. `double`
- String manipulation requires knowing whether you have a `char` array or a `string` object
- Logical values are the foundation of all conditional branching and filtering

In this lab you will explore each data type interactively, observe how MATLAB stores and displays them, practise type conversion, and format output precisely using `fprintf`.

---

## B. Learning Objectives

By the end of this lab you should be able to:

- [ ] Explain the difference between `double`, `single`, `int32`, `uint8`, and related numeric classes
- [ ] Use `class()`, `isa()`, and `whos` to determine the data type of a variable
- [ ] Cast between numeric types using `int32()`, `double()`, `uint8()`, etc.
- [ ] Identify the numeric range and byte size of each integer type
- [ ] Create and manipulate `char` arrays: indexing, concatenation with `[]`
- [ ] Create and use `string` objects: `length`, `upper`, `lower`, `strtrim`, `strcmp`, `contains`, `strsplit`, `strjoin`
- [ ] Understand the difference between `char` arrays and `string` objects and when to use each
- [ ] Create logical variables using `true`, `false`, and relational operators (`<`, `>`, `<=`, `>=`, `==`, `~=`)
- [ ] Apply logical operators: `&&` (AND), `||` (OR), `~` (NOT), `xor()`
- [ ] Format output using `fprintf` with `%s`, `%d`, `%i`, `%f`, `%.2f`, `%e`

---

## C. Prerequisites

| Requirement | Details |
|-------------|---------|
| Software | MATLAB R2021a or later |
| Prior labs | Lab 01 completed (variables, arithmetic, `fprintf`) |
| Files | `data_types_demo.m` and `exercises.m` from `starter_code/` |
| Concepts | Assignment operator, `fprintf`, `whos`, semicolon suppression |

---

## D. Setup

1. **Navigate** to `lab02_data_types/starter_code/` in the Current Folder panel or with `cd`.

2. **Clear the workspace** to avoid interference from Lab 01 variables:

   ```matlab
   clear all
   clc
   ```

3. **Open both files** in the Editor: `data_types_demo.m` and `exercises.m`.

4. **Confirm MATLAB version** supports the `string` type (introduced in R2016b):

   ```matlab
   s = string('hello');
   class(s)
   ```

   Expected result: `ans = 'string'`. If you see an error, you are on a very old MATLAB version — use `char` arrays for all string work.

---

## E. Tasks

---

### Task 1: Numeric Types

**Concept**

MATLAB's default numeric type is `double` — a 64-bit IEEE 754 floating-point number. This gives approximately 15–16 significant decimal digits of precision and handles numbers from about 5×10⁻³²⁴ to 1.8×10³⁰⁸. For many engineering calculations, `double` is the right choice.

MATLAB also provides:

| Class | Bits | Range | Typical use |
|-------|------|-------|-------------|
| `double` | 64 | ±1.8 × 10³⁰⁸ | Default; most computations |
| `single` | 32 | ±3.4 × 10³⁸ | Memory-constrained applications |
| `int8` | 8 | −128 to 127 | Small signed integers |
| `uint8` | 8 | 0 to 255 | Image pixel values, byte data |
| `int16` | 16 | −32768 to 32767 | Audio samples |
| `uint16` | 16 | 0 to 65535 | 16-bit image data |
| `int32` | 32 | −2.1 × 10⁹ to 2.1 × 10⁹ | Integer counters |
| `uint32` | 32 | 0 to 4.3 × 10⁹ | Large unsigned integers |
| `int64` | 64 | −9.2 × 10¹⁸ to 9.2 × 10¹⁸ | Large integer arithmetic |

**Key behaviour:** When you perform arithmetic between a `double` and an integer type (e.g., `int32`), MATLAB returns the integer type — it does **not** automatically promote to `double`. Integer arithmetic also **saturates** rather than wrapping: adding 1 to the maximum `int8` value (127) gives 127, not −128.

**MATLAB Commands**

```matlab
% Default type
a = 42;
fprintf('a = %d,  class = %s\n', a, class(a))

% Explicit integer cast
b = int32(42);
fprintf('b = %d,  class = %s\n', b, class(b))

% Byte size comparison
fprintf('double 42: %d bytes\n', whos_bytes('a'))   % informational only
c_double = double(42);
c_int8   = int8(42);
fprintf('double size: %d bytes\n', typecast_size(c_double))

% Actually use whos to compare
x_d = double(1000);
x_s = single(1000);
x_i = int32(1000);
whos x_d x_s x_i

% Saturation behaviour
max_int8 = int8(127);
fprintf('int8(127) + int8(1) = %d  (saturates, not -128)\n', max_int8 + int8(1))

% Type conversion
pi_double = pi;
pi_single = single(pi);
pi_int    = int32(pi);    % truncates toward nearest integer
fprintf('pi as double: %.15f\n', pi_double)
fprintf('pi as single: %.8f\n',  pi_single)
fprintf('pi as int32 : %d\n',    pi_int)

% class() and isa()
fprintf('isa(pi_double, ''double'') = %d\n', isa(pi_double, 'double'))
fprintf('isa(pi_int,    ''int32'')  = %d\n', isa(pi_int,    'int32'))
fprintf('isnumeric(pi_double)      = %d\n', isnumeric(pi_double))
```

**Expected Output**

```
a = 42,  class = double
b = 42,  class = int32
int8(127) + int8(1) = 127  (saturates, not -128)
pi as double: 3.141592653589793
pi as single: 3.14159274
pi as int32 : 3
isa(pi_double, 'double') = 1
isa(pi_int,    'int32')  = 1
isnumeric(pi_double)      = 1
```

**Analysis Questions**

1. In MATLAB, what does `class(int32(5) + 2.7)` return? Run it and explain why.
2. What is `intmax('int32')`? What is `intmax('uint8')`? Where do these limits come from mathematically?
3. If `x = uint8(200)` and `y = uint8(100)`, what is `x + y`? Is it 300? Explain the result.
4. Why would you choose `single` precision over `double` in a practical application?

---

### Task 2: Characters and Strings

**Concept**

MATLAB has two ways to represent text:

1. **`char` arrays** — the traditional MATLAB type, stored as a matrix of Unicode code points. Each character takes 2 bytes. Character arrays can be indexed and sliced like any matrix.

2. **`string` objects** — introduced in R2016b. A `string` is an object that wraps text and provides a richer set of methods. String arrays can hold different-length strings in each element, which is impossible with `char` 2D arrays.

| Operation | `char` syntax | `string` syntax |
|-----------|--------------|----------------|
| Create | `c = 'hello'` | `s = "hello"` or `s = string('hello')` |
| Concatenate | `[c1, c2]` | `s1 + s2` or `strcat(s1,s2)` |
| Length | `length(c)` | `strlength(s)` |
| Compare | `strcmp(c1,c2)` | `s1 == s2` |
| Upper | `upper(c)` | `upper(s)` |
| Contains | `~isempty(strfind(c,'x'))` | `contains(s,'x')` |

> **Single quotes vs double quotes:** `'text'` creates a `char` array. `"text"` creates a `string` object. Both are common; know which you are using.

**MATLAB Commands**

```matlab
% --- char arrays ---
c1 = 'Hello';
c2 = 'World';
fprintf('class of c1: %s\n', class(c1))
fprintf('c1 length:   %d\n', length(c1))
fprintf('c1(1):       %s\n', c1(1))       % first character: 'H'
fprintf('c1(2:4):     %s\n', c1(2:4))     % slice: 'ell'

% Concatenation with []
c3 = [c1, ', ', c2, '!'];
fprintf('Concatenated: %s\n', c3)

% ASCII code of a character
fprintf('ASCII of ''A'': %d\n', double('A'))
fprintf('Char from 65: %s\n',  char(65))

% --- string objects ---
s1 = "MATLAB";
s2 = "is fun";
fprintf('class of s1: %s\n', class(s1))
fprintf('s1 length:   %d\n', strlength(s1))

% Concatenation with +
s3 = s1 + " " + s2;
fprintf('Concatenated string: %s\n', s3)

% String functions
fprintf('upper:    %s\n', upper(s1))
fprintf('lower:    %s\n', lower(s1))
fprintf('strtrim:  |%s|\n', strtrim("  hello  "))

% Comparison
fprintf('strcmp c1==''Hello'': %d\n', strcmp(c1, 'Hello'))
fprintf('s1 == "MATLAB":      %d\n', s1 == "MATLAB")

% contains, strsplit, strjoin
sentence = "the quick brown fox";
fprintf('contains ''quick'': %d\n', contains(sentence, 'quick'))
words = strsplit(sentence);
fprintf('Word count: %d\n', length(words))
rejoined = strjoin(words, '-');
fprintf('Rejoined: %s\n', rejoined)
```

**Expected Output**

```
class of c1: char
c1 length:   5
c1(1):       H
c1(2:4):     ell
Concatenated: Hello, World!
ASCII of 'A': 65
Char from 65: A
class of s1: string
s1 length:   6
Concatenated string: MATLAB is fun
upper:    MATLAB
lower:    matlab
strtrim:  |hello|
strcmp c1=='Hello': 1
s1 == "MATLAB":      1
contains 'quick': 1
Word count: 4
Rejoined: the-quick-brown-fox
```

**Analysis Questions**

5. What is the ASCII (Unicode) value of the lowercase letter `'a'`? What is `'z'`? How would you convert every letter in a `char` array to uppercase without using the `upper()` function?
6. What does `'abc' == 'abc'` return in MATLAB? What type is the result? How is this different from `strcmp('abc','abc')`?
7. Can you index into a `string` object with parentheses the same way you can with a `char` array? Try `s1(1)` where `s1 = "MATLAB"` and describe what you get.
8. What is the difference between `strcat` and `[c1, c2]` for concatenating `char` arrays? (Hint: `strcat` has special behaviour with trailing spaces.)

---

### Task 3: Logical Values

**Concept**

Logical values represent true or false. In MATLAB:
- `true` has numeric value `1` and `false` has value `0`
- The `class` of a logical is `'logical'`
- Logical values occupy 1 byte each
- Any non-zero number is treated as `true` in a logical context

**Relational operators** compare two values and return a logical result:

| Operator | Meaning | Example | Result |
|----------|---------|---------|--------|
| `==` | Equal to | `5 == 5` | `1` (true) |
| `~=` | Not equal to | `5 ~= 3` | `1` (true) |
| `<` | Less than | `3 < 5` | `1` (true) |
| `>` | Greater than | `5 > 3` | `1` (true) |
| `<=` | Less than or equal | `5 <= 5` | `1` (true) |
| `>=` | Greater than or equal | `3 >= 5` | `0` (false) |

**Logical operators** combine logical values:

| Operator | Meaning | Notes |
|----------|---------|-------|
| `&&` | Short-circuit AND | Use for scalars in `if` conditions |
| `\|\|` | Short-circuit OR | Use for scalars in `if` conditions |
| `&` | Element-wise AND | Use on arrays |
| `\|` | Element-wise OR | Use on arrays |
| `~` | NOT | Flips true/false |
| `xor(a,b)` | Exclusive OR | True when exactly one input is true |

**MATLAB Commands**

```matlab
% Logical literals
t = true;
f = false;
fprintf('class(true): %s\n', class(t))
fprintf('true = %d, false = %d\n', t, f)

% Relational operators
x = 7;
fprintf('x > 5:  %d\n', x > 5)
fprintf('x == 7: %d\n', x == 7)
fprintf('x ~= 3: %d\n', x ~= 3)
fprintf('x <= 6: %d\n', x <= 6)

% Logical operators
a = true;
b = false;
fprintf('a && b: %d\n', a && b)
fprintf('a || b: %d\n', a || b)
fprintf('~a:     %d\n', ~a)
fprintf('xor(a,b): %d\n', xor(a, b))

% Numeric context: any nonzero is truthy
fprintf('logical(0):   %d\n', logical(0))
fprintf('logical(42):  %d\n', logical(42))
fprintf('logical(-1):  %d\n', logical(-1))

% Combining conditions
age    = 20;
height = 175;
is_eligible = (age >= 18) && (height > 160);
fprintf('Eligible (age>=18 AND height>160): %d\n', is_eligible)
```

**Expected Output**

```
class(true): logical
true = 1, false = 0
x > 5:  1
x == 7: 1
x ~= 3: 1
x <= 6: 0
a && b: 0
a || b: 1
~a:     0
xor(a,b): 1
logical(0):   0
logical(42):  1
logical(-1):  1
Eligible (age>=18 AND height>160): 1
```

**Analysis Questions**

9. What is the difference between `&` and `&&` in MATLAB? When does the short-circuit behaviour of `&&` matter?
10. What does MATLAB return for `0 == false`? What about `1 == true`? What does this tell you about how MATLAB stores logical values internally?
11. What happens if you accidentally use `=` instead of `==` in a comparison, for example `if x = 5`? Try it and write down the error message.
12. Explain the concept of "truthiness": if `n = 7`, is `if n` a valid MATLAB condition? What does it evaluate to?

---

### Task 4: Formatted Output with fprintf

**Concept**

`fprintf` is MATLAB's main function for formatted text output. Its syntax is:

```matlab
fprintf(formatString, value1, value2, ...)
```

The format string contains literal text and **conversion specifiers** that are replaced by the supplied values:

| Specifier | Type | Example | Output |
|-----------|------|---------|--------|
| `%d` or `%i` | Integer | `fprintf('%d', 42)` | `42` |
| `%f` | Floating point | `fprintf('%f', pi)` | `3.141593` |
| `%.2f` | Float, 2 decimals | `fprintf('%.2f', pi)` | `3.14` |
| `%e` | Scientific notation | `fprintf('%e', 0.001)` | `1.000000e-03` |
| `%s` | String/char | `fprintf('%s', 'hi')` | `hi` |
| `%c` | Single character | `fprintf('%c', 65)` | `A` |
| `%%` | Literal percent sign | `fprintf('100%%')` | `100%` |

**Width and precision:**
- `%8d` — right-align integer in a field 8 characters wide
- `%-8d` — left-align integer in a field 8 characters wide
- `%10.4f` — float in field of width 10, 4 decimal places

**Escape sequences:**
- `\n` — newline
- `\t` — tab
- `\\` — literal backslash

**MATLAB Commands**

```matlab
% Basic specifiers
fprintf('Integer:     %d\n',    42)
fprintf('Float:       %f\n',    3.14159)
fprintf('2 decimals:  %.2f\n',  3.14159)
fprintf('Scientific:  %e\n',    0.000123)
fprintf('String:      %s\n',    'hello')
fprintf('Percent:     100%%\n')

% Width and alignment
fprintf('\n--- Column alignment ---\n')
fprintf('%10s %10s %10s\n', 'Name', 'Score', 'Grade')
fprintf('%10s %10.2f %10s\n', 'Alice', 95.678, 'A')
fprintf('%10s %10.2f %10s\n', 'Bob',   82.3,   'B')
fprintf('%10s %10.2f %10s\n', 'Carol', 77.1,   'C')

% Tab separation
fprintf('\nName\tAge\tCity\n')
fprintf('Alice\t20\tBoston\n')
fprintf('Bob\t25\tDenver\n')

% Multiple values in one call
name  = 'MATLAB';
major = 'R2023a';
year  = 2023;
fprintf('\nProduct: %s version %s released in %d\n', name, major, year)
```

**Expected Output**

```
Integer:     42
Float:       3.141590
2 decimals:  3.14
Scientific:  1.230000e-04
String:      hello
Percent:     100%

--- Column alignment ---
      Name      Score      Grade
     Alice      95.68          A
       Bob      82.30          B
     Carol      77.10          C

Name    Age     City
Alice   20      Boston
Bob     25      Denver

Product: MATLAB version R2023a released in 2023
```

**Analysis Questions**

13. What is the difference between `fprintf` and `disp` in terms of newlines? Does `disp` automatically add a newline?
14. If you use `%d` to print a `double` value like `pi`, what does MATLAB print? Try `fprintf('%d\n', pi)`. Is the result what you expected?
15. How would you print the value `1/3` with exactly 10 decimal places?
16. What happens if you provide more values than conversion specifiers in a single `fprintf` call? For example: `fprintf('%d\n', 1, 2, 3)`. Describe the output.

---

### Task 5: Run the Demo Script

**Steps**

1. Open `data_types_demo.m` in the Editor.
2. Press **F5** to run the entire script.
3. The script covers all four sections (Numeric Types, Characters and Strings, Logical Values, Formatted Output).
4. Compare your output with `expected_output/demo_output.txt`.
5. If the string section produces errors, check your MATLAB version supports `string` (R2016b+).

---

### Task 6: Complete the Exercises

Open `exercises.m` and implement the three stubs:

**Exercise 1: Type Inspector**

Given the variables below, use `fprintf` to print each variable's value, class, and whether it is numeric (`isnumeric`):

```matlab
v1 = int16(500);
v2 = 3.14;
v3 = true;
v4 = 'Z';
```

Expected format for each line:
```
v1: value=500, class=int16, isnumeric=1
v2: value=3.14, class=double, isnumeric=1
v3: value=1, class=logical, isnumeric=0
v4: value=Z, class=char, isnumeric=0
```

**Exercise 2: String Builder**

Given:
```matlab
first = "Ada";
last  = "Lovelace";
year  = 1815;
```

- Build a full name string: `"Ada Lovelace"`
- Build a sentence: `"Ada Lovelace was born in 1815"`
- Print whether the sentence contains the word `"born"` (use `contains`)
- Print the sentence in all uppercase

Expected output:
```
Full name: Ada Lovelace
Sentence: Ada Lovelace was born in 1815
Contains 'born': 1
Uppercase: ADA LOVELACE WAS BORN IN 1815
```

**Exercise 3: Logical Classifier**

Given `temperature = 22` (degrees Celsius):
- `is_freezing` = true if temperature <= 0
- `is_hot`      = true if temperature >= 35
- `is_comfortable` = true if temperature > 15 AND temperature < 30

Print each result using `fprintf`. Expected output:
```
Temperature: 22 C
Is freezing: 0
Is hot:      0
Is comfortable: 1
```

---

## F. Check-off Criteria

- [ ] `data_types_demo.m` runs end-to-end without errors
- [ ] Demo output matches `expected_output/demo_output.txt` for all four sections
- [ ] Exercise 1 prints correct type information for all four variables
- [ ] Exercise 2 builds and prints the string sentence correctly, uppercase is correct
- [ ] Exercise 3 logical flags are all correct for `temperature = 22`
- [ ] All 16 analysis questions are answered
- [ ] Name and student ID are in the header of both `.m` files

---

## G. What to Submit

| Item | File/Format | Where |
|------|-------------|-------|
| Demo script | `data_types_demo.m` with name in header | Submission portal |
| Exercises script | `exercises.m` fully completed | Submission portal |
| Analysis answers | PDF or typed `.txt` | Submission portal |
| Screenshot | Command Window after running `exercises.m` | Submission portal |

---

## H. Troubleshooting

| Problem | Likely Cause | Solution |
|---------|-------------|----------|
| `Undefined function 'string'` | MATLAB older than R2016b | Use `char` arrays for all string tasks; note in your answers |
| `int8(127) + 1 = -128` not `127` | Old MATLAB version; behaviour changed in R2010a | Update MATLAB or document the version |
| `fprintf` prints nothing | Missing `\n` or running in a function with no display | Add `\n`; ensure you are in a script, not function |
| `strcmp` returns 0 unexpectedly | Trailing whitespace in one of the strings | Use `strtrim` before comparing |
| `"text"` raises an error | MATLAB older than R2016b | Use single-quoted `char` arrays: `'text'` |
| `%d` prints wrong value for float | `%d` expects integer; float is truncated | Use `%f` or `%.Nf` for floating-point values |
| `contains` not found | MATLAB older than R2016b | Use `~isempty(strfind(str, pattern))` instead |
