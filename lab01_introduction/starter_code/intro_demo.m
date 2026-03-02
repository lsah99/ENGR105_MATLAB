%% intro_demo.m — Lab 01: Introduction to MATLAB
% Run this script (F5 or Run button) to see MATLAB basics in action.
% Each section can be run independently with Ctrl+Enter.
%
% Author : YOUR NAME HERE
% Student ID : YOUR ID HERE
% Date   : YYYY-MM-DD

%% -----------------------------------------------------------------------
%  SECTION 1: MATLAB as a Calculator
% -----------------------------------------------------------------------
fprintf('=== Section 1: MATLAB as a Calculator ===\n\n')

disp(2 + 3)           % Addition      -> 5
disp(10 - 4)          % Subtraction   -> 6
disp(6 * 7)           % Multiplication-> 42
disp(20 / 4)          % Division      -> 5
disp(2 ^ 8)           % Power         -> 256
disp(sqrt(81))        % Square root   -> 9
disp(abs(-15))        % Absolute val  -> 15

%% -----------------------------------------------------------------------
%  SECTION 2: Variables
% -----------------------------------------------------------------------
fprintf('\n=== Section 2: Variables ===\n\n')

x = 5
y = 3
z = x + y             % z should be 8

radius = 7;           % semicolon suppresses output
area   = pi * radius^2;
fprintf('Circle area (radius=7): %.4f\n', area)

%% -----------------------------------------------------------------------
%  SECTION 3: Built-in Constants and Functions
% -----------------------------------------------------------------------
fprintf('\n=== Section 3: Built-in Constants and Functions ===\n\n')

fprintf('pi       = %.8f\n', pi)
fprintf('e        = %.8f\n', exp(1))
fprintf('sin(pi/2)= %.4f\n', sin(pi/2))
fprintf('cos(0)   = %.4f\n', cos(0))
fprintf('log(e)   = %.4f\n', log(exp(1)))
fprintf('log10(100)=%.4f\n', log10(100))
fprintf('ceil(4.2)= %d\n',   ceil(4.2))
fprintf('floor(4.9)=%d\n',   floor(4.9))
fprintf('round(4.5)=%d\n',   round(4.5))
fprintf('mod(10,3)= %d\n',   mod(10,3))

%% -----------------------------------------------------------------------
%  SECTION 4: Workspace Inspection
% -----------------------------------------------------------------------
fprintf('\n=== Section 4: Workspace ===\n\n')
fprintf('Use ''whos'' in the Command Window to see all variables.\n')
whos
