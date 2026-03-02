---
marp: true
theme: default
paginate: true
backgroundColor: #ffffff
---

# Week 5: Control Flow
## if, elseif, else, switch

**MATLAB for Engineers**
Lab 05 — Making Decisions in Code

---

## Agenda

1. Why Control Flow?
2. if / else Syntax
3. Simple if Example
4. How MATLAB Evaluates Conditions
5. Relational Operators
6. Combining Conditions: AND, OR, NOT
7. Short-Circuit Evaluation
8. Grade Classifier Example
9. switch / case Syntax
10. switch with Strings
11. switch with Numbers
12. if vs switch — When to Use Each
13. Nested if Statements
14. Common Mistakes
15. Quick Reference
16. Exercises Overview
17. Key Takeaways

---

## Why Control Flow?

Without control flow, every script runs **top to bottom**, always the same way.

Control flow lets your code **react to data**:

- Execute different code depending on a value
- Handle edge cases (division by zero, out-of-range inputs)
- Build interactive programs that respond to user input
- Implement algorithms with branching logic

```matlab
% Without control flow — can't handle different cases:
result = x / y;   % crashes if y = 0

% With control flow — handles the edge case safely:
if y ~= 0
    result = x / y;
else
    disp('Error: cannot divide by zero')
end
```

---

## if / else Syntax

The fundamental structure for conditional execution:

```matlab
if condition
    % runs if condition is TRUE (nonzero)
elseif another_condition
    % runs if first was false AND this is true
elseif yet_another_condition
    % runs if all previous conditions were false
else
    % runs if ALL conditions above were false
end   % <-- required! every if must have a matching end
```

Key rules:
- `elseif` and `else` are **optional**
- You can have as many `elseif` branches as needed
- Only the **first** matching branch executes
- Conditions are evaluated **top to bottom** — order matters

---

## Simple if Example

```matlab
temperature = 28;

if temperature > 35
    disp('Very hot — stay hydrated!')
elseif temperature > 25
    disp('Warm — enjoy the sunshine.')
elseif temperature > 15
    disp('Mild — a light jacket may help.')
elseif temperature > 5
    disp('Cool — wear a jacket.')
else
    disp('Cold — bundle up!')
end
```

For `temperature = 28`:
- `28 > 35` is false → skip
- `28 > 25` is true → execute and **stop checking**
- Output: `Warm — enjoy the sunshine.`

The remaining branches are never evaluated once a match is found.

---

## How MATLAB Evaluates Conditions

MATLAB treats any **nonzero value as TRUE** and **zero as FALSE**:

```matlab
if 1;    disp('true');  end   % runs  — 1 is nonzero
if 0;    disp('true');  end   % skips — 0 is zero
if -5;   disp('true');  end   % runs  — -5 is nonzero
if 0.0;  disp('true');  end   % skips — 0.0 is zero

true    % 1
false   % 0
```

For **vectors and matrices**: MATLAB treats the condition as true only if **all elements are nonzero**:

```matlab
v = [1, 2, 3];
if v;  disp('all nonzero');  end   % runs

w = [1, 0, 3];
if w;  disp('all nonzero');  end   % skips — contains a zero
```

Use `any(v)` or `all(v)` to explicitly test vectors.

---

## Relational Operators

These operators compare values and return `1` (true) or `0` (false):

| Operator | Meaning | Example | Result |
|----------|---------|---------|--------|
| `==` | equal to | `5 == 5` | `1` |
| `~=` | not equal to | `3 ~= 4` | `1` |
| `>` | greater than | `7 > 3` | `1` |
| `<` | less than | `2 < 1` | `0` |
| `>=` | greater than or equal | `5 >= 5` | `1` |
| `<=` | less than or equal | `4 <= 3` | `0` |

**Critical warning — `=` vs `==`:**
```matlab
x = 5;     % ASSIGNMENT — sets x to 5
x == 5     % COMPARISON — asks "is x equal to 5?"
```

Using `=` inside an `if` condition is a very common bug.

---

## Combining Conditions: AND, OR, NOT

Use logical operators to build compound conditions:

```matlab
x = 7;

% AND (&&): BOTH conditions must be true
if x > 0 && x < 10
    fprintf('%d is a single-digit positive number\n', x)
end

% OR (||): AT LEAST ONE condition must be true
if x < 0 || x > 5
    fprintf('%d is either negative or greater than 5\n', x)
end

% NOT (~): flips the truth value
if ~(x == 5)
    fprintf('%d is not five\n', x)
end
```

Output for `x = 7`:
```
7 is a single-digit positive number
7 is either negative or greater than 5
7 is not five
```

---

## Short-Circuit Evaluation

