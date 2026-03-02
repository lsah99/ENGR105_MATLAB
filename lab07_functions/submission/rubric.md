# Rubric — Lab 07: Functions in MATLAB

**Total Points: 10**

---

## Grading Breakdown

### Part 1 — Demo Script (2 points)

| Criterion | Points | Notes |
|-----------|--------|-------|
| `functions_demo.m` runs without any errors or warnings | 1 | The grader will run the file from a clean workspace |
| Output matches `demo_output.txt` exactly (all 6 sections) | 1 | Automated diff; floating-point values must use `%.4f` format |

**Deductions:**
- −0.5 if one section is missing or has wrong values
- −1.0 if the script throws an error on the grader's machine

---

### Part 2 — Exercise Functions (6 points, 1.5 pts each)

Each exercise is worth **1.5 points**, split as shown:

#### Exercise 1: `rectanglePerimeter` (1.5 pts)

| Criterion | Points |
|-----------|--------|
| Returns correct value for `rectanglePerimeter(6, 4)` → 20 | 0.5 |
| Returns correct value for `rectanglePerimeter(3, 7)` → 20 | 0.5 |
| Function body uses the formula `2*(w+h)` (or equivalent) | 0.5 |

#### Exercise 2: `gradeToGPA` (1.5 pts)

| Criterion | Points |
|-----------|--------|
| Returns 4.0 for `'A'`, 3.0 for `'B'`, 2.0 for `'C'` | 0.75 |
| Returns 1.0 for `'D'`, 0.0 for `'F'` | 0.75 |

**Notes:** Using `switch grade` with string cases, or a chain of `if/elseif`
with `strcmp`, both receive full credit.

#### Exercise 3: `isPalindrome` (1.5 pts)

| Criterion | Points |
|-----------|--------|
| Returns `true` for `'radar'`, `'level'`, `'racecar'` | 0.75 |
| Returns `false` for `'hello'`, `'world'` | 0.75 |

**Notes:** Must return a logical value (1 or 0), not a string. Using `fliplr`
and `strcmp` is the recommended approach, but any correct approach gets credit.

#### Exercise 4: `sumDigits` (1.5 pts)

| Criterion | Points |
|-----------|--------|
| Returns 6 for `sumDigits(123)`, 36 for `sumDigits(9999)` | 0.75 |
| Returns 1 for `sumDigits(1)`, 15 for `sumDigits(456)` | 0.75 |

**Notes:** Must use recursion (not `num2str` + character arithmetic). Grader
will inspect the function body to confirm recursive structure.

---

### Part 3 — Analysis Questions (2 points)

| Criterion | Points |
|-----------|--------|
| Answers provided for at least 3 analysis questions across different tasks | 1.5 |
| Answers are technically accurate and in the student's own words | 0.5 |

**Example of a full-credit answer to "What error do you get if you call a
function before defining it in the same script file?":**

> MATLAB throws `Undefined function 'rectanglePerimeter' for input arguments of
> type 'double'`. This is because when the script runs line-by-line, it
> encounters the call before it has parsed the function definition at the bottom
> of the file. Running the whole script with F5 avoids this issue since MATLAB
> pre-scans the file for local function definitions.

**Example of a full-credit answer to "What happens if you call
`factorialRecursive(-1)`?":**

> The function enters an infinite recursion because the base case `n <= 0`
> should catch -1 (since -1 <= 0), so it actually returns 1. Wait — testing
> it shows `factorialRecursive(-1)` returns 1, which is the base case. The
> function does terminate because -1 satisfies `n <= 0`.

---

## Late Policy

- Submissions within 24 hours of the deadline: −2 points
- Submissions 24–48 hours late: −5 points
- Submissions more than 48 hours late: 0 points (no credit)

## Academic Integrity

All function implementations must be your own work. You may discuss concepts
with classmates but may not share code. Any submission found to be copied will
receive 0 points and be referred to the academic integrity office.

---

## Submission Checklist

Before submitting, confirm:

- [ ] `submission/my_demo_output.txt` — output of `functions_demo.m`
- [ ] `submission/my_exercises_output.txt` — output of `exercises.m`
- [ ] `submission/exercises.m` — completed with all 4 function stubs filled in
- [ ] `submission/analysis_answers.txt` — answers to at least 3 analysis questions
- [ ] All four exercises produce correct output (matches `exercises_expected.txt`)
- [ ] No hardcoded "magic" answers — functions must compute their results
