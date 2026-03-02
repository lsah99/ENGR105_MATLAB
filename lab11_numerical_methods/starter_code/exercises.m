%% exercises.m — Lab 11: Numerical Methods — Exercises
%
% Complete each exercise below. All three exercises require you to apply
% the numerical methods demonstrated in numerical_demo.m.
%
% Usage:
%   cd /root/MATLAB_LABS/lab11_numerical_methods/working
%   run('../starter_code/exercises.m')

fprintf('=== Lab 11 Exercises ===\n\n')

%% Exercise 1: Find All Roots of a Cubic
% f(x) = x^3 - 6x^2 + 11x - 6
% This polynomial has three real roots.
% (a) Plot f(x) on [-1, 4] to visually locate all three roots.
% (b) Use fzero with appropriate starting guesses to find each root.
% (c) Print all three roots and verify f(root) ≈ 0.
% Expected roots: approximately x = 1, 2, 3
fprintf('--- Exercise 1: All Roots of x^3 - 6x^2 + 11x - 6 ---\n')
f1 = @(x) x.^3 - 6*x.^2 + 11*x - 6;
% YOUR CODE HERE:


%% Exercise 2: Numerical Integration
% Estimate the integral of f(x) = x^2 * exp(-x) from 0 to 5.
% (a) Use trapz() with 100 evenly spaced points.
% (b) Use integral() function.
% (c) Print both results and the exact value (≈ 1.9963).
% Format:  trapz (n=100): X.XXXX  |  integral(): X.XXXX  |  exact: X.XXXX
fprintf('\n--- Exercise 2: Integrate x^2 * exp(-x) ---\n')
% YOUR CODE HERE:


%% Exercise 3: Solve an ODE
% Solve: dy/dt = t * sin(y),  y(0) = 1,  for t in [0, 5].
% Plot the solution with labeled axes and title.
% Print y at t = 5 (the final value).
fprintf('\n--- Exercise 3: ODE  dy/dt = t*sin(y) ---\n')
% YOUR CODE HERE:
