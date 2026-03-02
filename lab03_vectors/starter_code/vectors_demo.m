%% vectors_demo.m — Lab 03: Vectors in MATLAB
% Run this script (F5) to explore vector creation, indexing,
% element-wise operations, and aggregate functions.
% Each section can be run independently with Ctrl+Enter.
%
% Author : YOUR NAME HERE
% Student ID : YOUR ID HERE
% Date   : YYYY-MM-DD

%% -----------------------------------------------------------------------
%  SECTION 1: Creating Vectors
% -----------------------------------------------------------------------
fprintf('=== Section 1: Creating Vectors ===\n\n')

% Row vector
row = [10, 20, 30, 40, 50];
fprintf('Row vector:\n')
disp(row)
fprintf('size:   %d x %d\n', size(row,1), size(row,2))
fprintf('length: %d\n', length(row))
fprintf('numel:  %d\n', numel(row))

% Column vector
col = [10; 20; 30; 40; 50];
fprintf('\nColumn vector:\n')
disp(col)
fprintf('size:   %d x %d\n', size(col,1), size(col,2))

% Transpose
row2 = col';
fprintf('\nTranspose of col (should be row):\n')
disp(row2)

col2 = row';
fprintf('\nTranspose of row (should be col):\n')
disp(col2)

%% -----------------------------------------------------------------------
%  SECTION 2: The Colon Operator and linspace
% -----------------------------------------------------------------------
fprintf('\n=== Section 2: Colon Operator and linspace ===\n\n')

% Basic colon sequences
a = 1:5;
fprintf('1:5 = ')
disp(a)

b = 1:2:11;
fprintf('1:2:11 = ')
disp(b)

c = 0:0.25:1;
fprintf('0:0.25:1 = ')
disp(c)

d = 10:-2:0;
fprintf('10:-2:0 = ')
disp(d)

% linspace
e = linspace(0, 1, 6);
fprintf('\nlinspace(0,1,6) = ')
disp(e)

f = linspace(0, 360, 5);
fprintf('linspace(0,360,5) = ')
disp(f)

% Length check
fprintf('\nlength(1:100) = %d\n', length(1:100))
fprintf('length(linspace(0,1,1000)) = %d\n', length(linspace(0,1,1000)))

%% -----------------------------------------------------------------------
%  SECTION 3: Indexing and Slicing
% -----------------------------------------------------------------------
fprintf('\n=== Section 3: Indexing and Slicing ===\n\n')

v = [4, 8, 15, 16, 23, 42];
fprintf('v = ')
disp(v)

% Single element access
fprintf('v(1)   = %d\n', v(1))
fprintf('v(end) = %d\n', v(end))
fprintf('v(3)   = %d\n', v(3))

% Slices
fprintf('\nv(2:4) = ')
disp(v(2:4))

fprintf('v(end-1:end) = ')
disp(v(end-1:end))

fprintf('v(1:2:end) = ')
disp(v(1:2:end))

% Reverse
fprintf('v(end:-1:1) = ')
disp(v(end:-1:1))

% Multiple index access
fprintf('v([1 3 5]) = ')
disp(v([1, 3, 5]))

% Modification
v(3) = 99;
fprintf('\nAfter v(3)=99:\nv = ')
disp(v)

v(2:4) = 0;
fprintf('\nAfter v(2:4)=0:\nv = ')
disp(v)

% Growing a vector by assignment beyond current length
w = [1 2 3];
w(6) = 10;
fprintf('\nGrow w=[1 2 3] by setting w(6)=10:\nw = ')
disp(w)

%% -----------------------------------------------------------------------
%  SECTION 4: Element-wise Operations
% -----------------------------------------------------------------------
fprintf('\n=== Section 4: Element-wise Operations ===\n\n')

aa = [1, 2, 3, 4, 5];
bb = [10, 20, 30, 40, 50];

fprintf('a = ')
disp(aa)
fprintf('b = ')
disp(bb)

% Scalar operations
fprintf('\na + 10 = ')
disp(aa + 10)

fprintf('a * 3 = ')
disp(aa * 3)

fprintf('a .^ 2 = ')
disp(aa .^ 2)

% Element-wise operations
fprintf('\na .* b = ')
disp(aa .* bb)

fprintf('b ./ a = ')
disp(bb ./ aa)

fprintf('a .^ b = ')
disp(aa .^ bb)

% Practical: distances from origin
x = [0, 1, 3, 6];
y = [0, 1, 4, 8];
distances = sqrt(x.^2 + y.^2);
fprintf('\nDistances from origin for (x,y) pairs:\n')
fprintf('  x = '); disp(x)
fprintf('  y = '); disp(y)
fprintf('  distances = '); disp(distances)

% Matrix multiply vs element-wise
u     = [1 2 3];
w_vec = [4; 5; 6];
dot_product = u * w_vec;
fprintf('\nDot product u*w (matrix): %d\n', dot_product)
ew_product = u .* w_vec';
fprintf('Element-wise u.*w'' = ')
disp(ew_product)

%% -----------------------------------------------------------------------
%  SECTION 5: Common Vector Functions
% -----------------------------------------------------------------------
fprintf('\n=== Section 5: Common Vector Functions ===\n\n')

vv = [3, 1, 4, 1, 5, 9, 2, 6, 5, 3];
fprintf('v = ')
disp(vv)

% Aggregates
fprintf('sum(v)    = %g\n', sum(vv))
fprintf('prod(v)   = %g\n', prod(vv))
fprintf('min(v)    = %g\n', min(vv))
fprintf('max(v)    = %g\n', max(vv))
fprintf('mean(v)   = %.4f\n', mean(vv))
fprintf('median(v) = %.4f\n', median(vv))
fprintf('std(v)    = %.4f\n', std(vv))

% Min/max with index
[mn, mi]   = min(vv);
[mx, mxi]  = max(vv);
fprintf('\nmin value=%d at index %d\n', mn, mi)
fprintf('max value=%d at index %d\n', mx, mxi)

% Sorting
fprintf('\nsort ascending:  ')
disp(sort(vv))
fprintf('sort descending: ')
disp(sort(vv, 'descend'))

% Cumulative sum
fprintf('cumsum: ')
disp(cumsum(vv))

% Differences
fprintf('diff:   ')
disp(diff(vv))

% Unique elements
fprintf('unique: ')
disp(unique(vv))

% find
idx = find(vv > 4);
fprintf('\nIndices where v > 4: ')
disp(idx)
fprintf('Values where v > 4:  ')
disp(vv(idx))
