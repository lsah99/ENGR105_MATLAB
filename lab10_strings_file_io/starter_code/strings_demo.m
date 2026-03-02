%% strings_demo.m — Lab 10: Strings and File I/O — Complete Demo
%
% This script demonstrates all string and file I/O concepts covered in
% Lab 10, Tasks 1–6. Run each section individually (Ctrl+Enter) or run
% the entire script at once.
%
% Expected output is in: ../expected_output/demo_output.txt
%
% Prerequisites: MATLAB R2016b or later
%
% Generated files (written to current directory):
%   my_notes.txt
%   test_read.txt
%   students_manual.csv
%   lab10_results.mat
%
% Usage:
%   cd /root/MATLAB_LABS/lab10_strings_file_io/working
%   run('../starter_code/strings_demo.m')

fprintf('========================================\n');
fprintf('  Lab 10: Strings and File I/O Demo\n');
fprintf('========================================\n\n');

%% -----------------------------------------------------------------------
%  SECTION 1: String Operations
%% -----------------------------------------------------------------------
fprintf('--- Section 1: String Operations ---\n\n');

% Basic string and its properties
s = 'Hello, MATLAB World!';
fprintf('Original string : "%s"\n', s);
fprintf('Length          : %d characters\n', length(s));
fprintf('Uppercase       : "%s"\n', upper(s));
fprintf('Lowercase       : "%s"\n', lower(s));

fprintf('\n');

% strfind — locate a substring
idx = strfind(s, 'MATLAB');
fprintf('Index of "MATLAB" in string : %d\n', idx);

idx2 = strfind('abcabcabc', 'abc');
fprintf('Indices of "abc" in "abcabcabc" : [%s]\n', num2str(idx2));

fprintf('\n');

% strrep — replace substring
s2 = strrep(s, 'World', 'Universe');
fprintf('After strrep("World"->"Universe") : "%s"\n', s2);

s3 = strrep('2026-02-25', '-', '/');
fprintf('Date with dashes replaced by slashes: "%s"\n', s3);

fprintf('\n');

% strsplit — split a string on a delimiter
csv_line = 'Alice,88,91,85,90,A';
parts = strsplit(csv_line, ',');
fprintf('CSV line: "%s"\n', csv_line);
fprintf('Split into %d parts:\n', numel(parts));
for k = 1:numel(parts)
    fprintf('  parts{%d} = "%s"\n', k, parts{k});
end

fprintf('\n');

% strjoin — join a cell array of strings
words = {'The', 'quick', 'brown', 'fox'};
sentence_space = strjoin(words, ' ');
sentence_dash  = strjoin(words, '-');
fprintf('strjoin with space : "%s"\n', sentence_space);
fprintf('strjoin with dash  : "%s"\n', sentence_dash);

fprintf('\n');

% contains, startsWith, endsWith
test_str = 'MATLAB programming is fun';
fprintf('Test string: "%s"\n', test_str);
fprintf('contains("programming")  : %d\n', contains(test_str, 'programming'));
fprintf('contains("Python")       : %d\n', contains(test_str, 'Python'));
fprintf('startsWith("MATLAB")     : %d\n', startsWith(test_str, 'MATLAB'));
fprintf('startsWith("Python")     : %d\n', startsWith(test_str, 'Python'));
fprintf('endsWith("fun")          : %d\n', endsWith(test_str, 'fun'));
fprintf('endsWith("boring")       : %d\n', endsWith(test_str, 'boring'));

fprintf('\n');

% num2str and str2double
pi_val = pi;
pi_str = num2str(pi_val, '%.8f');
pi_back = str2double(pi_str);
fprintf('pi original    : %.8f\n', pi_val);
fprintf('pi as string   : "%s"\n', pi_str);
fprintf('pi restored    : %.8f\n', pi_back);
fprintf('Round-trip error: %.2e\n', abs(pi_val - pi_back));

% str2double on invalid string returns NaN
bad = str2double('not a number');
fprintf('str2double("not a number") = %g  (isnan: %d)\n', bad, isnan(bad));

fprintf('\n');

% sprintf — build formatted strings
x = 42;
y = 3.14159;
msg1 = sprintf('The answer is %d and pi is approximately %.2f', x, y);
fprintf('sprintf result: "%s"\n', msg1);

% sprintf vs fprintf
% sprintf returns a char array; fprintf writes to console (or file)
header = sprintf('%-10s %6s %6s %8s %6s', 'Name', 'Quiz1', 'Quiz2', 'Midterm', 'Final');
fprintf('Table header: "%s"\n', header);

fprintf('\nSection 1 complete.\n\n');

%% -----------------------------------------------------------------------
%  SECTION 2: Writing Text Files
%% -----------------------------------------------------------------------
fprintf('--- Section 2: Writing Text Files ---\n\n');

outfile = 'my_notes.txt';
fid = fopen(outfile, 'w');

% ALWAYS check if fopen succeeded
if fid == -1
    error('strings_demo:fileOpen', ...
          'Could not open "%s" for writing. Check path and permissions.', outfile);
end

% Write content using fprintf(fid, ...) — note the fid as first argument
fprintf(fid, 'Lab 10: Strings and File I/O\n');
fprintf(fid, 'Generated on: %s\n', datestr(now, 'yyyy-mm-dd HH:MM:SS'));
fprintf(fid, 'Script: strings_demo.m\n');
fprintf(fid, '\n');
fprintf(fid, 'Key string functions:\n');
fprintf(fid, '  length, upper, lower\n');
fprintf(fid, '  strfind, strrep\n');
fprintf(fid, '  strsplit, strjoin\n');
fprintf(fid, '  contains, startsWith, endsWith\n');
fprintf(fid, '  num2str, str2double, sprintf\n');
fprintf(fid, '\n');
fprintf(fid, 'Key file I/O functions:\n');

functions_list = {'fopen', 'fprintf', 'fclose', 'fgetl', 'readtable', 'save', 'load'};
for k = 1:numel(functions_list)
    fprintf(fid, '  %2d. %s\n', k, functions_list{k});
end
fprintf(fid, '\n');
fprintf(fid, 'Note: fopen returns -1 if the file cannot be opened.\n');
fprintf(fid, 'Always check fid ~= -1 before calling fprintf or fgetl.\n');

fclose(fid);
fprintf('Wrote text file: %s\n', outfile);

% Display first few lines of the file to confirm content
fprintf('First 4 lines of %s:\n', outfile);
fid2 = fopen(outfile, 'r');
for lineIdx = 1:4
    ln = fgetl(fid2);
    if ischar(ln)
        fprintf('  [%d] %s\n', lineIdx, ln);
    end
end
fclose(fid2);

fprintf('\nSection 2 complete.\n\n');

%% -----------------------------------------------------------------------
%  SECTION 3: Reading Text Files Line by Line
%% -----------------------------------------------------------------------
fprintf('--- Section 3: Reading Text Files ---\n\n');

% First write a small multi-line file to read back
readfile = 'test_read.txt';
fid = fopen(readfile, 'w');
if fid == -1
    error('strings_demo:fileOpen', 'Cannot create %s', readfile);
end
fprintf(fid, 'Fruit: apples\n');
fprintf(fid, 'Fruit: bananas\n');
fprintf(fid, 'Fruit: cherries\n');
fprintf(fid, 'Fruit: dates\n');
fprintf(fid, 'Fruit: elderberries\n');
fclose(fid);
fprintf('Wrote test file: %s\n\n', readfile);

% Read the file back line by line
fid = fopen(readfile, 'r');
if fid == -1
    error('strings_demo:fileOpen', 'Cannot open %s for reading.', readfile);
end

lineCount = 0;
fruits = {};

fprintf('Reading %s line by line:\n', readfile);
while true
    line = fgetl(fid);
    if ~ischar(line)
        % fgetl returns the integer -1 at end of file
        break;
    end
    lineCount = lineCount + 1;
    fprintf('  Line %d: "%s"\n', lineCount, line);

    % Parse: extract the part after ': '
    colonIdx = strfind(line, ': ');
    if ~isempty(colonIdx)
        fruits{end+1} = line(colonIdx(1)+2 : end);  %#ok<SAGROW>
    end
end
fclose(fid);

fprintf('\nTotal lines read: %d\n', lineCount);
fprintf('Fruits extracted: %s\n', strjoin(fruits, ', '));

% Demonstrate skipping blank lines (append some to the file and re-read)
fid = fopen(readfile, 'a');
fprintf(fid, '\n');
fprintf(fid, 'Fruit: figs\n');
fprintf(fid, '\n');
fclose(fid);

fid = fopen(readfile, 'r');
if fid == -1, error('Cannot reopen %s', readfile); end
fprintf('\nReading again (skipping blank lines):\n');
while true
    line = fgetl(fid);
    if ~ischar(line), break; end
    if isempty(strtrim(line))
        continue;   % skip blank lines
    end
    fprintf('  "%s"\n', line);
end
fclose(fid);

fprintf('\nSection 3 complete.\n\n');

%% -----------------------------------------------------------------------
%  SECTION 4: Writing CSV Files
%% -----------------------------------------------------------------------
fprintf('--- Section 4: Writing CSV Files ---\n\n');

% Student data (5 students, 4 scores each)
names   = {'Alice', 'Bob', 'Carol', 'Dave', 'Eve'};
quiz1   = [88,  72,  95,  60,  80];
quiz2   = [91,  68,  98,  55,  83];
midterm = [85,  75,  92,  62,  78];
final   = [90,  70,  96,  58,  85];
grades  = {'A',  'C',  'A',  'D',  'B'};

csvfile = 'students_manual.csv';
fid = fopen(csvfile, 'w');
if fid == -1
    error('strings_demo:fileOpen', 'Cannot open %s for writing.', csvfile);
end

% Header row — no spaces around commas
fprintf(fid, 'Name,Quiz1,Quiz2,Midterm,Final,Grade\n');

% Data rows
for i = 1:numel(names)
    fprintf(fid, '%s,%d,%d,%d,%d,%s\n', ...
        names{i}, quiz1(i), quiz2(i), midterm(i), final(i), grades{i});
end

fclose(fid);
fprintf('Wrote CSV file: %s  (%d data rows + header)\n', csvfile, numel(names));

% Verify by printing the file content
fprintf('\nFile content:\n');
fid = fopen(csvfile, 'r');
while true
    ln = fgetl(fid);
    if ~ischar(ln), break; end
    fprintf('  %s\n', ln);
end
fclose(fid);

fprintf('\nSection 4 complete.\n\n');

%% -----------------------------------------------------------------------
%  SECTION 5: Reading CSV Files with readtable
%% -----------------------------------------------------------------------
fprintf('--- Section 5: Reading CSV with readtable ---\n\n');

% Read the sample student data from the lab data directory
datafile = '../data/sample_students.csv';
if ~isfile(datafile)
    % Fall back to the manually written CSV if the data directory is missing
    datafile = 'students_manual.csv';
end

T = readtable(datafile);

fprintf('Loaded file   : %s\n', datafile);
fprintf('Table size    : %d rows x %d columns\n', height(T), width(T));
fprintf('Column names  : ');
colnames = T.Properties.VariableNames;
fprintf('%s  ', colnames{:});
fprintf('\n\n');

% Display the full table
disp(T);

% Access individual columns
fprintf('Quiz1 scores  : ');
fprintf('%d  ', T.Quiz1');
fprintf('\n');
fprintf('Mean Quiz1    : %.2f\n', mean(T.Quiz1));
fprintf('Max  Quiz1    : %d  (%s)\n', max(T.Quiz1), T.Name{T.Quiz1 == max(T.Quiz1)});
fprintf('Min  Quiz1    : %d  (%s)\n', min(T.Quiz1), T.Name{T.Quiz1 == min(T.Quiz1)});

% Compute a weighted average for each student
% weights: Quiz1=0.10, Quiz2=0.10, Midterm=0.35, Final=0.45
w = [0.10, 0.10, 0.35, 0.45];
fprintf('\nWeighted averages (w = [0.10, 0.10, 0.35, 0.45]):\n');
for i = 1:height(T)
    scores_row = [T.Quiz1(i), T.Quiz2(i), T.Midterm(i), T.Final(i)];
    wavg = dot(scores_row, w);
    fprintf('  %-6s : %.2f\n', T.Name{i}, wavg);
end

% Filter: students who passed the final (>= 70)
passed = T(T.Final >= 70, :);
fprintf('\nStudents who passed the Final (>= 70):\n');
for i = 1:height(passed)
    fprintf('  %-8s  Final = %d\n', passed.Name{i}, passed.Final(i));
end

fprintf('\nSection 5 complete.\n\n');

%% -----------------------------------------------------------------------
%  SECTION 6: Saving and Loading .mat Files
%% -----------------------------------------------------------------------
fprintf('--- Section 6: Saving and Loading .mat Files ---\n\n');

% Create several variables of different types
student_names = {'Alice', 'Bob', 'Carol', 'Dave', 'Eve'};
scores_matrix = [88, 91, 85, 90;
                 72, 68, 75, 70;
                 95, 98, 92, 96;
                 60, 55, 62, 58;
                 80, 83, 78, 85];
class_average = mean(scores_matrix(:));
grade_map     = struct('A', 90, 'B', 80, 'C', 70, 'D', 60);
computed_at   = datestr(now, 'yyyy-mm-dd HH:MM:SS');

fprintf('Variables created in workspace:\n');
fprintf('  student_names : cell array, %d entries\n', numel(student_names));
fprintf('  scores_matrix : %dx%d double matrix\n', size(scores_matrix));
fprintf('  class_average : %.4f\n', class_average);
fprintf('  grade_map     : struct with fields A, B, C, D\n');
fprintf('  computed_at   : "%s"\n', computed_at);

% Save all five variables to a .mat file
matfile = 'lab10_results.mat';
save(matfile, 'student_names', 'scores_matrix', 'class_average', 'grade_map', 'computed_at');
fprintf('\nSaved to: %s\n', matfile);

% Check file size
info = dir(matfile);
fprintf('File size: %d bytes\n', info.bytes);

% Clear the variables to simulate a fresh session
clear student_names scores_matrix class_average grade_map computed_at
fprintf('\nCleared all five variables.\n');
fprintf('class_average exists: %d\n', exist('class_average', 'var'));

% Load them back — this restores all saved variables to the workspace
load(matfile);
fprintf('\nLoaded from: %s\n', matfile);
fprintf('class_average restored : %.4f\n', class_average);
fprintf('student_names restored : %s\n', strjoin(student_names, ', '));
fprintf('scores_matrix size     : %dx%d\n', size(scores_matrix));
fprintf('grade_map.A threshold  : %d\n', grade_map.A);
fprintf('computed_at            : "%s"\n', computed_at);

% Alternative: load into a struct to avoid polluting the base workspace
clear student_names scores_matrix class_average grade_map computed_at
data = load(matfile);
fprintf('\nLoaded into struct "data":\n');
fnames = fieldnames(data);
for k = 1:numel(fnames)
    fprintf('  data.%s\n', fnames{k});
end
fprintf('Accessing via struct: data.class_average = %.4f\n', data.class_average);

% Save only a subset of variables
save('lab10_names_only.mat', 'student_names');
fprintf('\nSaved subset: lab10_names_only.mat\n');

fprintf('\nSection 6 complete.\n\n');
fprintf('========================================\n');
fprintf('  strings_demo.m finished successfully!\n');
fprintf('========================================\n');
