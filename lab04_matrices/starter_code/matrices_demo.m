%% matrices_demo.m — Lab 04: Matrices
% Complete demonstration of MATLAB matrix operations.
%
% Topics covered:
%   Section 1: Creating matrices with literal syntax
%   Section 2: Special matrices (zeros, ones, eye, rand, randn, magic)
%   Section 3: Indexing — single elements, rows, columns, sub-matrices
%   Section 4: Matrix vs element-wise arithmetic
%   Section 5: Useful matrix functions (det, inv, trace, rank, diag, sum)
%   Section 6: Solving linear systems with the backslash operator
%
% Run this script in its entirety, then compare the output to
% expected_output/demo_output.txt
%
% Author: Lab 04 Demo
% Course: MATLAB Fundamentals

clear; clc;
fprintf('========================================\n')
fprintf('     Lab 04: MATRICES — DEMO SCRIPT     \n')
fprintf('========================================\n\n')

% =========================================================
%% Section 1: Creating Matrices
% =========================================================
fprintf('--- Section 1: Creating Matrices ---\n\n')

% Row elements separated by spaces (or commas); rows separated by semicolons.
% This is the same syntax you use for row vectors, extended to 2D.
A = [1 2 3; 4 5 6; 7 8 9];
fprintf('A = [1 2 3; 4 5 6; 7 8 9]:\n')
disp(A)

% A matrix with non-trivial values
B = [10 20 30 40; 50 60 70 80];
fprintf('B = [10 20 30 40; 50 60 70 80]:\n')
disp(B)

% Query the number of rows and columns separately
fprintf('size(A,1) = %d   (number of rows)\n',    size(A, 1))
fprintf('size(A,2) = %d   (number of columns)\n', size(A, 2))

% Unpack both dimensions at once — very common pattern
[rows, cols] = size(B);
fprintf('B is %d x %d\n', rows, cols)

% numel gives the total element count
fprintf('numel(A) = %d  (total elements in A)\n\n', numel(A))

% =========================================================
%% Section 2: Special Matrices
% =========================================================
fprintf('--- Section 2: Special Matrices ---\n\n')

% zeros(m, n) — pre-allocation workhorse
Z = zeros(3, 4);
fprintf('zeros(3, 4):\n')
disp(Z)

% ones(m, n)
O = ones(2, 5);
fprintf('ones(2, 5):\n')
disp(O)

% eye(n) — identity matrix (I * A = A for any compatible A)
I3 = eye(3);
fprintf('eye(3) — identity matrix:\n')
disp(I3)

% rand(m, n) — uniform random in [0, 1]
% NOTE: your values will differ from expected_output because rand is random.
% Use: rng(42) before rand() to get reproducible results.
rng(42);   % fix the random seed for reproducibility
R = rand(3, 3);
fprintf('rand(3,3) with seed 42:\n')
disp(R)

% randn(m, n) — normal (Gaussian) random, mean=0, std=1
rng(42);
N = randn(3, 3);
fprintf('randn(3,3) with seed 42:\n')
disp(N)

% magic(n) — rows, columns, both diagonals all sum to same value
M = magic(3);
fprintf('magic(3):\n')
disp(M)
fprintf('Row sums (should all be 15):    %d  %d  %d\n', sum(M, 2))
fprintf('Column sums (should all be 15): %d  %d  %d\n', sum(M, 1))
fprintf('Main diag sum: %d\n', sum(diag(M)))
fprintf('Anti-diag sum: %d\n\n', sum(diag(fliplr(M))))

% =========================================================
%% Section 3: Indexing Matrices
% =========================================================
fprintf('--- Section 3: Indexing Matrices ---\n\n')

A = [1 2 3; 4 5 6; 7 8 9];
fprintf('Working matrix A:\n')
disp(A)

% Single element: A(row, col) — always 1-based
fprintf('A(1,1) = %d   (top-left)\n',    A(1,1))
fprintf('A(2,3) = %d   (row 2, col 3)\n', A(2,3))
fprintf('A(end,end) = %d  (bottom-right)\n\n', A(end,end))

% Entire rows and columns using colon ':'
% The colon alone means "all indices in this dimension"
fprintf('Row 2  of A:  '); disp(A(2, :))
fprintf('Col 3  of A:\n');  disp(A(:, 3))

% Sub-matrix extraction: A(rowRange, colRange)
fprintf('Top-left 2x2 sub-matrix  A(1:2, 1:2):\n')
disp(A(1:2, 1:2))

fprintf('Bottom-right 2x2 sub-matrix  A(end-1:end, end-1:end):\n')
disp(A(end-1:end, end-1:end))

% Middle column (col 2), rows 1 to 2
fprintf('A(1:2, 2) — first two entries of column 2:\n')
disp(A(1:2, 2))

% Modifying a row
A_mod = A;                     % work on a copy
A_mod(1, :) = [0 0 0];
fprintf('After A(1,:) = [0 0 0]:\n')
disp(A_mod)

% Modifying a single element
A_mod(3, 3) = 99;
fprintf('After A(3,3) = 99:\n')
disp(A_mod)

% Colon alone flattens the matrix into a column vector (column-major order!)
v = A(:);
fprintf('A(:) — all elements as column vector (column-major order):\n')
disp(v')   % display as row for compactness

% =========================================================
%% Section 4: Matrix vs Element-Wise Arithmetic
% =========================================================
fprintf('--- Section 4: Matrix vs Element-Wise Arithmetic ---\n\n')

% KEY CONCEPT:
%   *  /  ^    → matrix (linear algebra) operations
%   .* ./ .^   → element-wise operations (operate on matching elements)
%
% Addition and subtraction are ALWAYS element-wise.

A = [1 2; 3 4];
B = [5 6; 7 8];
fprintf('A =\n'); disp(A)
fprintf('B =\n'); disp(B)

% Addition: same as element-wise (only one interpretation exists)
fprintf('A + B:\n'); disp(A + B)
fprintf('A - B:\n'); disp(A - B)

% Matrix multiplication: C(i,j) = sum over k of A(i,k)*B(k,j)
% (i.e., row of A dotted with column of B)
fprintf('A * B  (matrix multiplication — row dot column):\n')
disp(A * B)

% Element-wise multiplication: C(i,j) = A(i,j) * B(i,j)
fprintf('A .* B (element-wise — matching elements multiplied):\n')
disp(A .* B)

% Matrix power: A^2 = A * A  (matrix multiply by itself)
fprintf('A ^ 2  (A * A):\n')
disp(A ^ 2)

% Element-wise power: each element squared independently
fprintf('A .^ 2 (each element squared):\n')
disp(A .^ 2)

% Transpose: swap rows and columns
fprintf("A' (transpose):\n")
disp(A')

% Scalar operations broadcast across all elements
fprintf('A * 10 (scalar scales every element):\n')
disp(A * 10)

fprintf('A + 100:\n')
disp(A + 100)

% Element-wise division
C = [10 20; 30 40];
D = [2  4;  5  8];
fprintf('C ./ D (element-wise division):\n')
disp(C ./ D)

% Showing why dimension must match for matrix multiply:
fprintf('Attempting 3x2 * 3x2 matrix multiply causes error.\n')
fprintf('(Skipping to avoid crashing script — try it yourself!)\n\n')

% =========================================================
%% Section 5: Useful Matrix Functions
% =========================================================
fprintf('--- Section 5: Useful Matrix Functions ---\n\n')

% Use a well-conditioned 3x3 matrix (non-singular, det != 0)
A = [2 1 3; 0 5 2; 1 3 4];
fprintf('Matrix A:\n')
disp(A)

% det: determinant — tells us if the matrix is invertible
d = det(A);
fprintf('det(A) = %.4f\n', d)

% trace: sum of diagonal elements (equals sum of eigenvalues)
t = trace(A);
fprintf('trace(A) = %d  (sum of diagonal: 2+5+4)\n', t)

% rank: number of linearly independent rows (or columns)
r = rank(A);
fprintf('rank(A) = %d  (full rank — all 3 rows are independent)\n\n', r)

% inv: matrix inverse.  A * inv(A) = I (identity)
Ainv = inv(A);
fprintf('inv(A):\n')
disp(Ainv)

% Verify: product should be identity (floating-point may leave tiny residuals)
product = A * Ainv;
fprintf('A * inv(A)  (should be identity):\n')
disp(round(product))   % round() removes floating-point noise like 1.4e-16

% sum along columns (dim 1) vs rows (dim 2)
fprintf('sum(A, 1) — sum down each COLUMN:\n');  disp(sum(A, 1))
fprintf('sum(A, 2) — sum across each ROW:\n');   disp(sum(A, 2))

% max/min work column-wise by default
fprintf('max(A) — max of each column: '); disp(max(A))

% To get the overall max/min, flatten to vector first with (:)
fprintf('max(A(:)) = %d   (global maximum)\n', max(A(:)))
fprintf('min(A(:)) = %d   (global minimum)\n\n', min(A(:)))

% diag with matrix argument: extract the main diagonal
d_vec = diag(A);
fprintf('diag(A) — main diagonal as vector: '); disp(d_vec')

% diag with vector argument: build a diagonal matrix
D = diag([10 20 30]);
fprintf('diag([10 20 30]) — diagonal matrix:\n')
disp(D)

% Demonstrating a SINGULAR matrix (det = 0, no inverse)
S = [1 2 3; 4 5 6; 7 8 9];
fprintf('Singular matrix S = [1 2 3; 4 5 6; 7 8 9]:\n')
disp(S)
fprintf('det(S)  = %.2e  (effectively zero)\n', det(S))
fprintf('rank(S) = %d    (only 2 independent rows)\n', rank(S))
fprintf('(Skipping inv(S) — would give Inf/warning for singular matrix)\n\n')

% tril and triu: extract triangular parts
fprintf('tril(A) — lower triangular:\n')
disp(tril(A))
fprintf('triu(A) — upper triangular:\n')
disp(triu(A))

% =========================================================
%% Section 6: Solving Linear Systems
% =========================================================
fprintf('--- Section 6: Solving Linear Systems ---\n\n')

% THEORY:
%   Given: A * x = b
%   Goal:  find x
%
%   Option 1: x = inv(A) * b   — explicit inverse (slower, less stable)
%   Option 2: x = A \ b        — backslash (uses Gaussian elimination, PREFERRED)
%
% The backslash operator is the standard way to solve linear systems in MATLAB.

fprintf('System of equations:\n')
fprintf('   2x +  y + 3z = 13\n')
fprintf('   0x + 5y + 2z = 11\n')
fprintf('    x + 3y + 4z = 14\n\n')

A = [2 1 3; 0 5 2; 1 3 4];
b = [13; 11; 14];    % b must be a COLUMN vector

fprintf('Coefficient matrix A:\n')
disp(A)
fprintf('Right-hand side b:\n')
disp(b)

% Backslash operator: A\b
x = A \ b;
fprintf('Solution x = A\\b:\n')
fprintf('  x = %.4f\n', x(1))
fprintf('  y = %.4f\n', x(2))
fprintf('  z = %.4f\n\n', x(3))

% Verification: compute the residual vector
residual = A * x - b;
fprintf('Residual A*x - b (should be near zero):\n')
disp(residual)
fprintf('Max |residual| = %.2e\n\n', max(abs(residual)))

% For comparison, explicitly using inv():
x_inv = inv(A) * b;
fprintf('Same result with inv(A)*b:\n')
fprintf('  x = %.4f,  y = %.4f,  z = %.4f\n\n', x_inv(1), x_inv(2), x_inv(3))

% A simpler 2x2 example to verify by hand:
fprintf('2x2 example: 3x + 2y = 8,  x - 4y = -6\n')
A2 = [3  2; 1 -4];
b2 = [8; -6];
x2 = A2 \ b2;
fprintf('Solution: x = %.4f,  y = %.4f\n', x2(1), x2(2))
fprintf('Verify:   3(%.4f) + 2(%.4f) = %.4f  (expect 8)\n',   x2(1), x2(2), 3*x2(1)+2*x2(2))
fprintf('Verify:    (%.4f) - 4(%.4f) = %.4f  (expect -6)\n\n', x2(1), x2(2), x2(1)-4*x2(2))

% =========================================================
fprintf('========================================\n')
fprintf('        Demo complete! Well done.       \n')
fprintf('========================================\n')
fprintf('Now open exercises.m and complete the three exercises.\n')
