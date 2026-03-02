%% loops_demo.m — Lab 06: Loops
% Complete demonstration of MATLAB loop constructs.
%
% Topics covered:
%   Section 1: for loops — ranges, vectors, cell arrays
%   Section 2: while loops — countdown, convergence, accumulation
%   Section 3: break and continue — flow control within loops
%   Section 4: Nested loops — multiplication table, matrix building
%   Section 5: Pre-allocation — performance best practice
%   Section 6: Collatz sequence — while loop application
%
% Run this script end-to-end and compare output to:
%   expected_output/demo_output.txt
%
% Author: Lab 06 Demo
% Course: MATLAB Fundamentals

clear; clc;
fprintf('========================================\n')
fprintf('     Lab 06: LOOPS — DEMO SCRIPT        \n')
fprintf('========================================\n\n')

% =========================================================
%% Section 1: for Loops
% =========================================================
fprintf('--- Section 1: for Loops ---\n\n')

% SYNTAX:
%   for variable = sequence
%       % body: executes once per element in sequence
%   end
%
% 'sequence' is usually a range like 1:n, but can be any vector.
% The loop variable takes each value in the sequence in turn.

% Basic index loop
fprintf('Counting 1 to 5:\n')
for i = 1:5
    fprintf('  i = %d\n', i)
end
fprintf('\n')

% Sum 1 through 100 using accumulator pattern
% (Classic check: should match 100*101/2 = 5050 by Gauss's formula)
total = 0;
for i = 1:100
    total = total + i;
end
fprintf('Sum of 1 to 100 = %d\n', total)
fprintf('Gauss formula:   %d\n\n', 100*101/2)

% Non-unit step: step by 2 to get even numbers
fprintf('Even numbers 2 to 10 (step 2): ')
for k = 2:2:10
    fprintf('%d ', k)
end
fprintf('\n\n')

% Countdown: use negative step
fprintf('Countdown from 5: ')
for k = 5:-1:1
    fprintf('%d ', k)
end
fprintf('Liftoff!\n\n')

% Iterating over an explicit vector (not just a range)
primes_list = [2, 3, 5, 7, 11, 13, 17];
fprintf('First 7 primes and their squares:\n')
for p = primes_list
    fprintf('  %2d^2 = %3d\n', p, p^2)
end
fprintf('\n')

% Iterating over a cell array (use index, not direct iteration)
fruits = {'apple', 'banana', 'cherry', 'date'};
fprintf('Fruit list:\n')
for i = 1:length(fruits)
    fprintf('  %d. %s\n', i, fruits{i})
end
fprintf('\n')

% Accumulate a result vector using pre-allocation
n = 8;
squares = zeros(1, n);     % pre-allocate: much faster for large n
for i = 1:n
    squares(i) = i^2;
end
fprintf('First %d perfect squares: ', n)
fprintf('%d ', squares)
fprintf('\n\n')

% =========================================================
%% Section 2: while Loops
% =========================================================
fprintf('--- Section 2: while Loops ---\n\n')

% SYNTAX:
%   while condition
%       % body: executes as long as condition is true
%   end
%
% CRITICAL: update the condition variable inside the loop!
% Forgetting this causes an infinite loop. Press Ctrl+C to stop.

% Classic countdown
fprintf('while countdown:\n')
count = 5;
while count > 0
    fprintf('  %d\n', count)
    count = count - 1;    % must decrement to avoid infinite loop
end
fprintf('  Blast off!\n\n')

% Find the first power of 2 that exceeds 1000
power_val = 1;
exp_val = 0;
while power_val <= 1000
    exp_val = exp_val + 1;
    power_val = power_val * 2;
end
fprintf('First 2^n > 1000:  2^%d = %d\n\n', exp_val, power_val)

% Find how many terms of 1 + 1/2 + 1/3 + ... are needed to exceed 5
partial_sum = 0;
terms = 0;
while partial_sum <= 5
    terms = terms + 1;
    partial_sum = partial_sum + 1/terms;
end
fprintf('Harmonic series: need %d terms to exceed 5.0 (sum = %.6f)\n\n', ...
        terms, partial_sum)

% Newton-Raphson: find sqrt(N) iteratively
N = 144;
x = N / 2;       % starting guess
tol = 1e-10;
iter_count = 0;
while abs(x^2 - N) > tol
    x = (x + N/x) / 2;
    iter_count = iter_count + 1;
end
fprintf('Newton-Raphson sqrt(%d):\n', N)
fprintf('  Result:      %.10f\n', x)
fprintf('  MATLAB sqrt: %.10f\n', sqrt(N))
fprintf('  Iterations:  %d\n\n', iter_count)

% =========================================================
%% Section 3: break and continue
% =========================================================
fprintf('--- Section 3: break and continue ---\n\n')

% BREAK: immediately exits the innermost loop
% CONTINUE: skips to the next iteration

% continue: skip multiples of 3
fprintf('Numbers 1-15 that are NOT divisible by 3:\n  ')
for k = 1:15
    if mod(k, 3) == 0
        continue    % jump to next k
    end
    fprintf('%d ', k)
end
fprintf('\n\n')

% break: stop at the first prime above 50
fprintf('First prime > 50:\n')
for n = 51:200
    is_prime = true;
    for d = 2:floor(sqrt(n))
        if mod(n, d) == 0
            is_prime = false;
            break    % exits the INNER loop only
        end
    end
    if is_prime
        fprintf('  Found: %d\n\n', n)
        break    % exit the OUTER loop
    end
end

% continue: compute sum of only positive elements
values = [4, -3, 7, 0, -1, 2, -8, 5, 3];
pos_sum = 0;
pos_count = 0;
for v = values
    if v <= 0
        continue    % skip non-positive
    end
    pos_sum = pos_sum + v;
    pos_count = pos_count + 1;
end
fprintf('Array: '); fprintf('%d ', values); fprintf('\n')
fprintf('Sum of %d positive elements: %d\n\n', pos_count, pos_sum)

% break in while: exit when condition met
fprintf('First element of rand array exceeding 0.9:\n')
rng(100);
found_idx = -1;
found_val = NaN;
idx = 0;
while true     % deliberate infinite loop — controlled by break
    idx = idx + 1;
    val = rand();
    if val > 0.9
        found_idx = idx;
        found_val = val;
        break
    end
end
fprintf('  Element %d = %.4f > 0.9\n\n', found_idx, found_val)

% =========================================================
%% Section 4: Nested Loops
% =========================================================
fprintf('--- Section 4: Nested Loops ---\n\n')

% The inner loop runs completely for every single iteration of the outer loop.
% Total iterations = (outer count) * (inner count)

% Multiplication table
n = 6;
fprintf('%dx%d Multiplication Table:\n', n, n)
fprintf('   |')
for j = 1:n
    fprintf('%4d', j)
end
fprintf('\n---+')
for j = 1:n
    fprintf('----')
end
fprintf('\n')

for i = 1:n
    fprintf('%2d |', i)
    for j = 1:n
        fprintf('%4d', i*j)
    end
    fprintf('\n')
end
fprintf('\n')

% Build i+j matrix using nested loops (pre-allocate first!)
m = 4;
M = zeros(m, m);    % pre-allocate the full matrix
for i = 1:m
    for j = 1:m
        M(i,j) = i + j;
    end
end
fprintf('Matrix M where M(i,j) = i+j (4x4):\n')
disp(M)

% Build a checkerboard pattern
fprintf('4x4 Checkerboard (1=black, 0=white):\n')
C = zeros(4, 4);
for i = 1:4
    for j = 1:4
        if mod(i+j, 2) == 0
            C(i,j) = 1;
        end
    end
end
disp(C)

% Distance matrix: D(i,j) = |i - j|
fprintf('Distance matrix D where D(i,j) = |i-j| (5x5):\n')
sz = 5;
D = zeros(sz, sz);
for i = 1:sz
    for j = 1:sz
        D(i,j) = abs(i - j);
    end
end
disp(D)

% =========================================================
%% Section 5: Pre-allocation
% =========================================================
fprintf('--- Section 5: Pre-allocation ---\n\n')

% RULE: ALWAYS pre-allocate arrays before filling them in a loop.
% REASON: Appending to an array forces MATLAB to copy the entire array to
%         new memory on every iteration. For n elements, that is O(n^2) work.
%         Pre-allocating reserves all memory upfront: O(n) work.

n = 30000;

% Method 1: BAD — grow the array dynamically
tic
v_slow = [];
for i = 1:n
    v_slow(end+1) = i^2;    % copies entire array each time!
end
t_slow = toc;

% Method 2: GOOD — pre-allocate then fill
tic
v_fast = zeros(1, n);       % reserve memory once
for i = 1:n
    v_fast(i) = i^2;        % direct indexed assignment
end
t_fast = toc;

fprintf('Dynamic growth   (%d elements): %.4f s\n', n, t_slow)
fprintf('Pre-allocation   (%d elements): %.4f s\n', n, t_fast)
if t_fast > 0
    fprintf('Speedup ratio:   %.1fx\n', t_slow / t_fast)
end
fprintf('Results identical: %s\n\n', mat2str(isequal(v_slow, v_fast)))

% Pre-allocating a matrix
rows = 50;
cols = 80;
M = zeros(rows, cols);
for i = 1:rows
    for j = 1:cols
        M(i,j) = sin(i/rows * pi) * cos(j/cols * pi);
    end
end
fprintf('Filled %dx%d matrix with sin*cos values.\n', rows, cols)
fprintf('Center element M(%d,%d) = %.4f\n\n', rows/2, cols/2, M(rows/2, cols/2))

% NaN pre-allocation: when 0 is a meaningful value
data = [4, -2, 9, -1, 16, 0, 25];
result = nan(1, length(data));    % NaN = "not yet computed"
for i = 1:length(data)
    if data(i) > 0
        result(i) = sqrt(data(i));
    end
    % negative/zero data: result stays as NaN
end
fprintf('sqrt of positives (NaN for non-positive):\n')
disp(result)

% =========================================================
%% Section 6: Collatz Sequence
% =========================================================
fprintf('--- Section 6: Collatz Sequence ---\n\n')

% The Collatz conjecture (1937, still unproven):
%   Starting from any positive integer n:
%     If n is even:  n = n / 2
%     If n is odd:   n = 3n + 1
%   Repeat until n = 1.
% It is conjectured (but not proven) that this always terminates.

start_val = 27;
n = start_val;
seq = n;       % grow dynamically — we don't know the length
steps = 0;

while n ~= 1
    if mod(n, 2) == 0
        n = n / 2;
    else
        n = 3*n + 1;
    end
    seq(end+1) = n;
    steps = steps + 1;
end

fprintf('Collatz sequence starting at %d:\n', start_val)
fprintf('  Steps to reach 1: %d\n', steps)
fprintf('  Maximum value:    %d\n', max(seq))
fprintf('  Sequence length:  %d values\n\n', length(seq))

% Print first 15 values
fprintf('  First 15 values: ')
fprintf('%d ', seq(1:min(15, end)))
if length(seq) > 15
    fprintf('...')
end
fprintf('\n\n')

% Tabulate stopping times for various starting values
fprintf('Starting  Steps\n')
fprintf('--------  -----\n')
test_starts = [1, 2, 3, 6, 10, 15, 27];
for s = test_starts
    n = s;
    cnt = 0;
    while n ~= 1
        if mod(n,2) == 0
            n = n/2;
        else
            n = 3*n+1;
        end
        cnt = cnt + 1;
    end
    fprintf('%8d  %5d\n', s, cnt)
end

fprintf('\n')

% =========================================================
fprintf('========================================\n')
fprintf('       Loops demo complete!             \n')
fprintf('========================================\n')
fprintf('Now open exercises.m and complete all four exercises.\n')
