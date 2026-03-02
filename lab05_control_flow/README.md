# Lab 05: Control Flow

**Estimated Time:** 60–90 minutes | **Points:** 10

---

## A. Overview

Every useful program needs to make decisions. Control flow structures — `if`, `elseif`, `else`, and `switch` — allow your code to choose different execution paths based on the current values of variables. Without these structures, a script runs exactly the same way every time regardless of input. With them, you can write general-purpose programs that respond intelligently to data.

This lab covers MATLAB's conditional branching constructs in depth. You will write code that classifies temperatures, assigns letter grades, dispatches on day names, and implements a simple calculator. Each task builds on the last and introduces increasingly sophisticated logical conditions, including compound expressions with `&&`, `||`, and `~`.

---

## B. Learning Objectives

- [ ] Write syntactically correct `if`, `elseif`, and `else` blocks in MATLAB
- [ ] Combine multiple conditions using `&&` (AND), `||` (OR), and `~` (NOT)
- [ ] Build a multi-branch `elseif` chain to classify values into categories
- [ ] Use `switch/case` with both string and numeric operands
- [ ] Group multiple case values using cell array syntax `{'val1', 'val2'}`
- [ ] Use the `otherwise` clause to handle unmatched cases
- [ ] Complete three exercises: sign/parity classifier, BMI calculator, month name converter
- [ ] Trace through conditional logic mentally to predict output before running

---

## C. Prerequisites

| Tool / Concept | Check Command | Expected Output |
|---|---|---|
| MATLAB installed | `ver` | Lists MATLAB version |
| Labs 01–04 completed | Review notes | Variables, vectors, matrices understood |
| Boolean values | Type `3 > 2` | `ans = 1` |
| Modulo operator | Type `mod(7, 2)` | `ans = 1` |
| Lab folder structure | `ls ~/MATLAB_LABS/lab05_control_flow/` | `starter_code/  expected_output/  submission/` |

---

## D. Setup

1. Set your MATLAB working directory:
   ```matlab
   cd ~/MATLAB_LABS/lab05_control_flow/starter_code
   ```

2. Open both scripts in the editor:
   ```matlab
   edit control_flow_demo.m
   edit exercises.m
   ```

3. Run the demo first to see it working:
   ```matlab
   run control_flow_demo.m
   ```

4. Open the expected outputs for reference:
   ```
   expected_output/demo_output.txt
   expected_output/exercises_expected.txt
   ```

5. In MATLAB, confirm the logical operators work as expected:
   ```matlab
   x = 5;
   disp(x > 3 && x < 10)   % should print 1
   disp(x < 3 || x > 4)    % should print 1
   disp(~(x == 5))          % should print 0
   ```

---

## E. Tasks

---

### Task 1: if / elseif / else

**Concept:**

The `if` statement evaluates a logical expression. If the expression is true (non-zero), the body of the `if` block executes. Otherwise, MATLAB checks each `elseif` in order, and finally falls through to `else` if no condition matched. Every `if` must end with `end`.

**Syntax:**
```matlab
if condition1
    % runs if condition1 is true
elseif condition2
    % runs if condition1 is false AND condition2 is true
else
    % runs if no condition above was true
end
```

A condition is "true" if it evaluates to a non-zero scalar. A condition is "false" if it evaluates to 0.

**MATLAB Commands:**

```matlab
% --- Task 1: if / elseif / else ---
fprintf('=== Task 1: if / elseif / else ===\n\n')

temp = 22;   % temperature in Celsius

if temp < 0
    description = 'freezing';
elseif temp < 10
    description = 'cold';
elseif temp < 20
    description = 'cool';
elseif temp < 30
    description = 'warm';
else
    description = 'hot';
end

fprintf('Temperature: %d C  ->  %s\n\n', temp, description)

% Only the FIRST matching branch executes.
% Change temp and trace which branch fires.
temp_list = [-5, 5, 15, 25, 35];
for i = 1:length(temp_list)
    t = temp_list(i);
    if t < 0
        label = 'freezing';
    elseif t < 10
        label = 'cold';
    elseif t < 20
        label = 'cool';
    elseif t < 30
        label = 'warm';
    else
        label = 'hot';
    end
    fprintf('  %4d C  ->  %s\n', t, label)
end
fprintf('\n')
```

**Expected Output:**

