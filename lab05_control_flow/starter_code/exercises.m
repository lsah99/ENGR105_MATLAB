%% exercises.m — Lab 05: Control Flow — Exercises
fprintf('=== Lab 05 Exercises ===\n\n')

%% Exercise 1: Sign and Parity Classifier
% Given a number, determine:
%   (a) whether it is 'positive', 'negative', or 'zero'
%   (b) whether it is 'even' or 'odd' (zero counts as even)
% Test with: -3, 0, 4, 7
% For each test value print one line like:
%   -3 is negative and odd
%    0 is zero and even
%    4 is positive and even
%    7 is positive and odd
fprintf('--- Exercise 1: Sign and Parity ---\n')
test_values = [-3, 0, 4, 7];
for n = test_values
    % YOUR CODE HERE:

end

%% Exercise 2: BMI Calculator
% Given weight_kg = 70, height_m = 1.75, compute BMI = weight / height^2.
% Classify: BMI < 18.5 -> 'Underweight'
%           18.5 <= BMI < 25 -> 'Normal weight'
%           25 <= BMI < 30 -> 'Overweight'
%           BMI >= 30 -> 'Obese'
% Print: "BMI = XX.XX -> Classification"
fprintf('\n--- Exercise 2: BMI Calculator ---\n')
weight_kg = 70;
height_m  = 1.75;
% YOUR CODE HERE:


%% Exercise 3: Month Number to Name
% Use switch to convert month_num (1-12) to its full name.
% For an invalid value, print: "Invalid month: XX"
% Test with: 1, 7, 12, 15
fprintf('\n--- Exercise 3: Month Names ---\n')
test_months = [1, 7, 12, 15];
for month_num = test_months
    % YOUR CODE HERE:

end
