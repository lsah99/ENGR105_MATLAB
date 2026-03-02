# Lab 05: Expected Output Files

This folder contains the reference output for Lab 05 scripts.

## Files

| File | Description |
|---|---|
| `demo_output.txt` | Complete console output from running `starter_code/control_flow_demo.m` |
| `exercises_expected.txt` | Exact expected output from a correct `starter_code/exercises.m` solution |

## How to Use

1. Run `control_flow_demo.m` and compare your console output to `demo_output.txt`.
2. Complete all three exercises in `exercises.m`.
3. Run `exercises.m` and compare each line of output against `exercises_expected.txt`.

## Notes

- String comparisons in `switch` are case-sensitive in MATLAB. `'January'` and `'january'` are different.
- Exercise 1 output alignment: the number is right-aligned in a field so `-3` and ` 0` and ` 4` and ` 7` line up. You may use `%2d` or just `%d` — slight formatting differences are acceptable.
- Exercise 2: the BMI of 22.857... rounds to `22.86` with `%.2f`. Confirm your `fprintf` uses `%.2f`.
- Exercise 3: month names must be spelled out completely (e.g., `January`, not `Jan`).
