%% plotting_demo.m — Lab 08: 2D Plotting in MATLAB
% =========================================================
% This script walks through 8 sections of 2D plotting:
%
%   Section 1: Basic line plot (sin wave)
%   Section 2: Multiple lines with hold on/off
%   Section 3: Markers and format string options
%   Section 4: Scatter plot with trend line
%   Section 5: Bar chart with categorical labels
%   Section 6: Histogram of random data
%   Section 7: Axis control (xlim/ylim/subplot comparison)
%   Section 8: Saving figures (commented out by default)
%
% HOW TO RUN:  Press F5 (Run), or type  run('plotting_demo.m')
%              Each section creates a numbered figure window.
% =========================================================

close all          % start fresh — close any existing figures
clc                % clear Command Window

fprintf('========================================\n')
fprintf(' Lab 08: 2D Plotting Demo\n')
fprintf('========================================\n\n')

%% --------------------------------------------------------
%% Section 1: Basic Line Plot
%% --------------------------------------------------------
fprintf('--- Section 1: Basic Line Plot ---\n')

x = linspace(0, 2*pi, 200);     % 200 points from 0 to 2π
y = sin(x);

figure(1)
plot(x, y)
title('Sine Wave')
xlabel('x (radians)')
ylabel('sin(x)')
grid on

fprintf('Figure 1: Sine wave plotted (0 to 2*pi)\n\n')

%% --------------------------------------------------------
%% Section 2: Multiple Lines with hold on/off
%% --------------------------------------------------------
fprintf('--- Section 2: Multiple Lines ---\n')

x = linspace(0, 2*pi, 200);

figure(2)
plot(x, sin(x),   'b-',  'LineWidth', 1.5)
hold on
plot(x, cos(x),   'r--', 'LineWidth', 1.5)
plot(x, sin(2*x), 'g:',  'LineWidth', 2)
hold off
title('Trigonometric Functions')
xlabel('x (radians)')
ylabel('f(x)')
legend('sin(x)', 'cos(x)', 'sin(2x)', 'Location', 'best')
grid on

fprintf('Figure 2: sin, cos, sin(2x) overlaid\n\n')

%% --------------------------------------------------------
%% Section 3: Markers and Formatting
%% --------------------------------------------------------
fprintf('--- Section 3: Markers and Formatting ---\n')

x_sparse = linspace(0, 2*pi, 20);   % fewer points so markers are visible

figure(3)
plot(x_sparse, x_sparse.^2, 'rs-', ...
     'LineWidth', 1.5, ...
     'MarkerFaceColor', 'r', ...
     'MarkerSize', 8)
title('y = x^2 with Red Square Markers')
xlabel('x')
ylabel('y')
grid on

fprintf('Figure 3: y = x^2 with red square markers\n\n')

%% --------------------------------------------------------
%% Section 4: Scatter Plot with Trend Line
%% --------------------------------------------------------
fprintf('--- Section 4: Scatter Plot ---\n')

rng(42)                                      % seed for reproducibility
n = 50;
x_data = randn(1, n);
y_data = 2 * x_data + randn(1, n);

% Least-squares linear fit
p       = polyfit(x_data, y_data, 1);
x_trend = linspace(min(x_data), max(x_data), 100);
y_trend = polyval(p, x_trend);

figure(4)
scatter(x_data, y_data, 40, 'filled', ...
        'MarkerFaceColor', [0.2, 0.5, 0.9])
hold on
plot(x_trend, y_trend, 'r-', 'LineWidth', 2)
hold off
title('Scatter Plot with Linear Trend')
xlabel('x')
ylabel('y')
legend('Data points', 'Linear fit', 'Location', 'northwest')
grid on

fprintf('Figure 4: scatter with linear fit (rng seed 42)\n\n')

%% --------------------------------------------------------
%% Section 5: Bar Chart
%% --------------------------------------------------------
fprintf('--- Section 5: Bar Chart ---\n')

days  = {'Mon', 'Tue', 'Wed', 'Thu', 'Fri'};
sales = [120, 95, 140, 110, 160];

figure(5)
bar(sales, 'FaceColor', [0.3, 0.6, 0.9])
set(gca, 'XTick', 1:5, 'XTickLabel', days)
title('Weekly Sales')
xlabel('Day')
ylabel('Units Sold')
grid on
ylim([0, 180])

fprintf('Figure 5: bar chart Mon-Fri sales\n\n')

%% --------------------------------------------------------
%% Section 6: Histogram
%% --------------------------------------------------------
fprintf('--- Section 6: Histogram ---\n')

rng(7)
data = randn(1, 500);   % 500 standard-normal samples

figure(6)
histogram(data, 20, ...
          'FaceColor', [0.4, 0.7, 0.4], ...
          'EdgeColor', 'white')
title('Histogram of 500 Normal Samples')
xlabel('Value')
ylabel('Count')
grid on

fprintf('Figure 6: histogram of 500 N(0,1) samples, 20 bins\n\n')

%% --------------------------------------------------------
%% Section 7: Axis Control — xlim / ylim / subplot
%% --------------------------------------------------------
fprintf('--- Section 7: Axis Control ---\n')

x = linspace(-2, 2, 300);
y = x.^3 - x;

figure(7)

subplot(1, 2, 1)
plot(x, y, 'b-', 'LineWidth', 2)
title('Default Axes')
xlabel('x')
ylabel('y = x^3 - x')
grid on

subplot(1, 2, 2)
plot(x, y, 'b-', 'LineWidth', 2)
xlim([-2, 2])
ylim([-2, 2])
title('Controlled Axes [-2,2] \times [-2,2]')
xlabel('x')
ylabel('y = x^3 - x')
grid on

fprintf('Figure 7: axis control comparison (default vs xlim/ylim)\n\n')

%% --------------------------------------------------------
%% Section 8: Saving Figures (example — commented out)
%% --------------------------------------------------------
fprintf('--- Section 8: Saving Figures (examples shown) ---\n')

x = linspace(0, 2*pi, 200);

figure(8)
plot(x, sin(x) .* exp(-x/4), 'm-', 'LineWidth', 2)
title('Damped Sine — Example Save Target')
xlabel('x')
ylabel('y')
grid on

% Uncomment these lines to save the figure to disk:
%
%   saveas(gcf, 'damped_sine.png')             % PNG at screen resolution
%   print('damped_sine_hires', '-dpng', '-r300')   % PNG at 300 dpi
%   saveas(gcf, 'damped_sine.pdf')             % PDF (vector)
%

fprintf('Figure 8: damped sine wave (save commands shown in comments)\n')
fprintf('\nAll figures created. Check figure windows 1-8.\n')
