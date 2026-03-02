%% numerical_demo.m — Lab 11: Numerical Methods — Complete Demo
%
% This script demonstrates all numerical methods concepts covered in
% Lab 11, Tasks 1–6. Run each section individually (Ctrl+Enter) or the
% entire script at once.
%
% Figures generated:
%   Figure 1  — Root finding: f(x) = x^3 - 2x - 5
%   Figure 2  — Numerical differentiation error vs step size h
%   Figure 3  — trapz integration error convergence
%   Figure 4  — Interpolation methods comparison
%   Figure 5  — ODE solution: dy/dt = -2y
%   Figure 6  — ODE solution: dy/dt = sin(t) - 0.1y
%
% Expected console output: ../expected_output/demo_output.txt
%
% Usage:
%   cd /root/MATLAB_LABS/lab11_numerical_methods/working
%   run('../starter_code/numerical_demo.m')

close all;   % Close any open figures from previous runs

fprintf('========================================\n');
fprintf('   Lab 11: Numerical Methods Demo\n');
fprintf('========================================\n\n');

%% -----------------------------------------------------------------------
%  SECTION 1: Root Finding with fzero
%% -----------------------------------------------------------------------
fprintf('--- Section 1: Root Finding with fzero ---\n\n');

f = @(x) x.^3 - 2*x - 5;

% Plot the function to locate the root visually
x_plot = linspace(-3, 4, 500);
figure(1);
plot(x_plot, f(x_plot), 'b-', 'LineWidth', 2);
hold on;
yline(0, 'k--', 'LineWidth', 1);
grid on;
xlabel('x');
ylabel('f(x)');
title('f(x) = x^3 - 2x - 5');
ylim([-15, 30]);

% The graph shows one real root near x = 2
root1 = fzero(f, 2.0);
fprintf('Starting guess: x0 = 2.0\n');
fprintf('Root found    : x = %.10f\n', root1);
fprintf('Residual      : f(root) = %.4e\n', f(root1));

% Using a bracket
root2 = fzero(f, [1.5, 3.0]);
fprintf('\nBracketed root [1.5, 3.0]: x = %.10f\n', root2);
fprintf('Both methods agree       : %d\n', abs(root1 - root2) < 1e-12);

% Mark root on the plot
plot(root1, 0, 'ro', 'MarkerSize', 10, 'MarkerFaceColor', 'r');
legend('f(x) = x^3 - 2x - 5', 'y = 0', sprintf('Root x=%.4f', root1), ...
       'Location', 'northwest');

% Show that fzero returns an exit flag
[root3, fval, exitflag] = fzero(f, 2.0);
fprintf('\nfzero exit flag  : %d  (1 = converged)\n', exitflag);
fprintf('fzero fval       : %.4e  (f evaluated at root)\n', fval);

% Demonstrate failure case: same-sign bracket
try
    fzero(f, [0, 1]);   % f(0) = -5, f(1) = -6, both negative
catch ME
    fprintf('\nExpected error with same-sign bracket:\n  "%s"\n', ME.message);
end

fprintf('\nSection 1 complete.\n\n');

%% -----------------------------------------------------------------------
%  SECTION 2: Bisection Method — Manual Implementation
%% -----------------------------------------------------------------------
fprintf('--- Section 2: Bisection Method ---\n\n');

f_bisect = @(x) x.^3 - 2*x - 5;
a = 2.0;
b = 3.0;
tol = 1e-10;

% Verify bracket validity
if f_bisect(a) * f_bisect(b) > 0
    error('numerical_demo:bisection', 'f(a) and f(b) must have opposite signs.');
end

fprintf('f(a=%.1f) = %.4f,  f(b=%.1f) = %.4f  (opposite signs: OK)\n', ...
    a, f_bisect(a), b, f_bisect(b));
fprintf('\nBisection iterations (tolerance = %.0e):\n', tol);
fprintf('%-5s  %-14s  %-14s  %-14s  %-12s\n', 'Iter', 'a', 'b', 'midpoint', 'f(mid)');
fprintf('%s\n', repmat('-', 1, 65));

iter = 0;
all_mids = [];  % track midpoints for convergence analysis

while (b - a) / 2 > tol
    iter = iter + 1;
    m = (a + b) / 2;
    fm = f_bisect(m);
    all_mids(end+1) = m;  %#ok<AGROW>

    % Print only first 5 and last 3 iterations
    if iter <= 5 || iter > (ceil(log2((3-2)/tol)) - 3)
        fprintf('%-5d  %-14.10f  %-14.10f  %-14.10f  %-12.4e\n', iter, a, b, m, fm);
    elseif iter == 6
        fprintf('  ... (%d more iterations) ...\n', ceil(log2((3-2)/tol)) - 8);
    end

    if abs(fm) < eps
        break;
    elseif f_bisect(a) * fm < 0
        b = m;
    else
        a = m;
    end
end

root_bisect = (a + b) / 2;
root_fzero  = fzero(f_bisect, [2, 3]);

fprintf('\nResults:\n');
fprintf('  Bisection root : %.12f\n', root_bisect);
fprintf('  fzero root     : %.12f\n', root_fzero);
fprintf('  Difference     : %.4e\n', abs(root_bisect - root_fzero));
fprintf('  Iterations     : %d\n', iter);
fprintf('  Theory predicts: %d\n', ceil(log2((3 - 2) / tol)));

fprintf('\nSection 2 complete.\n\n');

%% -----------------------------------------------------------------------
%  SECTION 3: Numerical Differentiation
%% -----------------------------------------------------------------------
fprintf('--- Section 3: Numerical Differentiation ---\n\n');

% Test function: f(x) = sin(x) * exp(-x/3)
% Exact derivative: f'(x) = cos(x)*exp(-x/3) - (1/3)*sin(x)*exp(-x/3)
f_diff   = @(x) sin(x) .* exp(-x/3);
f_prime  = @(x) cos(x).*exp(-x/3) - (1/3)*sin(x).*exp(-x/3);

x0 = 1.0;
exact_deriv = f_prime(x0);
fprintf('Function: f(x) = sin(x) * exp(-x/3)\n');
fprintf('Exact f''(%.1f) = %.10f\n\n', x0, exact_deriv);

% Compute errors for a range of step sizes
h_vals  = 10.^(-1:-1:-14);
err_fwd = zeros(size(h_vals));
err_cen = zeros(size(h_vals));

fprintf('%-8s  %-20s  %-20s  %-12s\n', 'h', 'Forward diff', 'Central diff', 'Ratio fwd/cen');
fprintf('%s\n', repmat('-', 1, 68));

for k = 1:numel(h_vals)
    h  = h_vals(k);
    fwd = (f_diff(x0 + h) - f_diff(x0)) / h;
    cen = (f_diff(x0 + h) - f_diff(x0 - h)) / (2 * h);
    err_fwd(k) = abs(fwd - exact_deriv);
    err_cen(k) = abs(cen - exact_deriv);
    ratio = err_fwd(k) / (err_cen(k) + 1e-20);
    fprintf('1e%+03d  %-20.12f  %-20.12f  %-12.1f\n', ...
        round(log10(h)), fwd, cen, ratio);
end

fprintf('\nFor small h, central difference is ~h times more accurate than forward.\n');
fprintf('Optimal h for forward diff  ≈ sqrt(eps) ≈ %.2e\n', sqrt(eps));
fprintf('Optimal h for central diff  ≈ cbrt(eps)  ≈ %.2e\n', eps^(1/3));

% Log-log error plot
figure(2);
loglog(h_vals, err_fwd, 'b-o', h_vals, err_cen, 'r-s', 'LineWidth', 2, 'MarkerSize', 6);
hold on;
loglog(h_vals, h_vals, 'b--', h_vals, h_vals.^2, 'r--', 'LineWidth', 1);
grid on;
legend('Forward diff error', 'Central diff error', 'O(h) slope', 'O(h^2) slope', ...
       'Location', 'northwest');
xlabel('Step size h');
ylabel('|Error|');
title('Numerical Differentiation Error vs Step Size');
xlim([1e-14, 1e0]);

fprintf('\nSection 3 complete.\n\n');

%% -----------------------------------------------------------------------
%  SECTION 4: Numerical Integration
%% -----------------------------------------------------------------------
fprintf('--- Section 4: Numerical Integration ---\n\n');

% Part A: Integrate sin(x) from 0 to pi (exact = 2)
f_int = @(x) sin(x);
a_int = 0;
b_int = pi;
exact_int = 2;

fprintf('Integral of sin(x) from 0 to pi.  Exact = %d.\n\n', exact_int);
fprintf('%-12s  %-18s  %-14s\n', 'n (points)', 'trapz result', 'error');
fprintf('%s\n', repmat('-', 1, 48));

for n_pts = [10, 100, 1000, 10000]
    x_pts = linspace(a_int, b_int, n_pts);
    y_pts = f_int(x_pts);
    result = trapz(x_pts, y_pts);
    fprintf('%-12d  %-18.12f  %-14.4e\n', n_pts, result, abs(result - exact_int));
end

% integral() comparison
I_int = integral(f_int, a_int, b_int);
fprintf('\nintegral(sin, 0, pi):\n');
fprintf('  Result : %.15f\n', I_int);
fprintf('  Error  : %.4e\n', abs(I_int - exact_int));

% Part B: sin(x^2) — no closed form
fprintf('\nIntegral of sin(x^2) from 0 to pi  (no closed form):\n');
g_int = @(x) sin(x.^2);
for n_pts = [100, 1000]
    x_pts = linspace(0, pi, n_pts);
    res = trapz(x_pts, g_int(x_pts));
    fprintf('  trapz (n=%5d): %.8f\n', n_pts, res);
end
I_g = integral(g_int, 0, pi);
fprintf('  integral()    : %.8f  (reference)\n', I_g);

% Part C: Error convergence plot
ns_plot  = round(logspace(1, 4, 30));
errs_plot = zeros(size(ns_plot));
for k = 1:numel(ns_plot)
    x_k = linspace(a_int, b_int, ns_plot(k));
    errs_plot(k) = abs(trapz(x_k, f_int(x_k)) - exact_int);
end
figure(3);
loglog(ns_plot, errs_plot, 'b-o', ns_plot, 10./ns_plot.^2, 'r--', 'LineWidth', 2);
grid on;
xlabel('Number of points n');
ylabel('|Error|');
legend('trapz error', 'O(1/n^2) reference', 'Location', 'southwest');
title('trapz Integration Error Convergence: sin(x) on [0, \pi]');

fprintf('\nSection 4 complete.\n\n');

%% -----------------------------------------------------------------------
%  SECTION 5: Interpolation
%% -----------------------------------------------------------------------
fprintf('--- Section 5: Interpolation ---\n\n');

% Define the true function and sparse data
f_true_interp = @(x) sin(2*x) .* exp(-x/4);
x_data = 0:1:8;
y_data = f_true_interp(x_data);
x_fine = linspace(0, 8, 500);
y_true = f_true_interp(x_fine);

% Interpolate with three methods
y_linear = interp1(x_data, y_data, x_fine, 'linear');
y_cubic  = interp1(x_data, y_data, x_fine, 'cubic');
y_spline = interp1(x_data, y_data, x_fine, 'spline');

% Plot
figure(4);
plot(x_fine, y_true,   'k-',  'LineWidth', 2.5, 'DisplayName', 'True function');
hold on;
plot(x_data, y_data,   'ko',  'MarkerSize', 8, 'MarkerFaceColor', 'w', 'LineWidth', 2, 'DisplayName', 'Sample points');
plot(x_fine, y_linear, 'b--', 'LineWidth', 1.5, 'DisplayName', 'Linear');
plot(x_fine, y_cubic,  'r-.', 'LineWidth', 1.5, 'DisplayName', 'Cubic');
plot(x_fine, y_spline, 'g:',  'LineWidth', 2.5, 'DisplayName', 'Spline');
grid on;
legend('Location', 'best');
xlabel('x');
ylabel('y');
title('Interpolation Methods: f(x) = sin(2x)·e^{-x/4}, 9 sample points');

% Quantitative error comparison
err_lin = max(abs(y_linear - y_true));
err_cub = max(abs(y_cubic  - y_true));
err_spl = max(abs(y_spline - y_true));

fprintf('Max absolute interpolation error:\n');
fprintf('  Linear  : %.4e\n', err_lin);
fprintf('  Cubic   : %.4e\n', err_cub);
fprintf('  Spline  : %.4e\n', err_spl);
fprintf('  Cubic improvement over linear : %.1fx\n', err_lin / err_cub);
fprintf('  Spline improvement over linear: %.1fx\n', err_lin / err_spl);

% Extrapolation behavior
fprintf('\nExtrapolation behavior (query at x = -0.5, outside data [0,8]):\n');
q = -0.5;
fprintf('  Linear  (default): %g\n', interp1(x_data, y_data, q, 'linear'));
fprintf('  Spline  (extrap) : %.6f\n', interp1(x_data, y_data, q, 'spline', 'extrap'));
fprintf('  True value       : %.6f\n', f_true_interp(q));

fprintf('\nSection 5 complete.\n\n');

%% -----------------------------------------------------------------------
%  SECTION 6: Solving ODEs with ode45
%% -----------------------------------------------------------------------
fprintf('--- Section 6: Solving ODEs with ode45 ---\n\n');

% ODE 1: dy/dt = -2y,  y(0) = 3
% Exact solution: y(t) = 3 * exp(-2t)
odefun1 = @(t, y) -2 * y;
exact1   = @(t) 3 * exp(-2 * t);

fprintf('ODE 1: dy/dt = -2y,  y(0) = 3\n');
fprintf('Exact: y(t) = 3 * exp(-2t)\n\n');

tspan1 = [0, 5];
y0_1   = 3;
[t1, y1] = ode45(odefun1, tspan1, y0_1);

fprintf('ode45 took %d adaptive steps\n', numel(t1));
fprintf('y(5) numerical : %.12f\n', y1(end));
fprintf('y(5) exact     : %.12f\n', exact1(5));
fprintf('Error at t=5   : %.4e\n', abs(y1(end) - exact1(5)));

% Plot ODE 1
t_fine_ode = linspace(0, 5, 500);
figure(5);
plot(t_fine_ode, exact1(t_fine_ode), 'k-', 'LineWidth', 2.5, 'DisplayName', 'Exact');
hold on;
plot(t1, y1, 'r--o', 'MarkerSize', 4, 'LineWidth', 1.5, 'DisplayName', 'ode45');
grid on;
xlabel('t');
ylabel('y(t)');
title('ODE: dy/dt = -2y,  y(0) = 3');
legend('Location', 'northeast');

% ODE 2: dy/dt = sin(t) - 0.1*y,  y(0) = 0  (no closed form)
fprintf('\nODE 2: dy/dt = sin(t) - 0.1*y,  y(0) = 0\n');
odefun2 = @(t, y) sin(t) - 0.1 * y;
[t2, y2] = ode45(odefun2, [0, 20], 0);
fprintf('Solved on [0, 20]\n');
fprintf('ode45 took %d adaptive steps\n', numel(t2));
fprintf('y(20) = %.6f\n', y2(end));

figure(6);
plot(t2, y2, 'b-', 'LineWidth', 2);
grid on;
xlabel('t');
ylabel('y(t)');
title('ODE: dy/dt = sin(t) - 0.1y,  y(0) = 0');

% Effect of tolerances on accuracy
fprintf('\nEffect of tolerances on ODE 1:\n');
fprintf('%-20s  %-8s  %-12s\n', 'Tolerances', 'Steps', 'Error at t=5');
fprintf('%s\n', repmat('-', 1, 44));

for [rtol, atol] = [1e-3 1e-6; 1e-6 1e-9; 1e-10 1e-12]'
    opts_tol = odeset('RelTol', rtol, 'AbsTol', atol);
    [t_tol, y_tol] = ode45(odefun1, tspan1, y0_1, opts_tol);
    err_tol = abs(y_tol(end) - exact1(5));
    fprintf('RelTol=%.0e, AbsTol=%.0e  %-8d  %-12.4e\n', ...
        rtol, atol, numel(t_tol), err_tol);
end

fprintf('\nSection 6 complete.\n\n');
fprintf('========================================\n');
fprintf('  numerical_demo.m finished successfully!\n');
fprintf('  Figures 1–6 generated.\n');
fprintf('========================================\n');
