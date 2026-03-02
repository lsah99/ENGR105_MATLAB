# Expected Output — Lab 07: Functions

This folder contains the reference output for both MATLAB scripts in
`starter_code/`. Compare your output against these files before submitting.

## Files in This Folder

| File | Source Script | Description |
|------|--------------|-------------|
| `demo_output.txt` | `functions_demo.m` | Full console output of the demo run |
| `exercises_expected.txt` | `exercises.m` (completed) | What a correct implementation prints |

## How to Compare

### Method 1 — Visual Check

Run the script in MATLAB, then side-by-side compare the Command Window with the
`.txt` file.

### Method 2 — Diary File

```matlab
diary('my_output.txt')
run('functions_demo.m')
diary off
```

Then open both `my_output.txt` and `demo_output.txt` in the MATLAB Editor and
use **Tools → Compare Files** (or `visdiff('demo_output.txt','my_output.txt')`).

### Method 3 — Terminal diff (Linux/Mac)

```bash
diff demo_output.txt my_output.txt
```

A silent diff (no output) means the files are identical.

## Notes on Floating-Point Output

The `%.4f` format specifier is used throughout, so you should see exactly 4
decimal places for floating-point values (e.g., `78.5398`). If your system
shows `78.53982` it is likely a format specifier mismatch — check that you are
using `%.4f` in your `fprintf` calls.

## Notes on Exercises Output

`exercises_expected.txt` shows the output of a **fully correct** implementation
of all four exercise functions. If your output differs:

1. Read the error message carefully — MATLAB usually points to the exact line.
2. Check that your function name matches exactly (case-sensitive):
   `rectanglePerimeter`, `gradeToGPA`, `isPalindrome`, `sumDigits`.
3. Verify that you filled in the function body *below* the `% YOUR CODE HERE:`
   comment and *before* the closing `end`.
4. Run each function individually in the Command Window to isolate the problem:
   ```matlab
   rectanglePerimeter(6, 4)   % should print ans = 20
   gradeToGPA('A')            % should print ans = 4
   ```

## Grading

Your submitted output must match the expected output character-for-character
(excluding any trailing whitespace differences). The grader will use an
automated diff for the exercise output.
