%% exercises.m — Lab 09: Advanced Plotting — Exercises
%
% Complete the three exercises below. Each produces one figure.
% Save each figure using:
%   saveas(gcf, '../submission/exerciseN_name.png')
%
% HOW TO RUN:  Press F5 (Run) or type  run('exercises.m')
%
% GOAL: Produce three figures that match the specifications in
%       expected_output/README.md.
% =========================================================

close all    % clear any leftover figures

%% Exercise 1: 3-Panel Subplot
% Create a figure with 3 panels (1 row x 3 columns):
%   Panel 1 (left):   Bar chart of values [10, 25, 18, 30, 22]
%                     with x-labels: A, B, C, D, E
%   Panel 2 (center): Stem plot of y = sin(n*pi/8) for n = 0:16
%   Panel 3 (right):  Pie chart of [40, 30, 20, 10]
%                     with labels: {'North','South','East','West'}
% Add sgtitle('Regional Summary')
fprintf('Generating Exercise 1: 3-panel subplot...\n')
% YOUR CODE HERE:


%% Exercise 2: Surface Plot
% Create a surface plot of z = x .* exp(-x.^2 - y.^2)
% for x and y both in linspace(-2, 2, 50).
% Requirements:
%   - colorbar
%   - shading interp
%   - title: 'z = x*exp(-x^2-y^2)'
%   - xlabel: 'x', ylabel: 'y', zlabel: 'z'
fprintf('Generating Exercise 2: surface plot...\n')
% YOUR CODE HERE:


%% Exercise 3: 3D Expanding Spiral
% Plot a 3D spiral that expands outward:
%   x(t) = t .* cos(t)
%   y(t) = t .* sin(t)
%   z(t) = t
% for t in linspace(0, 10*pi, 1000).
% Requirements:
%   - Magenta line, LineWidth = 2
%   - xlabel: 'x', ylabel: 'y', zlabel: 'z'
%   - title: 'Expanding 3D Spiral'
%   - grid on
fprintf('Generating Exercise 3: 3D spiral...\n')
% YOUR CODE HERE:
