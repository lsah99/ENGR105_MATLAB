%% exercises.m — Lab 02: Data Types in MATLAB — Exercises
% Complete each exercise below. Replace each "% YOUR CODE HERE" comment
% with your MATLAB code. Run with F5 when done.
%
% Author : YOUR NAME HERE
% Student ID : YOUR ID HERE
% Date   : YYYY-MM-DD

fprintf('=== Lab 02 Exercises ===\n\n')

%% -----------------------------------------------------------------------
%  Exercise 1: Type Inspector
% -----------------------------------------------------------------------
% For each variable below, use fprintf to print:
%   value, class, and isnumeric result
%
% Variables (do NOT change these lines):
v1 = int16(500);
v2 = 3.14;
v3 = true;
v4 = 'Z';
%
% Expected output (one line per variable):
%   v1: value=500, class=int16, isnumeric=1
%   v2: value=3.14, class=double, isnumeric=1
%   v3: value=1, class=logical, isnumeric=0
%   v4: value=Z, class=char, isnumeric=0

% YOUR CODE HERE:


%% -----------------------------------------------------------------------
%  Exercise 2: String Builder
% -----------------------------------------------------------------------
% Use the variables below to build and print strings.
%
% Variables (do NOT change these lines):
first = "Ada";
last  = "Lovelace";
year  = 1815;
%
% 1. Build full_name = "Ada Lovelace"  (concatenate first and last with a space)
% 2. Build sentence  = "Ada Lovelace was born in 1815"
% 3. Print whether sentence contains the word "born"
% 4. Print sentence in all uppercase
%
% Expected output:
%   Full name: Ada Lovelace
%   Sentence: Ada Lovelace was born in 1815
%   Contains 'born': 1
%   Uppercase: ADA LOVELACE WAS BORN IN 1815

% YOUR CODE HERE:


%% -----------------------------------------------------------------------
%  Exercise 3: Logical Classifier
% -----------------------------------------------------------------------
% Given a temperature in Celsius, classify it with logical variables.
%
% Variable (do NOT change this line):
temperature = 22;
%
% Compute:
%   is_freezing    = true if temperature <= 0
%   is_hot         = true if temperature >= 35
%   is_comfortable = true if temperature > 15 AND temperature < 30
%
% Print each result using fprintf.
%
% Expected output:
%   Temperature: 22 C
%   Is freezing: 0
%   Is hot:      0
%   Is comfortable: 1

% YOUR CODE HERE:
