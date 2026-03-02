%% control_flow_demo.m — Lab 05: Control Flow
% Complete demonstration of MATLAB conditional branching.
%
% Topics covered:
%   Section 1: if / elseif / else — syntax and trace-through
%   Section 2: Combining conditions with &&, ||, ~
%   Section 3: Grade classifier — real-world elseif chain
%   Section 4: switch/case with strings
%   Section 5: switch/case with numeric codes
%
% Run this script end-to-end and compare output to:
%   expected_output/demo_output.txt
%
% Author: Lab 05 Demo
% Course: MATLAB Fundamentals

clear; clc;
fprintf('==========================================\n')
fprintf('  Lab 05: CONTROL FLOW — DEMO SCRIPT     \n')
fprintf('==========================================\n\n')

% =========================================================
%% Section 1: if / elseif / else
% =========================================================
fprintf('--- Section 1: if / elseif / else ---\n\n')

% SYNTAX REVIEW:
%   if <condition>
%       <statements>
%   elseif <condition>
%       <statements>
%   else
%       <statements>
%   end
%
% - Only ONE branch executes — the first one whose condition is TRUE.
% - MATLAB treats any non-zero scalar as TRUE, zero as FALSE.
% - end is required; you CANNOT omit it.

temp = 22;
fprintf('Temperature: %d C\n', temp)

if temp < 0
    description = 'freezing';
elseif temp < 10
    description = 'cold';
elseif temp < 20
    description = 'cool';
elseif temp < 30
    description = 'warm';
else
    description = 'hot';
end

fprintf('Description: %s\n\n', description)

% Trace through multiple values to see all branches fire:
fprintf('Tracing through multiple temperatures:\n')
temp_list = [-5, 0, 5, 15, 22, 35];

for i = 1:length(temp_list)
    t = temp_list(i);

    if t < 0
        label = 'freezing';
    elseif t < 10
        label = 'cold';
    elseif t < 20
        label = 'cool';
    elseif t < 30
        label = 'warm';
    else
        label = 'hot';
    end

    fprintf('  %4d C  ->  %s\n', t, label)
end

fprintf('\n')

% Simple one-branch if (no else needed):
x = 42;
if x > 0
    fprintf('%d is positive.\n\n', x)
end

% IMPORTANT: if the condition is false and there is no else,
% the block is simply skipped — no error.
y = -1;
if y > 0
    fprintf('You will NOT see this line.\n')
end
fprintf('(Line after skipped if-block — always runs)\n\n')

% =========================================================
%% Section 2: Combining Conditions with &&, ||, ~
% =========================================================
fprintf('--- Section 2: Combining Conditions ---\n\n')

% && means AND  — BOTH conditions must be true
% || means OR   — AT LEAST ONE condition must be true
% ~  means NOT  — inverts the logical value
% ~= means NOT EQUAL

x = 7;
fprintf('x = %d\n', x)

if x > 0 && x < 10
    fprintf('AND: %d is between 1 and 9 (single-digit positive).\n', x)
end

if x < 0 || x > 5
    fprintf('OR:  %d is either negative or greater than 5.\n', x)
end

if ~(x == 10)
    fprintf('NOT: %d is not equal to 10.\n\n', x)
end

% Real-world: checking a range
speed = 65;   % km/h
limit = 60;
if speed > limit && speed <= limit + 10
    fprintf('Speed %d: just over limit — minor infraction.\n', speed)
elseif speed > limit + 10
    fprintf('Speed %d: significantly over limit — major infraction.\n', speed)
else
    fprintf('Speed %d: within limit.\n', speed)
end
fprintf('\n')

% Boolean variables
is_raining = true;
has_umbrella = false;

if is_raining && ~has_umbrella
    fprintf('It is raining and no umbrella — you will get wet!\n')
elseif is_raining && has_umbrella
    fprintf('It is raining but umbrella is available — you are fine.\n')
else
    fprintf('It is not raining.\n')
end

fprintf('\n')

% Short-circuit evaluation: if the left side of && is false,
% the right side is NOT evaluated. This prevents errors like:
n = 0;
if n ~= 0 && (10 / n > 2)
    fprintf('This would crash without short-circuit if n=0.\n')
else
    fprintf('Short-circuit: n=0, so division was never attempted.\n')
end

fprintf('\n')

% =========================================================
%% Section 3: Grade Classifier
% =========================================================
fprintf('--- Section 3: Grade Classifier ---\n\n')

% A grade classifier maps a numeric score to a letter grade.
% The elseif chain checks from highest to lowest; once a branch fires,
% the rest are skipped — so we only need ONE boundary per branch.

scores = [97, 91, 84, 76, 65, 55, 40];

fprintf('%-8s  %-6s\n', 'Score', 'Grade')
fprintf('%-8s  %-6s\n', '-----', '-----')

for i = 1:length(scores)
    s = scores(i);

    if s >= 90
        grade = 'A';
    elseif s >= 80
        grade = 'B';
    elseif s >= 70
        grade = 'C';
    elseif s >= 60
        grade = 'D';
    else
        grade = 'F';
    end

    fprintf('%-8d  %-6s\n', s, grade)
end

fprintf('\n')

% Extended: letter grades with + and -
fprintf('Extended +/- grading for score = 87:\n')
s = 87;
if     s >= 97,  grade = 'A+';
elseif s >= 93,  grade = 'A';
elseif s >= 90,  grade = 'A-';
elseif s >= 87,  grade = 'B+';
elseif s >= 83,  grade = 'B';
elseif s >= 80,  grade = 'B-';
elseif s >= 77,  grade = 'C+';
elseif s >= 73,  grade = 'C';
elseif s >= 70,  grade = 'C-';
elseif s >= 67,  grade = 'D+';
elseif s >= 63,  grade = 'D';
elseif s >= 60,  grade = 'D-';
else,            grade = 'F';
end
fprintf('Score %d -> Grade %s\n\n', s, grade)

% Validation guard: reject out-of-range scores
test_score = 105;
if test_score < 0 || test_score > 100
    fprintf('Score %d is invalid (must be 0-100).\n\n', test_score)
else
    fprintf('Score %d is valid.\n\n', test_score)
end

% =========================================================
%% Section 4: switch/case with Strings
% =========================================================
fprintf('--- Section 4: switch/case with Strings ---\n\n')

% switch is cleaner than long if/elseif chains when you are checking
% for EXACT matches. It does NOT fall through (unlike C/Java).
%
% SYNTAX:
%   switch expression
%       case value1
%           ...
%       case {value2, value3}    % cell array = multiple values
%           ...
%       otherwise
%           ...
%   end

days = {'Monday', 'Saturday', 'Wednesday', 'Sunday', 'Friday', 'Holiday'};

for i = 1:length(days)
    day = days{i};

    switch day
        case {'Monday', 'Tuesday', 'Wednesday', 'Thursday', 'Friday'}
            category = 'Weekday';
        case {'Saturday', 'Sunday'}
            category = 'Weekend';
        otherwise
            category = 'Unknown';
    end

    fprintf('%-12s  ->  %s\n', day, category)
end

fprintf('\n')

% Season switch
seasons = {'spring', 'summer', 'autumn', 'fall', 'winter', 'monsoon'};
for i = 1:length(seasons)
    s = seasons{i};
    switch s
        case 'spring'
            msg = 'Flowers are blooming.';
        case 'summer'
            msg = 'Heat and sunshine.';
        case {'autumn', 'fall'}
            msg = 'Leaves are turning.';
        case 'winter'
            msg = 'Cold and possibly snowy.';
        otherwise
            msg = sprintf('"%s" is not a standard season.', s);
    end
    fprintf('%-10s  ->  %s\n', s, msg)
end

fprintf('\n')

% =========================================================
%% Section 5: switch/case with Numeric Codes
% =========================================================
fprintf('--- Section 5: Numeric switch ---\n\n')

% switch works just as well with integers as with strings.
% This is great for operation codes, menu selections, and category numbers.

a = 12;
b = 4;
fprintf('Calculator: a = %d, b = %d\n\n', a, b)

for op = 1:5
    switch op
        case 1
            result = a + b;
            sym = '+';
        case 2
            result = a - b;
            sym = '-';
        case 3
            result = a * b;
            sym = '*';
        case 4
            result = a / b;
            sym = '/';
        otherwise
            result = NaN;
            sym = '?';
    end

    if isnan(result)
        fprintf('Operation %d: %d %s %d  ->  Unknown operation\n', op, a, sym, b)
    else
        fprintf('Operation %d: %d %s %d  =  %g\n', op, a, sym, b, result)
    end
end

fprintf('\n')

% Month number to season
fprintf('Month-to-season lookup:\n')
months_to_test = [1, 4, 7, 10, 13];
for month_num = months_to_test
    switch month_num
        case {3, 4, 5}
            season = 'Spring';
        case {6, 7, 8}
            season = 'Summer';
        case {9, 10, 11}
            season = 'Autumn';
        case {12, 1, 2}
            season = 'Winter';
        otherwise
            season = 'Invalid';
    end
    fprintf('Month %2d  ->  %s\n', month_num, season)
end

fprintf('\n')

% Traffic light example
fprintf('Traffic light states:\n')
light_codes = [1, 2, 3, 4];
for code = light_codes
    switch code
        case 1
            action = 'STOP  (red)';
        case 2
            action = 'READY (yellow)';
        case 3
            action = 'GO    (green)';
        otherwise
            action = 'UNKNOWN STATE';
    end
    fprintf('Code %d: %s\n', code, action)
end

fprintf('\n')

% =========================================================
fprintf('==========================================\n')
fprintf('     Control Flow demo complete!          \n')
fprintf('==========================================\n')
fprintf('Now open exercises.m and complete all three exercises.\n')
