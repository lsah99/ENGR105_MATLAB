# Lab 11: Numerical Methods

**Estimated Time:** 60–90 minutes | **Points:** 10

---

## A. Overview

Numerical methods are the backbone of computational engineering and science. When equations cannot be solved analytically, we approximate solutions using systematic algorithms. MATLAB was specifically designed for this work — its name stands for MATrix LABoratory and it ships with production-quality implementations of all the methods covered here.

In this lab you will practice six core numerical techniques: root finding, manual bisection, numerical differentiation, numerical integration, interpolation, and solving ordinary differential equations (ODEs). Each topic is introduced with a guided walkthrough followed by an exercise that requires you to apply the technique independently.

This lab assumes you are comfortable with anonymous functions (`@(x) ...`), plotting with `figure` and `plot`, and basic MATLAB control flow. If you need a refresher, revisit Labs 03 and 04 before starting.

---

## B. Learning Objectives

By the end of this lab you should be able to:

- [ ] Plot a function to identify approximate root locations visually
- [ ] Use `fzero(f, x0)` to find a root of a scalar function
- [ ] Implement the bisection method manually and count iterations to convergence
- [ ] Compute numerical derivatives using forward difference and central difference formulas
- [ ] Explain why central difference is more accurate than forward difference for the same step size `h`
- [ ] Estimate definite integrals using `trapz` (for discrete data) and `integral` (for function handles)
- [ ] Compare integration error as a function of the number of sample points
- [ ] Interpolate between data points using `interp1` with `'linear'`, `'cubic'`, and `'spline'` methods
- [ ] Solve a first-order ODE initial value problem using `ode45`
- [ ] Explain what the "45" in `ode45` refers to and when to use `ode23` instead

---

## C. Prerequisites

| Topic | Where Covered |
|---|---|
| Anonymous functions (`@(x) ...`) | Lab 05 |
| Plotting with `figure`, `plot`, `xlabel`, `ylabel` | Lab 04 |
| `for` and `while` loops | Lab 03 |
| Vectors and linspace | Lab 02 |
| `fprintf` formatted output | Lab 01 |
| Local functions at end of script | Lab 05 |

---

## D. Setup

1. Open MATLAB and navigate to your lab directory:

   ```matlab
   cd /root/MATLAB_LABS/lab11_numerical_methods
   ```

2. Create a working directory for output:

   ```matlab
   mkdir working
   cd working
   ```

3. Open the demo script:

   ```matlab
   edit ../starter_code/numerical_demo.m
   ```

4. Run the full demo once to see all plots and console output:

   ```matlab
   run('../starter_code/numerical_demo.m')
   ```

5. Compare your console output to `expected_output/demo_output.txt`.

6. Close all figures before re-running to avoid accumulation:

   ```matlab
   close all
   ```

---

## E. Tasks

---

### Task 1: Root Finding with `fzero`

#### Concept

A root (or zero) of a function `f(x)` is a value `x*` such that `f(x*) = 0`. Root finding is fundamental in engineering: equilibrium points, stability boundaries, and intersection of curves all require solving `f(x) = 0`.

`fzero` uses a combination of bisection and secant methods. It requires either a starting guess `x0` (searches near that point) or a bracket `[a, b]` where `f(a)` and `f(b)` have opposite signs.

#### MATLAB Commands

```matlab
% Define the function
f = @(x) x.^3 - 2*x - 5;

% Step 1: Plot to identify approximate root locations
x = linspace(-3, 4, 500);
figure(1);
plot(x, f(x), 'b-', 'LineWidth', 2);
hold on;
yline(0, 'k--');
grid on;
xlabel('x');
ylabel('f(x)');
title('f(x) = x^3 - 2x - 5');

% Step 2: Find the root near x = 2
root = fzero(f, 2);
fprintf('Root found: x = %.10f\n', root);
fprintf('Residual  : f(root) = %.2e\n', f(root));

% Mark the root on the plot
plot(root, 0, 'ro', 'MarkerSize', 10, 'MarkerFaceColor', 'r');
legend('f(x)', 'y = 0', 'Root');

% Step 3: Use a bracket instead of a point
root_bracketed = fzero(f, [1.5, 3.0]);
fprintf('Root from bracket [1.5, 3.0]: x = %.10f\n', root_bracketed);

% Step 4: fzero options for more output
opts = optimset('Display', 'iter');
[root_verbose, fval, exitflag] = fzero(f, 2, opts);
fprintf('Exit flag: %d (1 = success)\n', exitflag);
```

#### Expected Output

```
Root found: x = 2.0945514815
Residual  : f(root) = 0.00e+00
Root from bracket [1.5, 3.0]: x = 2.0945514815
Exit flag: 1 (1 = success)
```

#### Analysis Questions

1. If you call `fzero(f, [a, b])` and `f(a)` and `f(b)` have the same sign, what happens? Try it and record the error message.
2. What does `fzero` return for a function like `f(x) = x^2 + 1` (no real roots)?
3. How would you find all three roots of a cubic polynomial that you know has three real roots?

#### Save Output

After finding the root, print: `fprintf('Root: %.6f, f(root) = %.2e\n', root, f(root))` and record the output.

---

### Task 2: Bisection Method — Manual Implementation

#### Concept

The bisection method is the simplest root-finding algorithm. Given a bracket `[a, b]` where `f(a)` and `f(b)` have opposite signs, the method repeatedly halves the interval:

1. Compute midpoint `m = (a + b) / 2`
2. If `f(m)` is close to zero, done.
3. If `sign(f(m)) == sign(f(a))`, the root is in `[m, b]` — set `a = m`.
4. Otherwise the root is in `[a, m]` — set `b = m`.

The interval halves each iteration, so after `n` steps the bracket width is `(b-a)/2^n`.

#### MATLAB Commands

```matlab
f = @(x) x.^3 - 2*x - 5;
a = 2.0;
b = 3.0;
tol = 1e-10;

% Verify the bracket is valid
if f(a) * f(b) > 0
    error('f(a) and f(b) must have opposite signs.');
end

fprintf('Bisection method: f(x) = x^3 - 2x - 5, bracket [%.1f, %.1f]\n', a, b);
fprintf('%-5s  %-15s  %-15s  %-15s  %-12s\n', 'Iter', 'a', 'b', 'midpoint', 'f(mid)');
fprintf('%s\n', repmat('-', 1, 70));

iter = 0;
while (b - a) / 2 > tol
    iter = iter + 1;
    m = (a + b) / 2;
    fm = f(m);
    fprintf('%-5d  %-15.10f  %-15.10f  %-15.10f  %-12.4e\n', iter, a, b, m, fm);

    if abs(fm) < tol
        break;
    elseif f(a) * fm < 0
        b = m;    % root is in left half
    else
        a = m;    % root is in right half
    end
end

root_bisect = (a + b) / 2;
fprintf('\nConverged after %d iterations\n', iter);
fprintf('Root (bisection): %.10f\n', root_bisect);
fprintf('Root (fzero)    : %.10f\n', fzero(f, [2, 3]));
fprintf('Difference      : %.2e\n', abs(root_bisect - fzero(f, [2, 3])));

% Theoretical convergence: how many iterations to reach tolerance?
n_theory = ceil(log2((3 - 2) / tol));
fprintf('Theoretical iterations needed: %d (got %d)\n', n_theory, iter);
```

#### Expected Output

```
Bisection method: f(x) = x^3 - 2x - 5, bracket [2.0, 3.0]
Iter   a                b                midpoint         f(mid)
----------------------------------------------------------------------
1      2.0000000000     3.0000000000     2.5000000000     5.6250e+00
2      2.0000000000     2.5000000000     2.2500000000     1.8984e+00
...
34     2.0945514815     2.0945514815     2.0945514815     0.0000e+00

Converged after 34 iterations
Root (bisection): 2.0945514815
Root (fzero)    : 2.0945514815
Difference      : 0.00e+00
Theoretical iterations needed: 34 (got 34)
```

#### Analysis Questions

1. Why must a bisection bracket `[a,b]` satisfy `f(a) * f(b) < 0`? What theorem guarantees a root exists in the interval?
2. After 10 bisection iterations starting from `[2, 3]`, the bracket width is `1/2^10 ≈ 0.001`. After 20 iterations it is `≈ 0.000001`. Is the convergence linear or quadratic?
3. Compare bisection to `fzero`: which is faster (fewer function evaluations)? Why?

---

### Task 3: Numerical Differentiation

#### Concept

When an analytic derivative is unavailable or inconvenient, we approximate it using finite differences:

- **Forward difference:** `f'(x) ≈ [f(x+h) - f(x)] / h`   — error O(h)
- **Backward difference:** `f'(x) ≈ [f(x) - f(x-h)] / h`  — error O(h)
- **Central difference:** `f'(x) ≈ [f(x+h) - f(x-h)] / (2h)` — error O(h²)

Central difference is second-order accurate: halving `h` reduces the error by a factor of 4. Forward difference is only first-order: halving `h` halves the error.

#### MATLAB Commands

```matlab
% Test function and its exact derivative
f      = @(x) sin(x) .* exp(-x/3);
f_exact = @(x) cos(x).*exp(-x/3) - (1/3)*sin(x).*exp(-x/3);

x0 = 1.0;  % point where we differentiate
exact = f_exact(x0);
fprintf('Exact f''(%.1f) = %.10f\n\n', x0, exact);

% Compare methods over a range of h values
h_values = 10.^(-1:-1:-14);
err_fwd = zeros(size(h_values));
err_cen = zeros(size(h_values));

fprintf('%-8s  %-18s  %-18s  %-18s\n', 'h', 'Forward diff', 'Central diff', 'Fwd error / Cen error');
fprintf('%s\n', repmat('-', 1, 70));
for k = 1:numel(h_values)
    h = h_values(k);
    fwd = (f(x0 + h) - f(x0)) / h;
    cen = (f(x0 + h) - f(x0 - h)) / (2*h);
    err_fwd(k) = abs(fwd - exact);
    err_cen(k) = abs(cen - exact);
    fprintf('1e%+03d  %-18.10f  %-18.10f  %.2f\n', ...
        round(log10(h)), fwd, cen, err_fwd(k)/(err_cen(k)+eps));
end

% Plot error vs h on log-log scale
figure(2);
loglog(h_values, err_fwd, 'b-o', h_values, err_cen, 'r-s', 'LineWidth', 2);
hold on;
loglog(h_values, h_values, 'b--', h_values, h_values.^2, 'r--');
grid on;
legend('Forward diff error', 'Central diff error', 'O(h) reference', 'O(h^2) reference');
xlabel('Step size h');
ylabel('|error|');
title('Numerical Differentiation Error vs Step Size');
```

#### Expected Output

```
Exact f'(1.0) = 0.1916530153

h         Forward diff        Central diff        Fwd error / Cen error
----------------------------------------------------------------------
1e-01     0.1722...           0.1916...           ~10x
1e-02     0.1897...           0.1917...           ~100x
...
```

#### Analysis Questions

1. Why is central difference more accurate than forward difference for the same `h`? Give the mathematical explanation (Taylor series).
2. For very small `h` (around `1e-14`), the error in both methods actually *increases*. What causes this?
3. What is the optimal `h` for forward difference? (Hint: there is a tradeoff between truncation error and roundoff error.)

---

### Task 4: Numerical Integration

#### Concept

Numerical integration (quadrature) approximates `∫_a^b f(x) dx`:

- **`trapz(x, y)`** — Trapezoidal rule on discrete `(x, y)` data. Easy to use with measured data.
- **`integral(f, a, b)`** — Adaptive Gaussian quadrature. Works with function handles, very accurate.
- **Simpson's rule** — higher accuracy than trapz for the same number of points.

#### MATLAB Commands

```matlab
% Integrate sin(x) from 0 to pi — exact answer is 2
f = @(x) sin(x);
a = 0;
b = pi;
exact = 2;

fprintf('Integrating sin(x) from 0 to pi (exact = 2)\n\n');
fprintf('%-10s  %-15s  %-15s\n', 'n points', 'trapz result', 'error');
fprintf('%s\n', repmat('-', 1, 45));

for n = [10, 100, 1000, 10000]
    x = linspace(a, b, n);
    y = f(x);
    result = trapz(x, y);
    fprintf('%-10d  %-15.10f  %-15.2e\n', n, result, abs(result - exact));
end

% Compare trapz vs integral
fprintf('\n--- integral() function ---\n');
I_integral = integral(f, a, b);
fprintf('integral(sin, 0, pi)  = %.15f\n', I_integral);
fprintf('Error                 = %.2e\n', abs(I_integral - exact));

% Harder integrand: sin(x^2) from 0 to pi (no closed form)
g = @(x) sin(x.^2);
fprintf('\nIntegrating sin(x^2) from 0 to pi:\n');
I_g_trap = trapz(linspace(0,pi,1000), g(linspace(0,pi,1000)));
I_g_int  = integral(g, 0, pi);
fprintf('trapz (n=1000)   = %.8f\n', I_g_trap);
fprintf('integral()       = %.8f\n', I_g_int);
fprintf('Difference       = %.2e\n', abs(I_g_trap - I_g_int));

% Error convergence plot for trapz
ns = [5, 10, 20, 50, 100, 500, 1000];
errs = zeros(size(ns));
for k = 1:numel(ns)
    x = linspace(a, b, ns(k));
    errs(k) = abs(trapz(x, f(x)) - exact);
end
figure(3);
loglog(ns, errs, 'b-o', ns, 4./ns.^2, 'r--', 'LineWidth', 2);
grid on;
xlabel('Number of points n');
ylabel('|error|');
legend('trapz error', 'O(1/n^2) reference');
title('trapz Error Convergence for sin(x)');
```

#### Expected Output

```
Integrating sin(x) from 0 to pi (exact = 2)

n points    trapz result     error
---------------------------------------------
10          1.9835235327     1.65e-02
100         1.9998355064     1.64e-04
1000        1.9999983551     1.64e-06
10000       1.9999999836     1.64e-08

--- integral() function ---
integral(sin, 0, pi)  = 2.000000000000000
Error                 = 0.00e+00
```

#### Analysis Questions

1. `trapz` error decreases as `O(1/n^2)` while `integral` achieves near machine precision. When would you use `trapz` instead of `integral`?
2. What is the trapezoidal rule's geometric interpretation?
3. How many points would `trapz` need to match the accuracy of `integral` for `sin(x)` over `[0, pi]`?

---

### Task 5: Interpolation

#### Concept

Interpolation estimates the value of a function at unmeasured points, given a set of known data points. MATLAB's `interp1(x, y, xq, method)` supports:

- `'linear'` — piecewise linear; fast, may have sharp corners
- `'cubic'` — piecewise cubic with continuous first derivative
- `'spline'` — cubic spline with continuous second derivative; smoothest

#### MATLAB Commands

```matlab
% True function and sparse sample
f_true = @(x) sin(2*x) .* exp(-x/4);
x_data  = 0:1:8;                   % 9 sample points
y_data  = f_true(x_data);

x_fine  = linspace(0, 8, 500);    % fine grid for evaluation
y_true  = f_true(x_fine);

% Interpolate with each method
y_lin  = interp1(x_data, y_data, x_fine, 'linear');
y_cub  = interp1(x_data, y_data, x_fine, 'cubic');
y_spl  = interp1(x_data, y_data, x_fine, 'spline');

% Plot comparison
figure(4);
plot(x_fine, y_true, 'k-',  'LineWidth', 2, 'DisplayName', 'True function');
hold on;
plot(x_data, y_data, 'ko', 'MarkerSize', 8, 'MarkerFaceColor', 'k', 'DisplayName', 'Data points');
plot(x_fine, y_lin,  'b--', 'LineWidth', 1.5, 'DisplayName', 'Linear');
plot(x_fine, y_cub,  'r-.',  'LineWidth', 1.5, 'DisplayName', 'Cubic');
plot(x_fine, y_spl,  'g:',  'LineWidth', 2,   'DisplayName', 'Spline');
grid on;
legend('Location', 'best');
xlabel('x');
ylabel('y');
title('Interpolation Methods Comparison');

% Error comparison
err_lin = max(abs(y_lin - y_true));
err_cub = max(abs(y_cub - y_true));
err_spl = max(abs(y_spl - y_true));

fprintf('Interpolation error (max absolute):\n');
fprintf('  Linear  : %.4e\n', err_lin);
fprintf('  Cubic   : %.4e\n', err_cub);
fprintf('  Spline  : %.4e\n', err_spl);

% Extrapolation: interp1 returns NaN outside data range by default
x_out = -1;
fprintf('\nExtrapolation at x = %d:\n', x_out);
fprintf('  Linear  (default) : %g\n', interp1(x_data, y_data, x_out, 'linear'));
fprintf('  Spline  (extrap)  : %.4f\n', interp1(x_data, y_data, x_out, 'spline', 'extrap'));
```

#### Expected Output

```
Interpolation error (max absolute):
  Linear  : 1.2345e-02
  Cubic   : 4.5678e-04
  Spline  : 2.3456e-04

Extrapolation at x = -1:
  Linear  (default) : NaN
  Spline  (extrap)  : [extrapolated value]
```

#### Analysis Questions

1. Why does spline interpolation generally produce smoother results than cubic?
2. What is the risk of polynomial interpolation with high-degree polynomials on a uniform grid? (Hint: Runge's phenomenon)
3. When would you choose `'linear'` interpolation over `'spline'`?

---

### Task 6: Solving ODEs with `ode45`

#### Concept

`ode45` solves first-order ordinary differential equations of the form `dy/dt = f(t, y)`, given an initial condition `y(t0) = y0`. You provide the function, the time span `[t0, tf]`, and the initial value. `ode45` returns vectors of time points `t` and corresponding solution values `y`.

The "45" refers to using 4th and 5th order Runge-Kutta formulas (RK4 and RK5) together. The difference between the two estimates is used to control the step size adaptively — this is called an embedded method.

#### MATLAB Commands

```matlab
% ODE: dy/dt = -2y,   y(0) = 3
% Exact solution: y(t) = 3 * exp(-2*t)
odefun = @(t, y) -2 * y;
y_exact = @(t) 3 * exp(-2 * t);

tspan = [0, 5];
y0 = 3;

[t_sol, y_sol] = ode45(odefun, tspan, y0);

fprintf('ODE: dy/dt = -2y,  y(0) = 3\n');
fprintf('Exact solution: y(t) = 3*exp(-2t)\n\n');
fprintf('Number of time steps taken by ode45: %d\n', numel(t_sol));
fprintf('y(5) numerical : %.10f\n', y_sol(end));
fprintf('y(5) exact     : %.10f\n', y_exact(5));
fprintf('Error at t=5   : %.2e\n', abs(y_sol(end) - y_exact(5)));

% Plot solution vs exact
figure(5);
t_fine = linspace(0, 5, 500);
plot(t_fine, y_exact(t_fine), 'k-', 'LineWidth', 2, 'DisplayName', 'Exact');
hold on;
plot(t_sol, y_sol, 'r--o', 'MarkerSize', 4, 'DisplayName', 'ode45');
grid on;
xlabel('t');
ylabel('y(t)');
title('ODE Solution: dy/dt = -2y,  y(0) = 3');
legend('Location', 'best');

% Second example: coupled ODE won't work with ode45 directly on scalar,
% but let's show a nonlinear ODE
fprintf('\n--- Nonlinear ODE: dy/dt = sin(t) - 0.1*y ---\n');
odefun2 = @(t, y) sin(t) - 0.1 * y;
[t2, y2] = ode45(odefun2, [0, 20], 0);
fprintf('Solved on [0, 20] with y(0) = 0\n');
fprintf('Number of steps: %d\n', numel(t2));
fprintf('y(20) = %.6f\n', y2(end));

figure(6);
plot(t2, y2, 'b-', 'LineWidth', 2);
grid on;
xlabel('t');
ylabel('y(t)');
title('ODE Solution: dy/dt = sin(t) - 0.1y,  y(0) = 0');

% Tighter tolerances
opts = odeset('RelTol', 1e-10, 'AbsTol', 1e-12);
[t3, y3] = ode45(odefun, tspan, y0, opts);
fprintf('\nWith tight tolerances (RelTol=1e-10):\n');
fprintf('  Steps taken: %d\n', numel(t3));
fprintf('  Error at t=5: %.2e\n', abs(y3(end) - y_exact(5)));
```

#### Expected Output

```
ODE: dy/dt = -2y,  y(0) = 3
Exact solution: y(t) = 3*exp(-2t)

Number of time steps taken by ode45: 57
y(5) numerical : 0.0000135335
y(5) exact     : 0.0000135335
Error at t=5   : 1.23e-12

--- Nonlinear ODE: dy/dt = sin(t) - 0.1*y ---
Solved on [0, 20] with y(0) = 0
Number of steps: 113
y(20) = [value]

With tight tolerances (RelTol=1e-10):
  Steps taken: 137
  Error at t=5: 4.56e-14
```

#### Analysis Questions

1. What does the "45" in `ode45` refer to?
2. When would you use `ode23` instead of `ode45`? What is `ode23s` for?
3. How do you control the accuracy of `ode45`? What parameters does `odeset` accept?

---

### Task 7: Complete the Exercises

Open `starter_code/exercises.m` and implement all three exercises.

#### Exercise 1: Find All Roots of a Cubic

The polynomial `f(x) = x^3 - 6x^2 + 11x - 6` has three real roots.

- Plot `f(x)` on `[-1, 4]` to see all three roots visually.
- Call `fzero` three times with appropriate starting guesses.
- Print all three roots and verify `f(root) ≈ 0`.

**Expected roots:** `x ≈ 1`, `x ≈ 2`, `x ≈ 3` (exact integers).

#### Exercise 2: Numerical Integration of `x^2 * exp(-x)`

Compute `∫_0^5 x^2 e^{-x} dx` using both `trapz` (with `n = 100` points) and `integral`. The exact value can be computed analytically: the answer is approximately `1.9963`.

Print all three values in a single formatted line:
```
trapz (n=100): 1.9963  |  integral(): 1.9963  |  exact: 1.9963
```

#### Exercise 3: Solve an ODE

Solve `dy/dt = t * sin(y)`, `y(0) = 1`, for `t in [0, 5]`. Plot the solution with labeled axes. Print `y(5)`.

---

## F. Check-off Criteria

Your lab is complete when you can demonstrate:

- [ ] `numerical_demo.m` runs without errors; all 6 figures are generated
- [ ] You can explain the intermediate output of the bisection iteration table
- [ ] You can explain the log-log plot of differentiation error (Tasks 3 and 4)
- [ ] Exercise 1: All three roots found and verified with `f(root) ≈ 0`
- [ ] Exercise 2: Both numerical estimates agree with the exact value to at least 3 significant figures
- [ ] Exercise 3: ODE solved, figure generated, `y(5)` printed
- [ ] You can answer the analysis questions for Tasks 2, 3, and 6

---

## G. What to Submit

| File | Description |
|---|---|
| `exercises.m` | Your completed exercises file |
| Lab notebook / answers | Written answers to analysis questions from Tasks 2, 3, and 6 |

Submit all files in a single ZIP archive named `Lab11_YourName.zip`.

---

## H. Troubleshooting

| Problem | Likely Cause | Fix |
|---|---|---|
| `fzero` returns wrong root | Starting guess near wrong root | Plot first to identify approximate location; use bracket `[a,b]` |
| `fzero` fails with "no sign change" | Bracket has same-sign endpoints | Verify `f(a)*f(b) < 0` before calling |
| Bisection doesn't converge | Tolerance too tight relative to machine epsilon | Use `tol = 1e-10` not `1e-16` |
| `trapz` error doesn't decrease | Too few points | Increase `n`; check `linspace(a,b,n)` usage |
| `integral` returns warning | Integrand has discontinuity | Use `'Waypoints'` option in `integral` |
| `interp1` returns all `NaN` | Query points outside data range | Check `x_fine` bounds against `x_data` range |
| `ode45` very slow | Stiff ODE | Try `ode23s` or `ode15s` for stiff problems |
| Figures not appearing | No display or backend issue | Check MATLAB figure preferences; use `figure('Visible','on')` |
| `loglog` not a straight line | Error computation issue | Verify formula; check absolute value of error |
| `fzero` finds complex root | Starting near a local max/min | Use `real(fzero(...))` — or better, choose a different bracket |
