%% exercises.m — Lab 03: Vectors in MATLAB — Exercises
% Complete each exercise below. Replace each "% YOUR CODE HERE" comment
% with your MATLAB code. Run with F5 when done.
%
% Author : YOUR NAME HERE
% Student ID : YOUR ID HERE
% Date   : YYYY-MM-DD

fprintf('=== Lab 03 Exercises ===\n\n')

%% -----------------------------------------------------------------------
%  Exercise 1: Vector Construction and Statistics
% -----------------------------------------------------------------------
% Temperature readings (Celsius) for a week (Mon–Sun).
% DO NOT change the temps vector.
temps = [22.5, 19.3, 25.1, 28.4, 24.7, 21.0, 26.8];
%
% Compute and print (use fprintf with labels as shown below):
%   - Number of readings
%   - Minimum temperature and the day index (1=Mon,...,7=Sun)
%   - Maximum temperature and the day index
%   - Mean temperature (2 decimal places)
%   - Standard deviation (2 decimal places)
%
% Expected output:
%   === Weekly Temperature Report ===
%   Readings:  7
%   Min temp:  19.30 C on day 2
%   Max temp:  28.40 C on day 4
%   Mean temp: 23.97 C
%   Std dev:   3.12 C

% YOUR CODE HERE:


%% -----------------------------------------------------------------------
%  Exercise 2: Colon and linspace
% -----------------------------------------------------------------------
% 1. Create vector 'odds' of all odd integers from 1 to 19 using colon.
% 2. Create vector 'angles' of 7 equally-spaced angles 0..360 using linspace.
% 3. Compute sin_vals = sin of each angle (convert degrees to radians: * pi/180).
%    Round sin_vals to 4 decimal places using round(..., 4).
% 4. Print each vector with a label.
%
% Expected output:
%   Odd integers 1 to 19:
%       1    3    5    7    9   11   13   15   17   19
%   Angles (degrees):
%        0    60   120   180   240   300   360
%   sin values:
%       0.0000    0.8660    0.8660    0.0000   -0.8660   -0.8660   -0.0000

% YOUR CODE HERE:


%% -----------------------------------------------------------------------
%  Exercise 3: Element-wise Operations
% -----------------------------------------------------------------------
% Item prices and quantities in a shopping cart.
% DO NOT change these vectors.
prices    = [12.99, 5.50, 8.75, 22.00, 3.15];
quantities = [2, 10, 4, 1, 8];
%
% Compute:
%   totals      = element-wise price * quantity for each item
%   grand_total = sum of totals
%   discounted  = grand_total after 10% discount
%
% Print a receipt table (see expected output).
%
% Expected output:
%   === Shopping Receipt ===
%   Item  Price  Qty  Total
%   1     12.99  2    25.98
%   2      5.50  10   55.00
%   3      8.75  4    35.00
%   4     22.00  1    22.00
%   5      3.15  8    25.20
%   Grand total: 163.18
%   After 10% discount: 146.86

% YOUR CODE HERE:
