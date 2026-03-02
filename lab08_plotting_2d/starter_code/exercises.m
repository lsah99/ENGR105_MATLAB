%% exercises.m — Lab 08: 2D Plotting — Exercises
% Each exercise produces one figure. Save each figure as a .png
% using: saveas(gcf, 'exerciseN.png')
%
% HOW TO RUN:  Press F5 (Run) or type  run('exercises.m')
%
% GOAL: Produce three figures that match the specifications in
%       expected_output/README.md.
% =========================================================

close all     % close any leftover figures from the demo

%% Exercise 1: Damped Oscillation
% Plot y = exp(-x) .* cos(4*x) for x from 0 to 3*pi.
% Requirements:
%   - Red dashed line, LineWidth = 2
%   - Title: 'Damped Oscillation'
%   - xlabel: 'x', ylabel: 'y'
%   - Grid on
%   - Save as 'exercise1_damped.png'
fprintf('Generating Exercise 1 figure...\n')
% YOUR CODE HERE:


%% Exercise 2: Three Functions on One Plot
% On a single figure, plot for x in linspace(0, 3, 100):
%   y1 = x.^2    (blue solid line with circle markers:   'b-o')
%   y2 = x.^3    (red dashed line with square markers:   'r--s')
%   y3 = sqrt(x) (green dotted line with triangle markers: 'g:^')
% Requirements:
%   - legend('x^2', 'x^3', 'sqrt(x)')
%   - title: 'Three Functions'
%   - xlabel: 'x', ylabel: 'y'
%   - grid on
%   - Save as 'exercise2_three_funcs.png'
fprintf('Generating Exercise 2 figure...\n')
% YOUR CODE HERE:


%% Exercise 3: Monthly Temperature Bar Chart
% Create a bar chart of average monthly temperatures.
% Use this data (degrees C): [5 7 11 15 20 25 28 27 22 16 10 6]
% Requirements:
%   - X-axis labeled with: Jan Feb Mar Apr May Jun Jul Aug Sep Oct Nov Dec
%   - Title: 'Average Monthly Temperature'
%   - ylabel: 'Temperature (deg C)'
%   - Bar color of your choice
%   - Grid on
%   - Save as 'exercise3_monthly_temp.png'
fprintf('Generating Exercise 3 figure...\n')
% YOUR CODE HERE:
