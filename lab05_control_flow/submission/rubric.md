# Lab 05: Control Flow — Grading Rubric

**Total Points: 10**

---

## Rubric Table

| # | Criterion | Points | Description |
|---|---|---|---|
| 1 | Script runs without errors | 1 | `exercises.m` executes completely without halting errors |
| 2 | Exercise 1: Sign and Parity | 3 | All four values correctly classified for both sign and parity |
| 3 | Exercise 2: BMI Calculator | 3 | Correct BMI computed and correct category assigned and printed |
| 4 | Exercise 3: Month Names | 2 | All valid months print correct full name; invalid month handled by `otherwise` |
| 5 | Code quality | 1 | Uses correct constructs (`if/elseif` for ranges, `switch` for Ex. 3); comments present |

---

## Per-Exercise Grading Notes

### Exercise 1: Sign and Parity Classifier (3 points)

This exercise tests both `if/elseif/else` for sign classification and a nested or sequential `if/else` for parity.

**Full credit (3/3):**
- Iterates over `[-3, 0, 4, 7]` using a `for` loop
- Sign determined with three branches: `n > 0` positive, `n < 0` negative, zero is its own case
- Parity determined using `mod(n, 2) == 0` for even, otherwise odd
- Zero is correctly classified as `zero` (not positive or negative) AND `even`
- Each iteration prints exactly one line matching the format shown

**Expected output:**
```
-3 is negative and odd
 0 is zero and even
 4 is positive and even
 7 is positive and odd
```

**Partial credit (2/3):**
- Sign correct but parity wrong (e.g., zero classified as odd)
- Correct output for 3 of 4 values
- Correct logic but formatting wrong (e.g., different spacing, capitalized words)

**Partial credit (1/3):**
- Only sign or only parity implemented
- Loop structure present but output lines missing

**No credit (0/3):**
- Values hardcoded without conditional logic
- Script errors in this section that prevent execution

---

### Exercise 2: BMI Calculator (3 points)

**The computation:**
```
BMI = 70 / (1.75)^2 = 70 / 3.0625 = 22.857...
```
With `%.2f` formatting: `22.86`

Classification boundaries (note: uses `<=` for lower bound of each range):
- < 18.5: Underweight
- 18.5 to < 25: Normal weight
- 25 to < 30: Overweight
- >= 30: Obese

**Full credit (3/3):**
- Correct formula: `bmi = weight_kg / height_m^2`
- Four-branch classification using `if/elseif/else`
- Prints `BMI = 22.86 -> Normal weight` exactly (or with acceptable floating-point rounding)

**Partial credit (2/3):**
- Correct BMI value but wrong classification (e.g., boundary error — used `<` instead of `<=`)
- Correct classification but output format differs slightly

**Partial credit (1/3):**
- BMI formula wrong (e.g., missing the square on height)
- Only one or two classification branches implemented

**No credit (0/3):**
- BMI hardcoded
- Classification uses wrong variable
- No `fprintf` output

**Common mistakes:**
- Using `height_m * 2` instead of `height_m^2` or `height_m.^2`
- Using strict `<` for lower bounds, causing boundary values to fall into the wrong category
- Printing `22.857` or `22.8571` instead of `22.86` (must use `%.2f`)

---

### Exercise 3: Month Number to Name (2 points)

**Full credit (2/2):**
- Uses `switch` statement (not `if/elseif`)
- All 12 month numbers mapped to correct full English names
- `otherwise` clause handles invalid values
- Prints `"Invalid month: 15"` for out-of-range input
- Test values `[1, 7, 12, 15]` produce: January, July, December, Invalid month: 15

**Expected output:**
```
1 -> January
7 -> July
12 -> December
Invalid month: 15
```

**Partial credit (1/2):**
- Uses `if/elseif` instead of `switch` — deduct 0.5 (instruction specified `switch`)
- Correct for 3 of 4 test values
- Correct logic but wrong format (e.g., prints the number without `" -> "`)
- `otherwise` clause missing (15 produces no output instead of error message)

**No credit (0/2):**
- Hardcoded month names for specific values without switch/if logic
- Entire section errors

**Note to graders:** Check that the student used `switch` per the exercise instructions. Using `if/elseif` is functionally equivalent but does not demonstrate the required skill.

---

### Code Quality (1 point)

**Full credit (1/1):**
- Loop in Exercise 1 uses `for n = test_values` idiom (not indexed)
- Variables named meaningfully (`sign_label`, `parity_label`, or similar)
- At least one comment per exercise explaining the approach
- No unnecessary dead code

**Partial credit (0.5/1):**
- Only one or two exercises have comments
- Minor style issues but code is readable

**No credit (0/1):**
- No comments at all
- Unreadable dense code with no structure

---

## Common Mistakes Summary

| Mistake | Exercise | Impact | Notes |
|---|---|---|---|
| `0` classified as `positive` | 1 | -0.5 | Zero is neither positive nor negative |
| `0` classified as `odd` | 1 | -0.5 | `mod(0,2) == 0`, so zero is even |
| `height_m * 2` instead of `height_m^2` | 2 | -1 | Wrong formula gives BMI ≈ 20 instead of 22.86 |
| Off-by-one at BMI boundary | 2 | -0.5 | E.g., BMI = 25 classified as Normal instead of Overweight |
| Wrong decimal format | 2 | -0.5 | Must be `%.2f` to get `22.86` |
| Used `if/elseif` instead of `switch` | 3 | -0.5 | Exercise specifically requires `switch` |
| Missing `otherwise` clause | 3 | -0.5 | Month 15 must print `Invalid month: 15` |
| Month names abbreviated (Jan, Jul) | 3 | -0.5 | Must be full names (January, July) |

---

## Grading Checklist

- [ ] File is named `exercises.m` and runs with `run exercises.m`
- [ ] No halting errors in the script
- [ ] Exercise 1: all four values in `[-3, 0, 4, 7]` produce correct output
- [ ] Exercise 1: zero is classified as `zero` (sign) and `even` (parity)
- [ ] Exercise 2: BMI formula uses `height_m^2` (not `height_m * 2`)
- [ ] Exercise 2: output is `BMI = 22.86 -> Normal weight`
- [ ] Exercise 3: uses `switch` statement
- [ ] Exercise 3: all 12 months supported in switch cases
- [ ] Exercise 3: `otherwise` clause handles invalid month 15
- [ ] Code has meaningful variable names and at least one comment per exercise