`&&` and `||` use **short-circuit evaluation** — they stop as soon as the result is determined:

**`&&` (AND):** if the first operand is `false`, the second is **never evaluated**
**`||` (OR):** if the first operand is `true`, the second is **never evaluated**

This prevents errors from unsafe operations:

```matlab
% Without short-circuit — dangerous:
if (n ~= 0) & (x/n > 1)   % if n=0, divides by zero BEFORE checking n~=0

% With short-circuit — safe:
if (n ~= 0) && (x/n > 1)  % if n=0, stops at n~=0, never divides
    disp('ratio exceeds 1')
end

% Another safe pattern:
if length(v) > 0 && v(1) > 0
    disp('first element is positive')
end
```

**Rule:** Use `&&` and `||` (double) for scalar conditions in `if` statements.

---

## Grade Classifier Example

A complete multi-branch `if/elseif/else` example:

```matlab
score = 73;

if score >= 90
    grade = 'A';
elseif score >= 80
    grade = 'B';
elseif score >= 70
    grade = 'C';
elseif score >= 60
    grade = 'D';
else
    grade = 'F';
end

fprintf('Score %d → Grade %s\n', score, grade)
```

Output: `Score 73 → Grade C`

Note: conditions are checked from **most restrictive to least restrictive**. A score of 95 satisfies `>= 90` first and stops — it never reaches `>= 80`.

---

## switch / case Syntax

`switch` compares one expression against multiple exact values:

```matlab
switch expression     % the value to test
    case value1
        % runs if expression == value1
    case value2
        % runs if expression == value2
    case value3
        % runs if expression == value3
    otherwise
        % runs if no case matched (optional)
end
```

Key differences from C/Java:
- **No `break` needed** — MATLAB automatically exits after the matching case
- Works with both **numbers** and **strings**
- Multiple values can share one case using a **cell array**: `case {v1, v2}`

---

## switch with Strings

`switch` is especially clean for string comparisons:

```matlab
day = 'Monday';

switch day
    case 'Monday'
        disp('Start of the work week!')
    case 'Friday'
        disp('Almost the weekend!')
    case {'Saturday', 'Sunday'}   % group multiple values in a cell array
        disp('Weekend — time to relax!')
    case {'Tuesday', 'Wednesday', 'Thursday'}
        disp('Regular weekday.')
    otherwise
        disp('Not a valid day name.')
end
```

The cell array `{'Saturday', 'Sunday'}` lets you group multiple values into a single case without duplicating the code block.

String comparison with `switch` is cleaner than `if strcmp(day, 'Monday')`.

---

## switch with Numbers

```matlab
op = 2;
a  = 10;
b  = 4;

switch op
    case 1
        result = a + b;
        fprintf('%d + %d = %d\n', a, b, result)
    case 2
        result = a - b;
        fprintf('%d - %d = %d\n', a, b, result)
    case 3
        result = a * b;
        fprintf('%d × %d = %d\n', a, b, result)
    case 4
        if b ~= 0
            result = a / b;
            fprintf('%d / %d = %.4f\n', a, b, result)
        else
            error('Division by zero!')
        end
    otherwise
        error('Unknown operation: %d', op)
end
```

---

## if vs switch — When to Use Each

Choose the right tool for the situation:

| Situation | Use | Example |
|-----------|-----|---------|
| Range checks | `if / elseif` | `if x > 5` |
| Comparing to exact values | `switch` | `switch color` |
| Complex boolean expressions | `if / elseif` | `if x>0 && y<10` |
| Menu or option selection | `switch` | `switch menu_choice` |
| Testing a single string/number | `switch` | `switch day_name` |
| Multiple conditions per branch | `if / elseif` | combined with `&&`, `\|\|` |

**Rule of thumb:**
- If you're writing `if x == 1 ... elseif x == 2 ... elseif x == 3 ...`, switch is cleaner
- If you're writing range comparisons, stick with `if/elseif`

---

## Nested if Statements

You can place `if` statements inside other `if` statements:

```matlab
x = 7;

if x > 0
    disp('x is positive')
    if mod(x, 2) == 0
        disp('x is also even')
    else
        disp('x is also odd')
    end
else
    disp('x is zero or negative')
end
```

**Warning:** Deep nesting is hard to read and maintain.

```matlab
% Hard to read (3 levels deep):
if a
    if b
        if c
            doSomething()
        end
    end
end

% Prefer: flatten with elseif or early return
if a && b && c; doSomething(); end
```

---

## Logical Operators: Single vs Double

MATLAB has two sets of AND/OR operators:

| Operator | Type | Short-circuit? | Use for |
|----------|------|----------------|---------|
| `&&` | scalar AND | Yes | `if` conditions (scalars) |
| `\|\|` | scalar OR | Yes | `if` conditions (scalars) |
| `&` | array AND | No | Element-wise on arrays |
| `\|` | array OR | No | Element-wise on arrays |

```matlab
% Scalar condition in if — use &&, ||
if x > 0 && x < 10
    disp('single digit positive')
end

% Element-wise on arrays — use &, |
v = [1, -2, 3, -4];
positive = v > 0;            % [1 0 1 0]
small    = abs(v) < 3;       % [1 1 1 0]
filter   = positive & small; % [1 0 1 0]
```

---

## String Comparison: == vs strcmp

Using `==` to compare strings in an `if` statement does NOT work as expected:

```matlab
name = 'Alice';

% WRONG — compares character by character, returns an array:
if name == 'Alice'   % works only if same length, and awkwardly
    disp('Hello Alice')
end

% CORRECT — use strcmp for string equality:
if strcmp(name, 'Alice')
    disp('Hello Alice')
end

% Case-insensitive comparison:
if strcmpi(name, 'alice')   % strcmpi ignores case
    disp('Hello Alice (case-insensitive)')
end
```

In `switch`, string matching is handled automatically and correctly.

---

## Common Mistakes

**1. Assignment instead of comparison**
```matlab
if x = 5    % WRONG: this is assignment, causes a syntax error
if x == 5   % correct: comparison
```

**2. Missing `end`**
```matlab
if x > 0
    disp('positive')
% missing end — MATLAB will error at the next statement or end of file
end   % required!
```

**3. Unnecessary `break` in switch**
```matlab
switch x
    case 1
        disp('one')
        break    % NOT needed — causes an error outside a loop
end
```

**4. Using `==` to compare strings**
```matlab
if day == 'Monday'   % unreliable for strings
if strcmp(day, 'Monday')   % correct
```

**5. Off-by-one in boundary conditions**
```matlab
if score > 90   % misses exactly 90
if score >= 90  % correct: includes 90
```

---

## Quick Reference

**if / elseif / else:**
```matlab
if condition1
    % ...
elseif condition2
    % ...
else
    % ...
end
```

**switch / case:**
```matlab
switch expr
    case val1
        % ...
    case {val2, val3}
        % ...
    otherwise
        % ...
end
```

**Logical operators:**
| Symbol | Meaning |
|--------|---------|
| `&&` | scalar AND |
| `\|\|` | scalar OR |
| `~` | NOT |
| `==` | equal |
| `~=` | not equal |

---

## Input Validation with if

Control flow is essential for validating user input before processing:

```matlab
% Get and validate a test score
score = input('Enter test score (0-100): ');

if ~isnumeric(score)
    error('Input must be a number.')
elseif score < 0
    error('Score cannot be negative.')
elseif score > 100
    error('Score cannot exceed 100.')
end

% Only reaches here if input is valid
fprintf('Valid score: %.1f\n', score)
```

Good validation practice:
- Check the most dangerous conditions first
- Use `error()` to halt execution with an informative message
- Use `warning()` for non-fatal issues that should still be flagged

---

## Practical Example: Quadratic Formula

Solve ax² + bx + c = 0 — requires careful branching:

```matlab
a = 1;  b = -3;  c = 2;

if a == 0
    % Not a quadratic equation
    if b == 0
        disp('No solution (0 = c)')
    else
        fprintf('Linear solution: x = %.4f\n', -c/b)
    end
else
    discriminant = b^2 - 4*a*c;

    if discriminant > 0
        x1 = (-b + sqrt(discriminant)) / (2*a);
        x2 = (-b - sqrt(discriminant)) / (2*a);
        fprintf('Two real roots: x1=%.4f, x2=%.4f\n', x1, x2)
    elseif discriminant == 0
        x = -b / (2*a);
        fprintf('One repeated root: x=%.4f\n', x)
    else
        fprintf('Complex roots (discriminant = %.4f)\n', discriminant)
    end
end
```

---

## Ternary-style Assignment with if

MATLAB has no ternary operator (`? :`), but you can write concise conditional assignments:

```matlab
% Verbose version:
if x > 0
    label = 'positive';
else
    label = 'non-positive';
end

% Using a helper pattern (one-liner style):
label = 'non-positive';
if x > 0; label = 'positive'; end

% For numeric values, use logical indexing or multiplication:
% abs_val = x * sign(x)       equivalent to abs(x)
% clamped = min(max(x, 0), 1) clamp between 0 and 1

% Select from two values based on condition (MATLAB idiom):
values = [0, 1];
result = values(1 + (x > 0));   % index 1 if x<=0, index 2 if x>0
```

This pattern avoids full `if/else` blocks when a simple value selection is all that is needed.

---

## Debugging Control Flow

When your conditions are not behaving as expected, add diagnostic output:

```matlab
x = 15;
threshold = 10;

fprintf('x = %d, threshold = %d\n', x, threshold)
fprintf('x > threshold: %d\n', x > threshold)
fprintf('x == threshold: %d\n', x == threshold)

if x > threshold
    disp('Branch A: x exceeds threshold')
elseif x == threshold
    disp('Branch B: x equals threshold')
else
    disp('Branch C: x is below threshold')
end
```

Use `fprintf` to print the actual values and condition results before the `if`. This quickly reveals whether the condition evaluates to what you expect.

The MATLAB debugger (`dbstop if error`, `dbstop at line N`) is also invaluable for tracing through branching logic step by step.

---

## Logical Indexing as an Alternative to if

For operations on arrays, **logical indexing** often replaces `if` statements entirely:

```matlab
v = [3, -1, 7, -5, 2, -8, 4];

% Without logical indexing — verbose loop with if:
result = zeros(size(v));
for k = 1:length(v)
    if v(k) > 0
        result(k) = v(k);
    else
        result(k) = 0;
    end
end

% With logical indexing — concise:
result = v;
result(v < 0) = 0;    % set all negative elements to 0

% More examples:
positive_vals = v(v > 0);       % extract: [3  7  2  4]
v(v > 5) = 5;                   % clamp maximum to 5
count_neg = sum(v < 0);         % count negative elements: 3
```

Logical indexing is a powerful MATLAB pattern — learn to recognize when it replaces an `if` inside a loop.

---

## Control Flow with Functions: error and warning

MATLAB's `error` and `warning` are built-in control flow tools for exceptional cases:

```matlab
function result = safe_divide(a, b)
    if ~isnumeric(a) || ~isnumeric(b)
        error('safe_divide:badInput', ...
              'Both inputs must be numeric. Got %s and %s.', ...
              class(a), class(b))
    end
    if b == 0
        warning('safe_divide:divByZero', ...
                'Divisor is zero — returning Inf.')
        result = Inf;
        return     % early exit from function
    end
    result = a / b;
end
```

Key tools:
- `error(id, msg)` — halt execution and display a red error message
- `warning(id, msg)` — print a yellow warning but continue execution
- `return` — exit the current function immediately (like `break` for functions)

---

## Summary: Condition Evaluation Cheat Sheet

A concise reference for writing correct conditions:

```matlab
% Number comparisons
x > 0         % strictly greater
x >= 0        % greater or equal
x == 5        % equal (double =)
x ~= 5        % not equal

% Compound conditions (scalars)
x > 0 && x < 10     % AND (short-circuit)
x < 0 || x > 100    % OR  (short-circuit)
~(x == 5)           % NOT

% String comparisons
strcmp(s, 'hello')       % case-sensitive equal
strcmpi(s, 'hello')      % case-insensitive equal
contains(s, 'sub')       % substring check
startsWith(s, 'pre')     % prefix check

% Array tests
any(v > 0)    % true if at least one element > 0
all(v > 0)    % true if every element > 0
isempty(A)    % true if A has zero elements
isnumeric(x)  % true if x is a numeric type
```

---

## Exercises Overview

**Exercise 1 — Number Classifier**
Write a script that takes a number `x` and prints:
- Whether it is positive, negative, or zero
- Whether it is even or odd (for integers)
- Whether it is in the range [-10, 10]
Use `if/elseif/else` and combine conditions with `&&`/`||`.

**Exercise 2 — BMI Calculator**
Given weight (kg) and height (m), compute BMI = weight/height².
Classify the result using `if/elseif`:
- BMI < 18.5 → Underweight
- 18.5 ≤ BMI < 25 → Normal weight
- 25 ≤ BMI < 30 → Overweight
- BMI ≥ 30 → Obese

**Exercise 3 — Month Name Converter**
Given a number 1–12, use `switch` to print the corresponding month name. Handle invalid input with `otherwise`. Extend to also print the number of days in that month.

---

## Key Takeaways

1. **Every `if` must have a matching `end`.** Missing `end` is the most common syntax error. MATLAB's editor will highlight unmatched blocks.

2. **Use `==` for comparison, never `=` in conditions.** The single `=` is assignment. Using it in an `if` condition is a logic error or syntax error.

3. **`&&` and `||` short-circuit — use them in `if` conditions.** They prevent errors from unsafe operations (like division by zero) by not evaluating the second operand when unnecessary.

4. **`switch` is cleaner than long `if/elseif` chains for exact value matching.** No `break` is needed — MATLAB automatically exits after the matching case.

5. **Compare strings with `strcmp`, not `==`.** The `==` operator on strings compares character by character and returns an array, not a single true/false value.
