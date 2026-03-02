# Lab 06: Expected Output Files

This folder contains reference output for Lab 06 scripts.

## Files

| File | Description |
|---|---|
| `demo_output.txt` | Console output from running `starter_code/loops_demo.m` |
| `exercises_expected.txt` | Exact expected output from a correct `starter_code/exercises.m` |

## How to Use

1. Run `loops_demo.m` and compare your output to `demo_output.txt`.
2. Complete all four exercises in `exercises.m`.
3. Run `exercises.m` and compare your output line-by-line with `exercises_expected.txt`.

## Notes on Timing (Section 5)

The pre-allocation timing output (`X.XXXX seconds`) will differ on every machine and every run. The key result to verify is:
- Both methods produce identical results (`Results identical: 1`)
- The pre-allocated version is faster (speedup > 1)

The actual speedup ratio varies widely by platform and MATLAB version. Typical values range from 2x to 50x for n = 30000.

## Notes on Collatz (Section 6)

The Collatz sequence starting at 27 always produces exactly 111 steps and reaches a maximum of 9232. These are deterministic results — they should match exactly.

## Acceptable Differences

- Timing values in Section 5: differ by machine
- Random seed output in Section 2 (if using `rand`): fix seed with `rng(N)` for reproducibility
- Floating-point formatting: `%.4f` vs `%g` may give slightly different presentations; values should agree to 4+ significant figures
