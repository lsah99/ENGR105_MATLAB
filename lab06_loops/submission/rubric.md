# Lab 06: Loops — Grading Rubric

**Total Points: 10**

---

## Rubric Table

| # | Criterion | Points | Description |
|---|---|---|---|
| 1 | Script runs without errors | 1 | `exercises.m` executes from top to bottom without halting MATLAB errors |
| 2 | Exercise 1: Factorial | 2 | Correct `10! = 3628800` computed using a `for` loop without `factorial()` |
| 3 | Exercise 2: Find Threshold | 2 | Correct `n = 23, n^2 = 529` found using a `while` loop |
| 4 | Exercise 3: i+j Matrix | 2 | Correct 5×5 matrix with nested loops and pre-allocation |
| 5 | Exercise 4: Fibonacci | 2 | Correct 20-term sequence, pre-allocated, first value > 100 identified |
| 6 | Code quality and pre-allocation awareness | 1 | Pre-allocation used in Ex. 3 and Ex. 4; comments present; no `factorial()` in Ex. 1 |

---

## Per-Exercise Grading Notes

### Exercise 1: Factorial (2 points)

**The correct answer:** `10! = 3628800`

**Full credit (2/2):**
- Uses a `for` loop (not `factorial()`, not `prod()`)
- Initializes an accumulator to `1` (not `0`!)
- Multiplies accumulator by each integer from 1 to 10 (or equivalently 2 to 10)
- Prints `10! = 3628800` exactly

**Partial credit (1/2):**
- Correct answer but used `prod(1:10)` or `factorial(10)` instead of an explicit loop
- Correct loop but initialized accumulator to 0 (result would be 0)
- Correct loop but off-by-one (e.g., only multiplied 1 through 9)

**No credit (0/2):**
- Hardcoded `3628800`
- Used neither loop nor accumulation

**Key diagnostic:** Check the loop bounds. `for k = 1:10` is correct. `for k = 2:10` also works (1 is multiplicative identity). `for k = 0:10` multiplies by 0 and gives 0.

---

### Exercise 2: Find Threshold (2 points)

**The correct answer:** `n = 23, n^2 = 529`

**Verification:** 22^2 = 484 <= 500, 23^2 = 529 > 500. So 23 is the smallest.

**Full credit (2/2):**
- Uses a `while` loop (not a `for` loop)
- Condition is `while n^2 <= 500` (or equivalent: `while ~(n^2 > 500)`)
- Starts `n = 1` (or 0, which gives the same result after increment)
- Correct increment strategy: n incremented before or after check, logic consistent
- Prints `Smallest n where n^2 > 500:  n = 23,  n^2 = 529`

**Common approaches that are both correct:**
```matlab
% Approach A: increment then check
n = 0;
while n^2 <= 500
    n = n + 1;
end

% Approach B: check at start of next iteration
n = 1;
while n^2 <= 500
    n = n + 1;
end
```
Both yield n = 23 after the loop.

**Partial credit (1/2):**
- Used a `for` loop with a hardcoded range (e.g., `for n = 1:100`) — correct answer but wrong construct
- Correct logic but wrong output format
- Off-by-one: prints n = 22 (found the last n that does NOT satisfy the condition)

**No credit (0/2):**
- Hardcoded n = 23
- No loop used

---

### Exercise 3: i+j Matrix (2 points)

**The correct matrix:**
```
   2   3   4   5   6
   3   4   5   6   7
   4   5   6   7   8
   5   6   7   8   9
   6   7   8   9  10
```

**Full credit (2/2):**
- Pre-allocates the matrix: `M = zeros(5, 5)` before the loops
- Uses nested `for` loops: outer over `i = 1:5`, inner over `j = 1:5`
- Assigns `M(i,j) = i + j`
- Displays the matrix using `disp(M)` or similar
- Matrix matches expected output exactly

**Partial credit (1/2):**
- Correct matrix values but no pre-allocation (uses dynamic growth)
- Pre-allocation present and correct but wrong matrix formula (e.g., `i * j` instead of `i + j`)
- Correct loop structure but off-by-one in index (e.g., started at 0)

**No credit (0/2):**
- No loops used (e.g., `M = toeplitz(2:6, 2:6)` or hardcoded matrix)
- Script errors preventing execution

**Note on pre-allocation:** Deduct 0.5 if loops are used but pre-allocation is absent. This is explicitly covered in Task 5 of the lab.

---

### Exercise 4: Fibonacci Sequence (2 points)

