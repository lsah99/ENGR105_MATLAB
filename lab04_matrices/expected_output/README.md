# Lab 04: Expected Output Files

This folder contains the reference output that students should match when running the Lab 04 scripts.

## Files

| File | Description |
|---|---|
| `demo_output.txt` | Complete console output produced by running `starter_code/matrices_demo.m` |
| `exercises_expected.txt` | Exact console output expected from a correct `starter_code/exercises.m` solution |

## How to Use These Files

1. Run `matrices_demo.m` and compare your console output line-by-line with `demo_output.txt`.
2. Complete all three exercises in `exercises.m`.
3. Run `exercises.m` and compare your output with `exercises_expected.txt`.
4. Minor floating-point differences in the last digit are acceptable (e.g., `1.0000` vs `1.0001`).

## Notes on Random Values

Sections of `matrices_demo.m` that use `rand()` or `randn()` will produce different values each run unless you set the random seed with `rng(42)` (already included in the demo script). The expected output in `demo_output.txt` was generated with `rng(42)`.

## Acceptable Tolerances

- Integer results (determinants, trace, rank, magic sums): must match exactly.
- Floating-point results: must match to at least 4 significant figures.
- Residuals from linear system solutions: must be on the order of `1e-14` or smaller (essentially machine zero).
- The `A * inv(A)` identity check: off-diagonal elements may appear as very small numbers like `2.7756e-17`; these should be treated as zero.
