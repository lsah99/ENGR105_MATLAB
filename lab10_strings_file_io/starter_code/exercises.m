%% exercises.m — Lab 10: Strings and File I/O — Exercises
%
% Complete each exercise below. The function definitions are at the bottom
% of this file. Run from the lab10_strings_file_io/working/ directory so
% that output files are created in a clean location.
%
% Usage:
%   cd /root/MATLAB_LABS/lab10_strings_file_io/working
%   run('../starter_code/exercises.m')

fprintf('=== Lab 10 Exercises ===\n\n')

%% Exercise 1: Vowel Counter
% Write a function count_vowels(sentence) that counts vowels (a,e,i,o,u,
% upper or lower case) in a string and returns the count.
% Test sentences:
%   'Hello MATLAB World'         -> 5 vowels
%   'The quick brown fox'        -> 5 vowels
%   'AEIOU aeiou'                -> 10 vowels
fprintf('--- Exercise 1: Vowel Counter ---\n')
sentences = {'Hello MATLAB World', 'The quick brown fox', 'AEIOU aeiou'};
expected  = [5, 5, 10];
for i = 1:numel(sentences)
    n = count_vowels(sentences{i});
    fprintf('"%s" -> %d vowels (expected %d) %s\n', ...
        sentences{i}, n, expected(i), char('✓' * (n == expected(i)) + ' ' * (n ~= expected(i))))
end

%% Exercise 2: Temperature CSV
% (a) Create a file 'temperatures.csv' with:
%     City,Jan,Jul
%     (5 cities with January and July average temps in Celsius)
%     Use realistic city data, e.g.:
%       London,5,19
%       Dubai,24,38
%       Sydney,23,12
%       Toronto,-3,23
%       Tokyo,5,27
% (b) Read the file back with readtable.
% (c) Find and print which city has the highest July temperature.
% Format: "Hottest city in July: CITY (XX°C)"
fprintf('\n--- Exercise 2: Temperature CSV ---\n')
% YOUR CODE HERE:


%% Exercise 3: Multiplication Table File
% Write a 5x5 multiplication table to 'mult_table.txt'.
% Each row on a new line, values tab-separated (\t).
% Then read the file back and display each line.
% File should look like:
%    1	2	3	4	5
%    2	4	6	8	10
%    3	6	9	12	15
%    4	8	12	16	20
%    5	10	15	20	25
fprintf('\n--- Exercise 3: Multiplication Table File ---\n')
% YOUR CODE HERE:


%% -----------------------------------------------------------------------
%% FUNCTION DEFINITIONS
%% -----------------------------------------------------------------------

function n = count_vowels(sentence)
% COUNT_VOWELS  Count vowels (a,e,i,o,u) in a string, case-insensitive.
%
% Input:
%   sentence - a character array (string)
%
% Output:
%   n - integer count of vowel characters
%
% Example:
%   count_vowels('Hello MATLAB World')  returns  5
%
% YOUR CODE HERE:

end
