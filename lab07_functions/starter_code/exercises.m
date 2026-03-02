%% exercises.m — Lab 07: Functions — Exercises
% Complete each function stub at the BOTTOM of this file.
% The test calls at the top will automatically use your implementations.
%
% HOW TO RUN:
%   Press F5 (Run) with this file open, or type:
%       run('exercises.m')
%   in the Command Window.
%
% GOAL: Make your output match exercises_expected.txt exactly.
% =========================================================

fprintf('=== Lab 07 Exercises ===\n\n')

%% Test Exercise 1: rectanglePerimeter
fprintf('--- Exercise 1: rectanglePerimeter ---\n')
fprintf('Perimeter of 6x4 rectangle: %d\n', rectanglePerimeter(6, 4))   % expected: 20
fprintf('Perimeter of 3x7 rectangle: %d\n', rectanglePerimeter(3, 7))   % expected: 20

%% Test Exercise 2: gradeToGPA
fprintf('\n--- Exercise 2: gradeToGPA ---\n')
grades_test = {'A', 'B', 'C', 'D', 'F'};
for i = 1:numel(grades_test)
    fprintf('%s -> %.1f\n', grades_test{i}, gradeToGPA(grades_test{i}))
end

%% Test Exercise 3: isPalindrome
fprintf('\n--- Exercise 3: isPalindrome ---\n')
words = {'radar', 'level', 'hello', 'racecar', 'world'};
for i = 1:numel(words)
    if isPalindrome(words{i})
        fprintf('''%s'' IS a palindrome\n', words{i})
    else
        fprintf('''%s'' is NOT a palindrome\n', words{i})
    end
end

%% Test Exercise 4: sumDigits
fprintf('\n--- Exercise 4: sumDigits ---\n')
test_nums = [123, 9999, 1, 456];
for i = 1:numel(test_nums)
    fprintf('sumDigits(%d) = %d\n', test_nums(i), sumDigits(test_nums(i)))
end

%% -----------------------------------------------------------------------
%% FUNCTION DEFINITIONS — Write your implementations below
%% -----------------------------------------------------------------------

function P = rectanglePerimeter(w, h)
% RECTANGLEPERIMETER  Returns the perimeter of a rectangle.
%   P = rectanglePerimeter(W, H) computes P = 2*(W + H).
%
% YOUR CODE HERE:

end

function gpa = gradeToGPA(grade)
% GRADETOGPA  Converts letter grade to GPA number.
%   gpa = gradeToGPA('A') returns 4.0
%   gpa = gradeToGPA('B') returns 3.0
%   gpa = gradeToGPA('C') returns 2.0
%   gpa = gradeToGPA('D') returns 1.0
%   gpa = gradeToGPA('F') returns 0.0
%
% YOUR CODE HERE:

end

function result = isPalindrome(str)
% ISPALINDROME  Returns true if str reads the same forwards and backwards.
%   result = isPalindrome('radar') -> true
%   result = isPalindrome('hello') -> false
%   Hint: fliplr(str) reverses a character array.
%
% YOUR CODE HERE:

end

function s = sumDigits(n)
% SUMDIGITS  Returns the sum of all digits of positive integer n.
%   s = sumDigits(123) -> 1+2+3 = 6
%   s = sumDigits(9999) -> 36
%   Hint: mod(n,10) gives last digit; floor(n/10) removes it.
%   Use recursion: base case is n < 10.
%
% YOUR CODE HERE:

end
