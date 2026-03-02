%% functions_demo.m — Lab 07: Functions in MATLAB
% =========================================================
% This script demonstrates five helper functions defined at
% the bottom of this file:
%
%   circleArea(r)              — area of a circle
%   celsiusToFahrenheit(C)     — temperature conversion
%   statsReport(v)             — min, max, range of a vector
%   isPrime_custom(n)          — primality test
%   factorialRecursive(n)      — n! via recursion
%
% It also demonstrates anonymous functions using @(x) syntax.
%
% HOW TO RUN:  Press F5 (Run) with this file open in the Editor,
%              or type  run('functions_demo.m')  in the Command Window.
% =========================================================

fprintf('========================================\n')
fprintf(' Lab 07: Functions Demo\n')
fprintf('========================================\n\n')

%% --------------------------------------------------------
%% Section 1: circleArea
%% --------------------------------------------------------
fprintf('--- Section 1: circleArea ---\n')

r1 = 5;
A1 = circleArea(r1);
fprintf('Circle area (r=%d): %.4f\n', r1, A1)

r2 = 10;
A2 = circleArea(r2);
fprintf('Circle area (r=%d): %.4f\n', r2, A2)

fprintf('\n')

%% --------------------------------------------------------
%% Section 2: celsiusToFahrenheit
%% --------------------------------------------------------
fprintf('--- Section 2: celsiusToFahrenheit ---\n')

temps_C = [0, 100, -40, 37];
for k = 1:length(temps_C)
    C = temps_C(k);
    F = celsiusToFahrenheit(C);
    fprintf('%d C = %.1f F\n', C, F)
end

fprintf('\n')

%% --------------------------------------------------------
%% Section 3: statsReport
%% --------------------------------------------------------
fprintf('--- Section 3: statsReport ---\n')

data = [4, 8, 15, 16, 23, 42];
fprintf('Data: ')
fprintf('%d ', data)
fprintf('\n')

[mn, mx, rng] = statsReport(data);
fprintf('Min = %d, Max = %d, Range = %d\n', mn, mx, rng)

fprintf('\n')

%% --------------------------------------------------------
%% Section 4: isPrime_custom
%% --------------------------------------------------------
fprintf('--- Section 4: isPrime_custom ---\n')

candidates = [2, 17, 18, 1, 97];
for k = 1:length(candidates)
    n = candidates(k);
    if isPrime_custom(n)
        result = 'YES';
    else
        result = 'NO';
    end
    fprintf('%d is prime: %s\n', n, result)
end

fprintf('\n')

%% --------------------------------------------------------
%% Section 5: factorialRecursive
%% --------------------------------------------------------
fprintf('--- Section 5: factorialRecursive ---\n')

fact_inputs = [0, 1, 5, 10];
for k = 1:length(fact_inputs)
    n = fact_inputs(k);
    fprintf('%d! = %d\n', n, factorialRecursive(n))
end

fprintf('\n')

%% --------------------------------------------------------
%% Section 6: Anonymous Functions
%% --------------------------------------------------------
fprintf('--- Section 6: Anonymous Functions ---\n')

% Store simple computations as variables
doubler  = @(x) 2 * x;
squareFn = @(x) x .^ 2;

fprintf('Double of 7: %d\n', doubler(7))
fprintf('Square of 5: %d\n', squareFn(5))

% Apply anonymously to a vector — the .^ operator is essential
v = 1:5;
cubed = @(x) x .^ 3;
fprintf('Cubed vector: ')
fprintf('%d ', cubed(v))
fprintf('\n')

fprintf('\n')

% =========================================================
%  LOCAL FUNCTION DEFINITIONS
%  (All helper functions used by this script live below here.
%   MATLAB requires that local functions appear after all
%   script code in a .m file.)
% =========================================================

%% ---------------------------------------------------------
function A = circleArea(r)
%CIRCLEAREA  Compute the area of a circle.
%   A = circleArea(R) returns pi * R^2.
%
%   Example:
%     circleArea(5)  % returns 78.5398
%
    A = pi * r .^ 2;
end

%% ---------------------------------------------------------
function F = celsiusToFahrenheit(C)
%CELSIUSTOFAHRENHEIT  Convert Celsius to Fahrenheit.
%   F = celsiusToFahrenheit(C) returns 9/5*C + 32.
%
%   Examples:
%     celsiusToFahrenheit(0)    % 32
%     celsiusToFahrenheit(100)  % 212
%
    F = (9/5) * C + 32;
end

%% ---------------------------------------------------------
function [mn, mx, rng] = statsReport(v)
%STATSREPORT  Return basic statistics of a numeric vector.
%   [MN, MX, RNG] = statsReport(V) returns the minimum, maximum,
%   and range (max - min) of the elements in V.
%
%   Example:
%     [lo, hi, span] = statsReport([4 8 15 16 23 42])
%     % lo=4, hi=42, span=38
%
    mn  = min(v);
    mx  = max(v);
    rng = mx - mn;
end

%% ---------------------------------------------------------
function tf = isPrime_custom(n)
%ISPRIME_CUSTOM  Test whether a positive integer is prime.
%   TF = isPrime_custom(N) returns true if N is prime, false otherwise.
%   By definition 1 is NOT prime; 2 IS prime.
%
%   Algorithm: trial division up to sqrt(n).
%
%   Example:
%     isPrime_custom(17)  % true
%     isPrime_custom(18)  % false
%
    if n < 2
        tf = false;
        return
    end
    if n == 2
        tf = true;
        return
    end
    if mod(n, 2) == 0
        tf = false;
        return
    end
    % Trial division by odd numbers from 3 to sqrt(n)
    tf = true;
    for divisor = 3 : 2 : floor(sqrt(n))
        if mod(n, divisor) == 0
            tf = false;
            return
        end
    end
end

%% ---------------------------------------------------------
function f = factorialRecursive(n)
%FACTORIALRECURSIVE  Compute n-factorial recursively.
%   F = factorialRecursive(N) returns N! = N*(N-1)*...*1.
%   Base case: factorialRecursive(0) = 1.
%
%   Example:
%     factorialRecursive(5)   % 120
%     factorialRecursive(10)  % 3628800
%
    if n <= 0
        f = 1;                              % base case: 0! = 1
    else
        f = n * factorialRecursive(n - 1);  % recursive case
    end
end
