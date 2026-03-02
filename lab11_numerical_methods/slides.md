---
marp: true
theme: default
paginate: true
backgroundColor: #ffffff
---

# Week 11: Numerical Methods

**MATLAB Introductory Labs — Lab 11**

Topics: Root finding, bisection method, numerical differentiation,
numerical integration, interpolation, ODE solving

---

## Agenda

1. Why numerical methods?
2. Root finding — what is it?
3. `fzero` — MATLAB's built-in root finder
4. Bisection method — manual implementation
5. Why bisection works (Intermediate Value Theorem)
6. Numerical differentiation — forward and central difference
7. Accuracy of finite difference formulas
8. Numerical integration — `trapz`
9. Numerical integration — `integral()`
10. Interpolation — estimating between known points
11. Interpolation methods compared
12. ODE solving with `ode45`
13. What `ode45` returns and how to control tolerances
14. Common mistakes
15. Quick reference
16. Exercises and key takeaways

---

## Why Numerical Methods?

Most real-world equations have **no closed-form solution**.

**Examples:**
- When does a satellite re-enter the atmosphere? (Solve drag ODE)
- Where do supply and demand curves intersect? (Find root of difference)
- What is the area under a measured signal? (Integrate sampled data)
- What temperature distribution satisfies heat flow? (Solve PDE numerically)

**The approach:**
1. Define the problem mathematically (function, ODE, integral, …)
2. Choose an algorithm
3. Set a tolerance — how accurate do you need the answer?
4. Let the computer iterate until the tolerance is met

MATLAB provides high-quality built-in solvers. You rarely need to code the algorithms from scratch — but understanding them helps you use them correctly.

---

## Root Finding — What Is It?

**Goal:** find the value x where f(x) = 0.

**Physical interpretations:**
- f(x) = height of a projectile → root = when it hits the ground
- f(x) = supply(x) − demand(x) → root = equilibrium price
- f(x) = residual stress in a beam → root = stable configuration

```matlab
% Visualise before you solve:
f = @(x) x.^3 - 2*x - 5;

x = linspace(-3, 4, 300);
figure
plot(x, f(x), 'b-', 'LineWidth', 2)
yline(0, 'k--')
xlabel('x'); ylabel('f(x)')
title('f(x) = x^3 - 2x - 5')
grid on
% Look at the plot — there is a root near x = 2
```

Always plot f(x) first to count roots and get rough starting estimates.

---

## fzero — MATLAB's Root Finder

`fzero` finds a root of a scalar function near a given starting point.

```matlab
f = @(x) x^3 - 2*x - 5;

% Syntax: fzero(function, starting_point_or_bracket)
root = fzero(f, 2);       % search near x = 2

fprintf('Root:     x = %.6f\n', root)     % 2.094551
fprintf('Residual: f = %.2e\n', f(root))  % ~ 0 (very small)

% You can also supply a bracket [a, b]:
root2 = fzero(f, [1, 3]);  % f(1)<0, f(3)>0  → bracket valid
fprintf('Root (bracket): %.6f\n', root2)

% fzero with options:
opts  = optimset('TolX', 1e-12, 'Display', 'iter');
root3 = fzero(f, 2, opts);
```

`fzero` uses a combination of bisection, secant, and inverse quadratic interpolation — it is fast and robust.

---

## Bisection Method — Manual Implementation

The bisection method is simple, robust, and easy to understand.

```matlab
f   = @(x) x^3 - 2*x - 5;
a   = 1;      % f(a) < 0
b   = 3;      % f(b) > 0
tol = 1e-6;   % stop when interval width < tol

iter = 0;
while (b - a) / 2 > tol
    iter = iter + 1;
    mid = (a + b) / 2;

    if f(mid) == 0
        break          % exact root (rare)
    elseif f(a) * f(mid) < 0
        b = mid;       % root is in [a, mid]
    else
        a = mid;       % root is in [mid, b]
    end
end

root = (a + b) / 2;
fprintf('Root: %.8f  (found in %d iterations)\n', root, iter)
```

---

## Why Bisection Works

**Intermediate Value Theorem (IVT):**
If f is continuous on [a, b] and f(a) and f(b) have opposite signs,
then there exists at least one root in (a, b).

```
 f(a) > 0 ──┐
             │   root somewhere here
 f(b) < 0 ──┘
```

Each iteration **halves the interval** containing the root.

**Convergence rate:**
- After n iterations, the error is at most (b − a) / 2ⁿ
- To achieve tolerance ε, need n ≥ log₂((b − a) / ε) iterations
- Example: a=1, b=3, ε=1e-6 → n ≥ log₂(2/1e-6) ≈ 21 iterations

**Limitations:**
- Requires a valid bracket (opposite signs at endpoints)
- Finds only one root per bracket
- Slower than Newton's method for smooth functions

---

## Numerical Differentiation

Approximate f'(x) without an analytic formula, using finite differences.

```matlab
f  = @(x) sin(x);
x0 = pi / 4;
h  = 1e-5;

% Forward difference:  f'(x) ≈ [f(x+h) - f(x)] / h    O(h) error
fwd = (f(x0 + h) - f(x0)) / h;

% Backward difference: f'(x) ≈ [f(x) - f(x-h)] / h    O(h) error
bwd = (f(x0) - f(x0 - h)) / h;

% Central difference:  f'(x) ≈ [f(x+h) - f(x-h)] / 2h  O(h²) error
cen = (f(x0 + h) - f(x0 - h)) / (2 * h);

exact = cos(pi/4);   % 0.70710678118655

fprintf('Forward:  %.10f  error = %.2e\n', fwd, abs(fwd - exact))
fprintf('Backward: %.10f  error = %.2e\n', bwd, abs(bwd - exact))
fprintf('Central:  %.10f  error = %.2e\n', cen, abs(cen - exact))
```

---

## Central vs Forward Difference — Accuracy

The central difference formula is **second-order accurate**: error ∝ h².
The forward/backward formulas are first-order accurate: error ∝ h.

| h | Forward error | Central error |
|---|--------------|---------------|
| 1e-1 | 4.1e-2 | 8.3e-4 |
| 1e-3 | 4.2e-4 | 8.3e-8 |
| 1e-5 | 4.2e-6 | 8.3e-12 |
| 1e-8 | 6.1e-9 | 3.4e-9 |
| 1e-12 | 8.9e-5 | 8.9e-5 |

**Observation:** Very small h causes roundoff error to dominate.
Optimal h is roughly 1e-5 to 1e-8 for most double-precision calculations.

```matlab
% Second derivative (central difference):
f2 = @(x) exp(x);
h  = 1e-5;
x0 = 1.0;
d2 = (f2(x0+h) - 2*f2(x0) + f2(x0-h)) / h^2;
fprintf('f''(1) approx = %.8f, exact = %.8f\n', d2, exp(1))
```

---

## Numerical Integration — trapz

`trapz` applies the **trapezoidal rule** to sampled (x, y) data.

```matlab
x = linspace(0, pi, 1000);   % 1000 equally-spaced points
y = sin(x);

result = trapz(x, y);         % trapezoidal rule
fprintf('trapz  result: %.10f\n', result)  % ≈ 2.0
fprintf('Exact  result: 2.00000000\n')
fprintf('Error:         %.2e\n', abs(result - 2))

% More points = more accuracy:
for n = [10, 100, 1000, 10000]
    xn = linspace(0, pi, n);
    yn = sin(xn);
    err = abs(trapz(xn, yn) - 2);
    fprintf('  n = %5d   error = %.2e\n', n, err)
end
```

`trapz` works on any sampled data — including experimental measurements
where you do not have an analytic formula for the function.

---

## Numerical Integration — integral()

`integral` uses **adaptive quadrature** — it automatically adjusts accuracy.

```matlab
% Basic usage:
I1 = integral(@(x) sin(x), 0, pi);
fprintf('integral sin: %.10f  (exact: 2)\n', I1)

% Improper integrals (infinite limits):
I2 = integral(@(x) exp(-x.^2), -Inf, Inf);
fprintf('Gaussian:     %.10f  (exact: sqrt(pi) = %.10f)\n', ...
        I2, sqrt(pi))

% More complex function:
I3 = integral(@(x) x.^2 .* exp(-x), 0, 5);
fprintf('x^2 e^-x:     %.10f\n', I3)

% Control tolerance:
I4 = integral(@(x) sin(x), 0, pi, ...
              'AbsTol', 1e-12, 'RelTol', 1e-12);
```

Use `integral` when you have an analytic function.
Use `trapz` when you have discrete (sampled) data.

---

## Interpolation — Estimating Between Known Points

**Interpolation:** given data at known x values, estimate f at new x values.

```matlab
x_data  = [0, 1, 2, 3, 4, 5];
y_data  = [0, 1, 4, 9, 16, 25];    % y = x²  (but pretend we don't know that)

x_query = [0.5, 1.5, 2.5, 3.5, 4.5];

% Linear interpolation:
y_lin   = interp1(x_data, y_data, x_query, 'linear');

% Cubic interpolation:
y_cub   = interp1(x_data, y_data, x_query, 'cubic');

% Spline interpolation:
y_spl   = interp1(x_data, y_data, x_query, 'spline');

% Exact values for comparison:
y_exact = x_query .^ 2;

disp([y_lin; y_cub; y_spl; y_exact]')
```

---

## Interpolation Methods Compared

| Method | MATLAB keyword | Error order | Smoothness |
|--------|----------------|-------------|------------|
| Nearest neighbor | `'nearest'` | O(h) | Step function |
| Linear | `'linear'` | O(h²) | Continuous, corners |
| Cubic | `'cubic'` | O(h⁴) | Smooth (C¹) |
| Spline | `'spline'` | O(h⁴) | Very smooth (C²) |
| PCHIP | `'pchip'` | O(h⁴) | Monotone-preserving |

```matlab
% Visualise the difference:
x_fine = linspace(0, 5, 200);
y_lin_fine = interp1(x_data, y_data, x_fine, 'linear');
y_spl_fine = interp1(x_data, y_data, x_fine, 'spline');

plot(x_data, y_data, 'ko', x_fine, y_lin_fine, 'b-', ...
     x_fine, y_spl_fine, 'r-')
legend('Data','Linear','Spline')
```

Use `'spline'` for smooth data; `'linear'` when simplicity matters; `'pchip'` to avoid oscillations.

---

## ODE Solving with ode45

An **ordinary differential equation (ODE)**: dy/dt = f(t, y)
with **initial condition**: y(t₀) = y₀

```matlab
% Example: radioactive decay
%   dy/dt = -lambda * y,  y(0) = 100
lambda = 0.5;
f_ode  = @(t, y) -lambda * y;

tspan  = [0, 10];   % solve from t=0 to t=10
y0     = 100;       % initial population

[t, y] = ode45(f_ode, tspan, y0);

% Plot numerical vs exact solution:
t_fine  = linspace(0, 10, 500);
y_exact = 100 * exp(-lambda * t_fine);

plot(t, y, 'bo', t_fine, y_exact, 'r-')
legend('ode45','Exact')
xlabel('t'); ylabel('y(t)')
title('Radioactive Decay: dy/dt = -0.5y')
```

---

## What ode45 Returns

```matlab
[t, y] = ode45(f_ode, tspan, y0);
```

| Output | Description |
|--------|-------------|
| `t` | Column vector of time points (adaptively spaced) |
| `y` | Column vector (or matrix) of solution values |

The **"45"** refers to Runge-Kutta orders 4 and 5:
- Takes a 4th-order step and a 5th-order step
- Compares them to estimate the local error
- Adjusts step size automatically to meet the tolerance

```matlab
% For a system of ODEs, y0 is a vector:
% dy1/dt = y2
% dy2/dt = -y1   (simple harmonic oscillator)
f_sys = @(t, y) [y(2); -y(1)];    % must return column vector
[t, y] = ode45(f_sys, [0, 4*pi], [1; 0]);
plot(t, y(:,1), t, y(:,2))        % y1=position, y2=velocity
```

---

## ODE Solver Tolerances

Control accuracy with `odeset`:

```matlab
% Default tolerances:
%   RelTol = 1e-3   (relative error per step)
%   AbsTol = 1e-6   (absolute error per step)

% Tighter tolerances for more precision:
opts = odeset('RelTol', 1e-8, 'AbsTol', 1e-10);
[t, y] = ode45(f_ode, tspan, y0, opts);

% Limit output to specific times:
t_out  = 0:0.1:10;           % output at exact times
[t, y] = ode45(f_ode, t_out, y0);  % t = t_out exactly

% Other useful options:
opts2 = odeset('MaxStep',    0.01, ...   % max time step
               'InitialStep', 1e-4, ...  % first step size
               'Events',      @myEvent); % stop at event
```

For very stiff ODEs (e.g., chemical kinetics), switch to `ode15s` or `ode23s`.

---

## Choosing the Right Numerical Tool

| Problem type | Best MATLAB function |
|-------------|----------------------|
| Find x where f(x) = 0 | `fzero` |
| Find minimum of f(x) | `fminbnd` / `fminsearch` |
| Differentiate at a point | Central difference formula |
| Integrate sampled data | `trapz` |
| Integrate analytic function | `integral` |
| Interpolate between points | `interp1` |
| Solve ODE (non-stiff) | `ode45` |
| Solve ODE (stiff) | `ode15s` |
| Solve system of equations | `fsolve` |
| Linear system Ax = b | `x = A \ b` |

The right tool choice dramatically affects both speed and accuracy.

---

## Common Mistakes

**1. `fzero` starting point far from root**
`fzero(f, 100)` when root is near x=2 may converge to the wrong root or fail. Always plot first.

**2. Bisection bracket does not straddle zero**
`fzero(f, [a, b])` requires `f(a)` and `f(b)` to have opposite signs. Check before calling.

**3. Step size `h` too small in finite differences**
h < 1e-12 causes catastrophic cancellation in floating-point arithmetic. Use h ≈ 1e-5 to 1e-8.

**4. Too few points in `trapz`**
With only 10 points the trapezoidal rule can be very inaccurate. Use 100+ points for smooth functions.

**5. ODE function does not return a column vector**
`ode45` requires the ODE function to return a **column** vector, even for scalar equations.

**6. Extrapolating with `interp1`**
`interp1` returns `NaN` for query points outside the data range by default.

---

## Quick Reference — Numerical Functions

| Function | Signature | Purpose |
|----------|-----------|---------|
| `fzero` | `fzero(f, x0)` | Root of f near x0 |
| `fzero` | `fzero(f, [a,b])` | Root of f in bracket [a,b] |
| `diff` | `diff(y) ./ diff(x)` | Numerical derivative (sampled) |
| `trapz` | `trapz(x, y)` | Integral of sampled data |
| `integral` | `integral(f, a, b)` | Integral of function f |
| `interp1` | `interp1(xd,yd,xq,method)` | 1-D interpolation |
| `ode45` | `ode45(f, tspan, y0)` | Solve non-stiff ODE |
| `ode15s` | `ode15s(f, tspan, y0)` | Solve stiff ODE |
| `odeset` | `odeset('RelTol', 1e-8)` | ODE solver options |
| `fminbnd` | `fminbnd(f, a, b)` | Minimise f on [a,b] |

All root-finding and ODE functions accept anonymous function handles `@(x) ...`

---

## Exercise 1 — Three Roots of a Cubic

Find all three roots of f(x) = x³ − 6x² + 11x − 6 using `fzero`.
(Hint: plot first to identify the approximate locations.)

```matlab
f = @(x) x.^3 - 6*x.^2 + 11*x - 6;

% Step 1: visualise
x = linspace(-0.5, 4, 400);
figure; plot(x, f(x), 'b-', 'LineWidth', 2); yline(0, 'k--')
grid on; title('f(x) = x^3 - 6x^2 + 11x - 6')

% Step 2: find each root
r1 = fzero(f, 0.5);
r2 = fzero(f, 2.0);
r3 = fzero(f, 3.5);

fprintf('Root 1: %.6f  f(r) = %.2e\n', r1, f(r1))
fprintf('Root 2: %.6f  f(r) = %.2e\n', r2, f(r2))
fprintf('Root 3: %.6f  f(r) = %.2e\n', r3, f(r3))
% Expected: roots at x = 1, 2, 3
```

---

## Exercise 2 — Compare Integration Methods

Compute the integral of f(x) = x²e^(−x) from 0 to 5 using both `trapz` and `integral`. Compare accuracy.

```matlab
% Analytic result (integration by parts): 2 - 17*exp(-5)
exact = 2 - 17*exp(-5);
fprintf('Exact:    %.10f\n', exact)

% Using integral():
I_quad = integral(@(x) x.^2 .* exp(-x), 0, 5);
fprintf('integral: %.10f  error = %.2e\n', I_quad, abs(I_quad - exact))

% Using trapz with different numbers of points:
for n = [10, 100, 1000, 10000]
    xn = linspace(0, 5, n);
    yn = xn.^2 .* exp(-xn);
    I_trap = trapz(xn, yn);
    fprintf('trapz n=%5d: %.10f  error = %.2e\n', n, I_trap, ...
            abs(I_trap - exact))
end
```

---

## Exercise 3 — Solve and Plot an ODE

Solve dy/dt = t · sin(y), y(0) = 1, from t = 0 to t = 10. Plot the solution.

```matlab
% Define the ODE:
f_ode = @(t, y) t .* sin(y);

% Solve:
tspan = [0, 10];
y0    = 1;
[t, y] = ode45(f_ode, tspan, y0);

% Plot:
figure
plot(t, y, 'b-', 'LineWidth', 2)
xlabel('t'); ylabel('y(t)')
title('Solution of dy/dt = t \cdot sin(y),  y(0) = 1')
grid on

% Phase plane exploration — try different initial conditions:
hold on
for y_init = [0.5, 1.5, 2.0, 2.5]
    [ti, yi] = ode45(f_ode, tspan, y_init);
    plot(ti, yi)
end
legend('y_0 = 1', '0.5', '1.5', '2.0', '2.5')
```

---

## Key Takeaways

- **Root finding:** `fzero` is MATLAB's built-in solver. Always visualize f(x) first to identify starting points. Bisection is reliable but requires a bracket where f changes sign.

- **Finite differences:** Central difference is more accurate than forward difference for the same step size h. Choose h ≈ 1e-5 to 1e-8 to balance truncation and roundoff errors.

- **Numerical integration:** Use `trapz` for sampled data; use `integral` for analytic functions. `integral` uses adaptive quadrature and is more accurate for smooth functions.

- **Interpolation:** `interp1` estimates values between known data points. `'spline'` gives smooth results; `'linear'` is simple and safe. Never extrapolate without understanding the risks.

- **ODE solving:** `ode45` solves dy/dt = f(t,y) with automatic step-size control. The ODE function must accept (t, y) and return a column vector. Use `odeset` to tighten tolerances when needed.

- **General principle:** always start with a plot, check residuals, and verify your numerical answer against a known special case.

---

## Lab 11 Complete

**Numerical Methods** — summary:

| Topic | MATLAB tool | Key parameter |
|-------|-------------|---------------|
| Root finding | `fzero(f, x0)` | Starting point or bracket |
| Manual bisection | While loop + IVT | Tolerance `tol` |
| Differentiation | Central difference | Step size `h` |
| Integration (data) | `trapz(x, y)` | Number of sample points |
| Integration (func) | `integral(f, a, b)` | `AbsTol`, `RelTol` |
| Interpolation | `interp1(xd,yd,xq,method)` | Method string |
| ODE solving | `ode45(f, tspan, y0)` | `odeset` tolerances |

**Next: Lab 12 — Mini Project: Student Grade Analyzer**
Integrating all skills from Weeks 1–11