```
=== Task 1: if / elseif / else ===

Temperature: 22 C  ->  warm

    -5 C  ->  freezing
     5 C  ->  cold
    15 C  ->  cool
    25 C  ->  warm
    35 C  ->  hot
```

**Analysis Questions:**

1. What is the key difference between having multiple independent `if` statements versus a single `if/elseif/else` chain?
2. If `temp = 0`, which branch fires in the first block above? Is 0 < 0 true or false in MATLAB?
3. What happens if you remove the `else` clause and no `elseif` matches? What is the value of `description`?
4. If you reversed the order of the `elseif` conditions (checked `temp < 30` before `temp < 10`), would the logic still be correct? Why or why not?

**Save output:**

```matlab
diary task1_output.txt
% run the commands above
diary off
```

---

### Task 2: Combining Conditions

**Concept:**

MATLAB provides three logical operators for combining Boolean expressions:

| Operator | Meaning | Example | Result |
|---|---|---|---|
| `&&` | AND — both must be true | `x > 0 && x < 10` | True only if x in (0,10) |
| `\|\|` | OR — at least one must be true | `x < 0 \|\| x > 100` | True if x is outside [0,100] |
| `~` | NOT — inverts the truth value | `~(x == 5)` | True if x is not 5 |
| `~=` | Not-equal | `x ~= 5` | True if x is not 5 (shorthand) |

**Short-circuit evaluation:** MATLAB's `&&` and `||` are short-circuit operators. In `A && B`, if `A` is false, MATLAB does not evaluate `B`. This is efficient and avoids errors (e.g., division by zero in a compound check).

**MATLAB Commands:**

```matlab
% --- Task 2: Combining Conditions ---
fprintf('=== Task 2: Combining Conditions ===\n\n')

% AND: both conditions must hold
x = 7;
if x > 0 && x < 10
    fprintf('%d is a single-digit positive number.\n', x)
end

% OR: at least one must hold
score = 95;
if score >= 90 || score == 0
    fprintf('Score %d: either excellent or absent.\n', score)
end

% NOT: invert
flag = false;
if ~flag
    fprintf('The flag is OFF.\n')
end

% Nested conditions
age = 25;
has_license = true;
if age >= 16 && has_license
    fprintf('Age %d with license: may drive.\n', age)
else
    fprintf('Age %d: cannot drive.\n', age)
end

% Combined example: number in a range
value = 45;
if value >= 0 && value <= 100
    if value >= 70
        fprintf('%d: passing grade range.\n', value)
    else
        fprintf('%d: failing grade range.\n', value)
    end
else
    fprintf('%d: out of valid range [0, 100].\n', value)
end

% NOT EQUAL
color = 'red';
if ~strcmp(color, 'blue')
    fprintf('Color is not blue; it is %s.\n\n', color)
end
```

**Expected Output:**

```
=== Task 2: Combining Conditions ===

7 is a single-digit positive number.
Score 95: either excellent or absent.
The flag is OFF.
Age 25 with license: may drive.
45: passing grade range.
Color is not blue; it is red.
```

**Analysis Questions:**

1. MATLAB also has `&` and `|` (single ampersand/pipe) as logical operators. When should you use `&&` instead of `&`?
2. Write a single Boolean expression that is true when a variable `n` is divisible by both 3 and 5.
3. The expression `~(A && B)` is equivalent to what expression using De Morgan's law?
4. Can you use `&&` to compare two matrices? What happens if you try `[1 0] && [1 1]`?

---

### Task 3: Grade Classifier

**Concept:**

A common real-world use of `if/elseif` chains is classification — mapping a continuous value into one of several discrete categories. The key design principle is to order your conditions from most restrictive to least restrictive (or highest to lowest), so each `elseif` only needs to check one boundary.

**MATLAB Commands:**

```matlab
% --- Task 3: Grade Classifier ---
fprintf('=== Task 3: Grade Classifier ===\n\n')

scores = [95, 83, 72, 61, 55, 45];

for i = 1:length(scores)
    s = scores(i);

    if s >= 90
        grade = 'A';
    elseif s >= 80
        grade = 'B';
    elseif s >= 70
        grade = 'C';
    elseif s >= 60
        grade = 'D';
    else
        grade = 'F';
    end

    fprintf('Score: %3d  ->  Grade: %s\n', s, grade)
end

fprintf('\n')

% Including +/- grades
fprintf('With +/- grades:\n')
s = 87;
if s >= 97
    grade = 'A+';
elseif s >= 93
    grade = 'A';
elseif s >= 90
    grade = 'A-';
elseif s >= 87
    grade = 'B+';
elseif s >= 83
    grade = 'B';
elseif s >= 80
    grade = 'B-';
elseif s >= 77
    grade = 'C+';
elseif s >= 73
    grade = 'C';
elseif s >= 70
    grade = 'C-';
else
    grade = 'D or below';
end
fprintf('Score %d -> Grade %s\n\n', s, grade)
```

**Expected Output:**

```
=== Task 3: Grade Classifier ===

Score:  95  ->  Grade: A
Score:  83  ->  Grade: B
Score:  72  ->  Grade: C
Score:  61  ->  Grade: D
Score:  55  ->  Grade: F
Score:  45  ->  Grade: F

With +/- grades:
Score 87 -> Grade B+
```

**Analysis Questions:**

1. Why is it important to check `s >= 90` before `s >= 80`? What would happen if you reversed those two conditions?
2. Could you implement this grade classifier using a `switch` statement? Why or why not?
3. How would you modify the classifier to also print a message when a score is outside the valid range [0, 100]?
4. If you had 100 score categories, an `if/elseif` chain would be very long. What alternative data structure might be more efficient?

---

### Task 4: switch / case

**Concept:**

The `switch` statement is ideal when you want to branch based on the exact value of a variable, especially strings or small integers. It is more readable than a long `if/elseif` chain of equality checks. Each `case` matches an exact value; `otherwise` handles unmatched values.

**Syntax:**
```matlab
switch variable
    case value1
        % do something
    case value2
        % do something else
    case {value3, value4}
        % cell array groups multiple values into one branch
    otherwise
        % runs if no case matched
end
```

**MATLAB Commands:**

```matlab
% --- Task 4: switch/case with strings ---
fprintf('=== Task 4: switch/case ===\n\n')

days_to_check = {'Monday', 'Saturday', 'Wednesday', 'Sunday', 'Holiday'};

for i = 1:length(days_to_check)
    day = days_to_check{i};

    switch day
        case {'Monday', 'Tuesday', 'Wednesday', 'Thursday', 'Friday'}
            day_type = 'Weekday';
        case {'Saturday', 'Sunday'}
            day_type = 'Weekend';
        otherwise
            day_type = 'Unknown day';
    end

    fprintf('%-12s  ->  %s\n', day, day_type)
end

fprintf('\n')

% String switch: season
season = 'autumn';
switch season
    case 'spring'
        fprintf('Flowers are blooming.\n')
    case 'summer'
        fprintf('It is hot and sunny.\n')
    case {'autumn', 'fall'}
        fprintf('Leaves are turning.\n')
    case 'winter'
        fprintf('Snow is falling.\n')
    otherwise
        fprintf('Unknown season: %s\n', season)
end
fprintf('\n')
```

**Expected Output:**

```
=== Task 4: switch/case ===

Monday        ->  Weekday
Saturday      ->  Weekend
Wednesday     ->  Weekday
Sunday        ->  Weekend
Holiday       ->  Unknown day

Leaves are turning.
```

**Analysis Questions:**

1. What syntax do you use in a `case` clause to match multiple values in a single branch? Show an example.
2. What happens if you omit the `otherwise` clause and no `case` matches?
3. Does MATLAB's `switch` statement fall through from one `case` to the next (like C's `switch`)? Test it.
4. Can you use `switch` with a floating-point number like `3.14`? Is that a good idea? Why?

---

### Task 5: Numeric switch

**Concept:**

`switch` works equally well with integer values. This is useful for menu-driven programs or when a variable holds a numeric code that maps to a behavior.

**MATLAB Commands:**

```matlab
% --- Task 5: Numeric switch ---
fprintf('=== Task 5: Numeric switch ===\n\n')

% Simple calculator using operation codes
a = 12;
b = 4;
operations = [1, 2, 3, 4, 5];

for op = operations
    switch op
        case 1
            result = a + b;
            symbol = '+';
        case 2
            result = a - b;
            symbol = '-';
        case 3
            result = a * b;
            symbol = '*';
        case 4
            result = a / b;
            symbol = '/';
        otherwise
            result = NaN;
            symbol = '?';
    end

    if isnan(result)
        fprintf('%d %s %d  ->  Unknown operation (code %d)\n', a, symbol, b, op)
    else
        fprintf('%d %s %d  =  %.4g\n', a, symbol, b, result)
    end
end

fprintf('\n')

% Switch on month number
month_num = 11;
switch month_num
    case {3, 4, 5}
        season = 'Spring';
    case {6, 7, 8}
        season = 'Summer';
    case {9, 10, 11}
        season = 'Autumn';
    case {12, 1, 2}
        season = 'Winter';
    otherwise
        season = 'Invalid month';
end
fprintf('Month %d is in: %s\n\n', month_num, season)
```

**Expected Output:**

```
=== Task 5: Numeric switch ===

12 + 4  =  16
12 - 4  =  8
12 * 4  =  48
12 / 4  =  3
12 ? 4  ->  Unknown operation (code 5)

Month 11 is in: Autumn
```

**Analysis Questions:**

1. Why is `switch` cleaner than a series of `if/elseif` checks like `if op == 1 ... elseif op == 2`?
2. The `isnan()` function was used above to detect an invalid operation. What does `NaN` stand for and when does MATLAB produce it?
3. What would happen if you used `switch` with a floating-point variable that has rounding errors (e.g., `0.1 + 0.2` vs `0.3`)?
4. Modify the calculator to also handle `op = 5` as modulo (`mod(a, b)`). What change is needed?

---

### Task 6: Complete the Exercises

Open `starter_code/exercises.m` and complete all three exercises:

**Exercise 1: Sign and Parity Classifier**

Given a list of numbers `[-3, 0, 4, 7]`, for each number determine:
- Whether it is `positive`, `negative`, or `zero` (use if/elseif/else)
- Whether it is `even` or `odd` (use `mod(n, 2)` and if/else)

Then print a single line like `-3 is negative and odd`.

Key points:
- Zero is neither positive nor negative; treat it as its own category
- Zero counts as even (its remainder when divided by 2 is 0)
- Test with: `mod(n, 2) == 0` for even

**Exercise 2: BMI Calculator**

Given `weight_kg = 70` and `height_m = 1.75`, compute:
```matlab
bmi = weight_kg / height_m^2;
```
Then classify using:
- BMI < 18.5: `Underweight`
- 18.5 <= BMI < 25: `Normal weight`
- 25 <= BMI < 30: `Overweight`
- BMI >= 30: `Obese`

Print: `BMI = XX.XX -> Classification`

**Exercise 3: Month Number to Name**

Use a `switch` statement to convert a month number (1–12) to its full English name. For invalid values, print `Invalid month: XX`. Test with `[1, 7, 12, 15]`.

---

## F. Check-off Criteria

- [ ] `control_flow_demo.m` runs without errors and matches `demo_output.txt`
- [ ] Exercise 1 correctly classifies all four values for sign and parity
- [ ] Exercise 2 computes BMI correctly and prints the right classification
- [ ] Exercise 3 uses `switch` (not `if`) and handles invalid months
- [ ] Student can explain the difference between `&&` and `&`
- [ ] Student can explain why `switch` is preferred over `if/elseif` for discrete value matching
- [ ] All three exercises saved in `exercises.m` and submitted

---

## G. What to Submit

| Filename | Description |
|---|---|
| `exercises.m` | Completed exercise script |
| `task1_output.txt` | Optional diary output from Task 1 |

---

## H. Troubleshooting

| Problem | Likely Cause | Fix |
|---|---|---|
| `Undefined function 'mod'` | Typo or wrong function name | Use `mod(n, 2)` exactly; check spelling |
| Exercise 1 prints wrong sign | Wrong comparison direction | Check: `n > 0` is positive, `n < 0` is negative |
| `0 is zero and odd` | Forgot to check `mod(0,2)` | `mod(0,2) == 0` so zero is even |
| Exercise 2 BMI classified wrong | Wrong boundary | Use `>=` not `>` for the lower bound of each range |
| Exercise 3 month 7 not working | Mistyped case value | Ensure you're switching on `month_num` not `month_name` |
| `switch` not matching | String case sensitivity | MATLAB switch with strings IS case-sensitive: `'January'` != `'january'` |
| `otherwise` branch always fires | Switch variable is wrong type | Check that the switch expression and case values are the same type |
| `elseif` vs `else if` | `else if` is two nested statements | In MATLAB, use `elseif` (one word); `else if` works but requires extra `end` |
| No output at all | Missing `fprintf` | Make sure each branch includes a print statement |
| `True` and `False` not recognized | Wrong capitalization | MATLAB uses lowercase `true` and `false`; capital letters are variable names |
