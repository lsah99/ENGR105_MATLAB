%% adv_plotting_demo.m — Lab 09: Advanced Plotting in MATLAB
% =========================================================
% Demonstrates 7 advanced plot types:
%
%   Section 1: subplot + sgtitle (2x2 trig panel)
%   Section 2: stem (discrete signal) + stairs (step signal)
%   Section 3: pie chart with explode and labels
%   Section 4: errorbar plot with standard deviations
%   Section 5: plot3 — 3D helix
%   Section 6: surf — 3D surface with shading interp + colorbar
%   Section 7: contourf — side-by-side with surf using peaks()
%
% HOW TO RUN: Press F5 (Run) or type  run('adv_plotting_demo.m')
%             Seven figure windows will appear.
% =========================================================

close all    % start with a clean slate
clc

fprintf('========================================\n')
fprintf(' Lab 09: Advanced Plotting Demo\n')
fprintf('========================================\n\n')

%% --------------------------------------------------------
%% Section 1: subplot + sgtitle
%% --------------------------------------------------------
fprintf('--- Section 1: subplot (2x2) ---\n')

x = linspace(0, 2*pi, 200);

figure(1)

subplot(2, 2, 1)
plot(x, sin(x), 'b-', 'LineWidth', 1.5)
title('sin(x)')
xlabel('x'), ylabel('y')
grid on

subplot(2, 2, 2)
plot(x, cos(x), 'r-', 'LineWidth', 1.5)
title('cos(x)')
xlabel('x'), ylabel('y')
grid on

subplot(2, 2, 3)
plot(x, sin(x).^2, 'g-', 'LineWidth', 1.5)
title('sin^2(x)')
xlabel('x'), ylabel('y')
grid on

subplot(2, 2, 4)
plot(x, cos(x).^2, 'm-', 'LineWidth', 1.5)
title('cos^2(x)')
xlabel('x'), ylabel('y')
grid on

sgtitle('Trigonometric Identities — 2x2 Layout')

fprintf('Figure 1: 2x2 subplot with trig functions\n\n')

%% --------------------------------------------------------
%% Section 2: stem (discrete signal) + stairs (step signal)
%% --------------------------------------------------------
fprintf('--- Section 2: stem and stairs ---\n')

% Discrete damped cosine signal
n = 0:15;
h = 0.9 .^ n .* cos(2*pi*n/8);

% Piecewise-constant step signal
t = 0:10;
v = [0, 1, 3, 2, 4, 4, 3, 5, 2, 1, 0];

figure(2)

subplot(1, 2, 1)
stem(n, h, 'b', 'filled')
title('Discrete Damped Cosine — stem()')
xlabel('n (sample index)')
ylabel('h[n]')
grid on
xlim([-1, 16])

subplot(1, 2, 2)
stairs(t, v, 'r-', 'LineWidth', 2)
hold on
plot(t, v, 'ko', 'MarkerFaceColor', 'k', 'MarkerSize', 6)
hold off
title('Step Signal — stairs()')
xlabel('t')
ylabel('v(t)')
grid on
xlim([-0.5, 10.5])
ylim([-0.5, 6])

fprintf('Figure 2: stem (left) and stairs (right)\n\n')

%% --------------------------------------------------------
%% Section 3: Pie Chart
%% --------------------------------------------------------
fprintf('--- Section 3: Pie Chart ---\n')

pie_values  = [40, 30, 20, 10];
pie_labels  = {'North', 'South', 'East', 'West'};
pie_explode = [0, 0, 1, 0];    % pull out the East slice

figure(3)
pie(pie_values, pie_explode, pie_labels)
title('Regional Sales Distribution')
colormap(gca, 'summer')

fprintf('Figure 3: pie chart (East slice exploded)\n\n')

%% --------------------------------------------------------
%% Section 4: Error Bar Plot
%% --------------------------------------------------------
fprintf('--- Section 4: Error Bar Plot ---\n')

groups    = 1:6;
means     = [3.2, 4.1, 3.8, 5.0, 4.5, 4.9];
std_devs  = [0.4, 0.6, 0.3, 0.7, 0.5, 0.4];

figure(4)
errorbar(groups, means, std_devs, 'b-o', ...
         'LineWidth', 1.5, ...
         'MarkerFaceColor', 'b', ...
         'CapSize', 8)
title('Group Means with Standard Deviation')
xlabel('Group')
ylabel('Mean Value')
set(gca, 'XTick', 1:6, 'XTickLabel', {'A','B','C','D','E','F'})
grid on
ylim([2, 6])

fprintf('Figure 4: error bar plot (6 groups, ±SD)\n\n')

%% --------------------------------------------------------
%% Section 5: 3D Line Plot — Helix
%% --------------------------------------------------------
fprintf('--- Section 5: 3D Line Plot (helix) ---\n')

t_helix = linspace(0, 6*pi, 500);
x_h = cos(t_helix);
y_h = sin(t_helix);
z_h = t_helix / (2*pi);        % height increments by 1 per full revolution

figure(5)
plot3(x_h, y_h, z_h, 'b-', 'LineWidth', 2)
title('3D Helix')
xlabel('x')
ylabel('y')
zlabel('z (turns)')
grid on
view(-40, 25)

fprintf('Figure 5: 3D helix, view(-40, 25)\n\n')

%% --------------------------------------------------------
%% Section 6: Surface Plot
%% --------------------------------------------------------
fprintf('--- Section 6: Surface Plot ---\n')

x_s = linspace(-3, 3, 60);
y_s = linspace(-3, 3, 60);
[X_s, Y_s] = meshgrid(x_s, y_s);
Z_s = sin(sqrt(X_s.^2 + Y_s.^2));   % concentric ripple pattern

figure(6)
surf(X_s, Y_s, Z_s)
shading interp
colorbar
title('z = sin(sqrt(x^2 + y^2))')
xlabel('x')
ylabel('y')
zlabel('z')
view(-30, 40)

fprintf('Figure 6: surface plot sin(sqrt(x^2+y^2)), shading interp\n\n')

%% --------------------------------------------------------
%% Section 7: Contour Plot — side-by-side with surf
%% --------------------------------------------------------
fprintf('--- Section 7: Contour Plot (peaks) ---\n')

x_p = linspace(-3, 3, 100);
y_p = linspace(-3, 3, 100);
[X_p, Y_p] = meshgrid(x_p, y_p);
Z_p = peaks(X_p, Y_p);              % MATLAB built-in test surface

figure(7)

subplot(1, 2, 1)
surf(X_p, Y_p, Z_p)
shading interp
colorbar
title('Surface: peaks()')
xlabel('x'), ylabel('y'), zlabel('z')
view(-40, 30)

subplot(1, 2, 2)
contourf(X_p, Y_p, Z_p, 20)
colorbar
title('Contour: peaks() — top-down view')
xlabel('x')
ylabel('y')
axis equal
axis tight

fprintf('Figure 7: peaks() as surface (left) and contour (right)\n')
fprintf('\nAll 7 figures created. Check figure windows 1-7.\n')
