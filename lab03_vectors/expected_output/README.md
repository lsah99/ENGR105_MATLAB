# Expected Output — Lab 03: Vectors

These files show what you should see when you run the demo script and exercises correctly.

| File | Source |
|------|--------|
| `demo_output.txt` | Full output of `vectors_demo.m` |
| `exercises_expected.txt` | Expected output of completed `exercises.m` |

## Notes

- Floating-point display may vary slightly depending on MATLAB version and display settings. The default display for `disp` on a double vector shows 4 significant digits for values less than 10 and shifts format for larger values.
- The `a .^ b` line in Section 4 produces large numbers; if your MATLAB uses scientific notation instead of integer display, that is acceptable.
- For Exercise 2, `sin(360 * pi/180)` theoretically equals 0, but floating-point arithmetic gives a value very close to zero (approximately -2.4e-16). Using `round(..., 4)` should give `-0.0000`. Either `0.0000` or `-0.0000` is acceptable.
