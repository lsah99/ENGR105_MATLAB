%% data_types_demo.m — Lab 02: Data Types in MATLAB
% Run this script (F5) to explore MATLAB's numeric, character,
% string, and logical data types.
% Each section can be run independently with Ctrl+Enter.
%
% Author : YOUR NAME HERE
% Student ID : YOUR ID HERE
% Date   : YYYY-MM-DD

%% -----------------------------------------------------------------------
%  SECTION 1: Numeric Types
% -----------------------------------------------------------------------
fprintf('=== Section 1: Numeric Types ===\n\n')

% Default type is double
a = 42;
fprintf('a = %d,  class = %s\n', a, class(a))

% Explicit integer cast
b = int32(42);
fprintf('b = %d,  class = %s\n', b, class(b))

% Compare memory usage
x_d = double(1000);
x_s = single(1000);
x_i = int32(1000);
fprintf('\nMemory comparison (use whos in Command Window):\n')
whos x_d x_s x_i

% Saturation behaviour of integer types
max_int8 = int8(127);
fprintf('\nint8(127) + int8(1) = %d  (saturates, not -128)\n', max_int8 + int8(1))

% Precision comparison
pi_double = pi;
pi_single = single(pi);
pi_int    = int32(pi);
fprintf('\npi as double: %.15f\n', pi_double)
fprintf('pi as single: %.8f\n',   pi_single)
fprintf('pi as int32 : %d\n',     pi_int)

% Type checking
fprintf('\nisa(pi_double, ''double'') = %d\n', isa(pi_double, 'double'))
fprintf('isa(pi_int,    ''int32'')  = %d\n',  isa(pi_int,    'int32'))
fprintf('isnumeric(pi_double)      = %d\n',   isnumeric(pi_double))

%% -----------------------------------------------------------------------
%  SECTION 2: Characters and Strings
% -----------------------------------------------------------------------
fprintf('\n=== Section 2: Characters and Strings ===\n\n')

% --- char arrays (single quotes) ---
c1 = 'Hello';
c2 = 'World';
fprintf('class of c1: %s\n', class(c1))
fprintf('c1 length:   %d\n', length(c1))
fprintf('c1(1):       %s\n', c1(1))
fprintf('c1(2:4):     %s\n', c1(2:4))

% Concatenation using []
c3 = [c1, ', ', c2, '!'];
fprintf('Concatenated: %s\n', c3)

% ASCII values
fprintf('ASCII of ''A'': %d\n', double('A'))
fprintf('Char from 65: %s\n',  char(65))

% --- string objects (double quotes, R2016b+) ---
fprintf('\n')
s1 = "MATLAB";
s2 = "is fun";
fprintf('class of s1: %s\n', class(s1))
fprintf('s1 length:   %d\n', strlength(s1))

% Concatenation using +
s3 = s1 + " " + s2;
fprintf('Concatenated string: %s\n', s3)

% String functions
fprintf('upper:    %s\n', upper(s1))
fprintf('lower:    %s\n', lower(s1))
fprintf('strtrim:  |%s|\n', strtrim("  hello  "))

% Comparison
fprintf('strcmp c1==''Hello'': %d\n', strcmp(c1, 'Hello'))
fprintf('s1 == "MATLAB":      %d\n', s1 == "MATLAB")

% contains, strsplit, strjoin
sentence = "the quick brown fox";
fprintf('contains ''quick'': %d\n', contains(sentence, 'quick'))
words    = strsplit(sentence);
fprintf('Word count: %d\n', length(words))
rejoined = strjoin(words, '-');
fprintf('Rejoined: %s\n', rejoined)

%% -----------------------------------------------------------------------
%  SECTION 3: Logical Values
% -----------------------------------------------------------------------
fprintf('\n=== Section 3: Logical Values ===\n\n')

% Logical literals
t = true;
f = false;
fprintf('class(true): %s\n', class(t))
fprintf('true = %d, false = %d\n', t, f)

% Relational operators
x = 7;
fprintf('\nx = %d\n', x)
fprintf('x > 5:  %d\n', x > 5)
fprintf('x == 7: %d\n', x == 7)
fprintf('x ~= 3: %d\n', x ~= 3)
fprintf('x <= 6: %d\n', x <= 6)

% Logical operators
a_l = true;
b_l = false;
fprintf('\na = true, b = false\n')
fprintf('a && b: %d\n', a_l && b_l)
fprintf('a || b: %d\n', a_l || b_l)
fprintf('~a:     %d\n', ~a_l)
fprintf('xor(a,b): %d\n', xor(a_l, b_l))

% Numeric truthiness
fprintf('\nlogical(0):   %d\n', logical(0))
fprintf('logical(42):  %d\n', logical(42))
fprintf('logical(-1):  %d\n', logical(-1))

% Combining conditions
age    = 20;
height = 175;
is_eligible = (age >= 18) && (height > 160);
fprintf('\nEligible (age>=18 AND height>160): %d\n', is_eligible)

%% -----------------------------------------------------------------------
%  SECTION 4: Formatted Output with fprintf
% -----------------------------------------------------------------------
fprintf('\n=== Section 4: Formatted Output ===\n\n')

% Basic specifiers
fprintf('Integer:     %d\n',   42)
fprintf('Float:       %f\n',   3.14159)
fprintf('2 decimals:  %.2f\n', 3.14159)
fprintf('Scientific:  %e\n',   0.000123)
fprintf('String:      %s\n',   'hello')
fprintf('Percent:     100%%\n')

% Width and alignment
fprintf('\n--- Column alignment ---\n')
fprintf('%10s %10s %10s\n', 'Name', 'Score', 'Grade')
fprintf('%10s %10.2f %10s\n', 'Alice', 95.678, 'A')
fprintf('%10s %10.2f %10s\n', 'Bob',   82.3,   'B')
fprintf('%10s %10.2f %10s\n', 'Carol', 77.1,   'C')

% Tab separation
fprintf('\nName\tAge\tCity\n')
fprintf('Alice\t20\tBoston\n')
fprintf('Bob\t25\tDenver\n')

% Multiple values in one call
name  = 'MATLAB';
major = 'R2023a';
year  = 2023;
fprintf('\nProduct: %s version %s released in %d\n', name, major, year)