**The correct first 20 Fibonacci numbers:**
```
1  1  2  3  5  8  13  21  34  55  89  144  233  377  610  987  1597  2584  4181  6765
```

**The first value greater than 100:** `144` (F(12))

**Full credit (2/2):**
- Pre-allocates the vector: `F = zeros(1, 20)` (or `ones(1,20)`)
- Sets initial conditions: `F(1) = 1; F(2) = 1`
- Loop from `i = 3:20` computing `F(i) = F(i-1) + F(i-2)`
- Displays the full 20-number sequence on one line
- Correctly identifies `144` as the first Fibonacci number greater than 100

**Partial credit (1/2):**
- Sequence correct but not pre-allocated (grows dynamically with `end+1`)
- Pre-allocated and sequence correct but first value > 100 not found or wrong
- Pre-allocated but wrong initial conditions (e.g., F(1)=0, F(2)=1 gives different sequence)
- First value > 100 found using a separate `for` loop (acceptable) but using `while` is more natural

**No credit (0/2):**
- Hardcoded the sequence
- Script errors preventing execution

**Note on initial conditions:** Some textbooks define F(1)=0, F(2)=1. The exercise specifies F(1)=1, F(2)=1. Accept both conventions but the first value > 100 answer changes (still 144 in both conventions).

---

### Code Quality and Pre-allocation Awareness (1 point)

**Full credit (1/1):**
- `zeros(1, n)` or equivalent pre-allocation used in Exercise 3 (matrix) and Exercise 4 (vector)
- Exercise 1 does NOT use `factorial()` or `prod()` — explicit loop only
- Each exercise has at least one comment explaining the approach
- Output format matches specifications (`%.0f` or `%d` for integers, correct labels)

**Partial credit (0.5/1):**
- Pre-allocation in one exercise but not the other
- Exercise 1 uses `factorial()` despite the explicit instruction not to
- Very minimal comments (only one total for all four exercises)

**No credit (0/1):**
- No pre-allocation anywhere
- Exercise 1 uses `factorial()`
- No comments

---

## Common Mistakes Summary

| Mistake | Exercise | Impact |
|---|---|---|
| `result = 0` instead of `result = 1` for factorial init | 1 | Gives 0 instead of 3628800 |
| Used `factorial(10)` | 1 | -0.5 (correct answer, wrong method) |
| Loop `for k = 0:10` (multiplies by 0) | 1 | Gives 0 instead of 3628800 |
| Used `for` instead of `while` | 2 | -0.5 (correct answer, wrong construct) |
| Off-by-one: prints n=22 | 2 | Wrong answer; check loop termination logic |
| Used `i*j` instead of `i+j` | 3 | Wrong matrix entirely |
| No pre-allocation in Exercise 3 | 3 | -0.5 per rubric criterion 6 |
| No pre-allocation in Exercise 4 | 4 | -0.5 per rubric criterion 6 |
| F(1)=0 instead of F(1)=1 | 4 | Sequence starts wrong; still gets 144 as first > 100 |
| Loop starts at i=2 in Fibonacci (should start at i=3) | 4 | Overwrites F(2) with F(1)+F(0)=error |
| First Fibonacci > 100 found as 89 | 4 | 89 < 100; check comparison `F(i) > 100` not `>=` |

---

## Pre-allocation Performance Note

Students who completed Task 5 should understand that:
- Exercise 3 requires pre-allocation: `M = zeros(5, 5)` — without it, nested loop grows the matrix dynamically
- Exercise 4 requires pre-allocation: `F = zeros(1, 20)` — without it, the Fibonacci vector grows dynamically

For a 5×5 matrix or a 20-element vector the performance difference is negligible, but the habit matters. For a 1000×1000 matrix or a 10000-element sequence, pre-allocation provides substantial speedup.

---

## Grading Checklist

- [ ] File is named `exercises.m` and runs with `run exercises.m`
- [ ] No halting errors
- [ ] Exercise 1: outputs `10! = 3628800`; uses explicit `for` loop with accumulator
- [ ] Exercise 1: does NOT call `factorial()` or `prod(1:n)`
- [ ] Exercise 2: outputs `n = 23, n^2 = 529`; uses `while` loop
- [ ] Exercise 3: 5×5 matrix with `M(i,j) = i+j`; pre-allocated with `zeros(5,5)`
- [ ] Exercise 3: output matches expected matrix exactly
- [ ] Exercise 4: all 20 Fibonacci numbers correct; vector pre-allocated
- [ ] Exercise 4: `144` identified as first Fibonacci > 100
- [ ] Code has at least one comment per exercise
- [ ] No hardcoded answers
