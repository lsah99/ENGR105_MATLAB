# Lab 10: Strings and File I/O

**Estimated Time:** 60–90 minutes | **Points:** 10

---

## A. Overview

In this lab you will explore MATLAB's string-handling capabilities and learn how to read and write data to disk. Nearly every real engineering workflow requires storing results, reading configuration files, or exchanging data with other tools. By the end of this lab you will be able to manipulate text programmatically, write structured text and CSV files, read them back line-by-line or with `readtable`, and use MATLAB's native `.mat` binary format to preserve your workspace between sessions.

The lab is organized around seven tasks that build on each other. Tasks 1–6 are guided walkthroughs with complete code examples you run and study. Task 7 contains three open exercises you must implement yourself.

---

## B. Learning Objectives

By the end of this lab you should be able to:

- [ ] Use core string functions: `length`, `upper`, `lower`, `strfind`, `strrep`, `strsplit`, `strjoin`
- [ ] Test string properties with `contains`, `startsWith`, `endsWith`
- [ ] Convert between numbers and strings with `num2str`, `str2double`, and `sprintf`
- [ ] Open a file for writing with `fopen` and check for errors when `fid == -1`
- [ ] Write formatted text to a file with `fprintf(fid, ...)`
- [ ] Read a text file line-by-line using `fgetl` and `ischar`
- [ ] Write a comma-separated values (CSV) file manually with `fprintf`
- [ ] Read a CSV file into a MATLAB table using `readtable`
- [ ] Access table columns by name and compute statistics (e.g., `mean`)
- [ ] Save workspace variables to a `.mat` file with `save` and restore them with `load`
- [ ] Explain when `.mat` format is preferable to `.csv`

---

## C. Prerequisites

| Topic | Where Covered |
|---|---|
| MATLAB variables and basic data types | Lab 01 |
| Vectors and arrays | Lab 02 |
| Control flow: `for`, `while`, `if/else` | Lab 03 |
| Functions and local functions | Lab 05 |
| `fprintf` for console output | Lab 01 |
| Cell arrays | Lab 07 |
| Structs (helpful but not required) | Lab 08 |

---

## D. Setup

1. Open MATLAB and navigate to your lab directory:

   ```matlab
   cd /root/MATLAB_LABS/lab10_strings_file_io
   ```

2. Verify that the sample data file exists:

   ```matlab
   ls data/
   % Expected: sample_students.csv
   ```

3. Open the demo script in the editor:

   ```matlab
   edit starter_code/strings_demo.m
   ```

4. Create a working directory where output files will land:

   ```matlab
   mkdir working
   cd working
   ```

   All file I/O in this lab writes to the current directory. Running from `working/` keeps generated files separate from source code.

5. Run the full demo to see expected output before diving into each section:

   ```matlab
   run('../starter_code/strings_demo.m')
   ```

6. Compare your console output to `expected_output/demo_output.txt`.

---

## E. Tasks

---

### Task 1: String Operations

#### Concept

MATLAB stores text as character arrays (`char`) or, in newer versions, as `string` objects. Both support a rich set of built-in functions. In this task you will practice the most commonly used ones.

#### MATLAB Commands

Open `starter_code/strings_demo.m` and study Section 1. The key functions are:

| Function | Purpose | Example |
|---|---|---|
| `length(s)` | Number of characters | `length('hello')` → `5` |
| `upper(s)` | Convert to uppercase | `upper('hello')` → `'HELLO'` |
| `lower(s)` | Convert to lowercase | `lower('HELLO')` → `'hello'` |
| `strfind(s, pattern)` | Indices of pattern in s | `strfind('abcabc','bc')` → `[2 5]` |
| `strrep(s, old, new)` | Replace substring | `strrep('cat','c','b')` → `'bat'` |
| `strsplit(s, delim)` | Split into cell array | `strsplit('a,b,c',',')` → `{'a','b','c'}` |
| `strjoin(C, delim)` | Join cell array to string | `strjoin({'a','b'},' ')` → `'a b'` |
| `contains(s, sub)` | Logical membership test | `contains('hello','ell')` → `1` |
| `startsWith(s, pre)` | Test prefix | `startsWith('hello','hel')` → `1` |
| `endsWith(s, suf)` | Test suffix | `endsWith('hello','llo')` → `1` |
| `num2str(n)` | Number to string | `num2str(3.14)` → `'3.14'` |
| `str2double(s)` | String to double | `str2double('3.14')` → `3.14` |
| `sprintf(fmt, ...)` | Format string (returns string) | `sprintf('x = %.2f', 3.14159)` → `'x = 3.14'` |

Run the following code in the Command Window to experiment:

```matlab
s = 'Hello, MATLAB World!';
fprintf('Original  : %s\n', s);
fprintf('Length    : %d\n', length(s));
fprintf('Uppercase : %s\n', upper(s));
fprintf('Lowercase : %s\n', lower(s));

% Find the word MATLAB
idx = strfind(s, 'MATLAB');
fprintf('MATLAB starts at index: %d\n', idx);

% Replace
s2 = strrep(s, 'World', 'Universe');
fprintf('Replaced  : %s\n', s2);

% Split on comma-space
parts = strsplit(s, ' ');
fprintf('Word count: %d\n', numel(parts));

% Rejoin with underscores
joined = strjoin(parts, '_');
fprintf('Joined    : %s\n', joined);

% Logical tests
fprintf('Contains "MATLAB" : %d\n', contains(s, 'MATLAB'));
fprintf('Starts with "Hello": %d\n', startsWith(s, 'Hello'));
fprintf('Ends with "!" : %d\n', endsWith(s, '!'));

% Number conversions
pi_str = num2str(pi, '%.6f');
fprintf('pi as string: %s\n', pi_str);
pi_back = str2double(pi_str);
fprintf('Back to double: %.6f\n', pi_back);

% sprintf for formatted string building
msg = sprintf('The value of pi to 4 decimals is %.4f', pi);
fprintf('%s\n', msg);
```

#### Expected Output

```
Original  : Hello, MATLAB World!
Length    : 20
Uppercase : HELLO, MATLAB WORLD!
Lowercase : hello, matlab world!
MATLAB starts at index: 8
Replaced  : Hello, MATLAB Universe!
Word count: 3
Joined    : Hello,_MATLAB_World!
Contains "MATLAB" : 1
Starts with "Hello": 1
Ends with "!" : 1
pi as string: 3.141593
Back to double: 3.141593
The value of pi to 4 decimals is 3.1416
```

#### Analysis Questions

1. What does `strsplit('a,,b', ',')` return? How many elements are in the cell array?
2. `str2double` returns `NaN` for non-numeric strings. Write a one-line test to detect this.
3. What is the difference between `num2str(pi)` and `sprintf('%.10f', pi)`?

#### Save Output

After running Section 1 of `strings_demo.m`, note in your lab notebook (or a text file) the output of at least three string function calls.

---

### Task 2: Writing Text Files

#### Concept

`fopen` opens a file and returns a file identifier (an integer). You pass this identifier to `fprintf` to write to the file instead of the console. Always close the file with `fclose` when done to flush the buffer and release the file handle.

#### MATLAB Commands

```matlab
% Open for writing ('w' creates or overwrites)
fid = fopen('my_notes.txt', 'w');

% Always check that the file opened successfully
if fid == -1
    error('Could not open file for writing. Check path and permissions.');
end

% Write lines using fprintf with the file identifier as first argument
fprintf(fid, 'Lab 10: Strings and File I/O\n');
fprintf(fid, 'Generated: %s\n', datestr(now));
fprintf(fid, '\n');
fprintf(fid, 'Key functions learned:\n');

functions = {'fopen', 'fprintf', 'fclose', 'fgetl', 'readtable'};
for k = 1:numel(functions)
    fprintf(fid, '  %d. %s\n', k, functions{k});
end

% Always close the file
fclose(fid);
fprintf('File written successfully.\n');
```

#### The Difference Between `fprintf(fid, ...)` and `fprintf(...)`

| Call | Destination |
|---|---|
| `fprintf('text\n')` | MATLAB Command Window (stdout) |
| `fprintf(1, 'text\n')` | Also stdout (fid 1 = stdout) |
| `fprintf(2, 'text\n')` | stderr |
| `fprintf(fid, 'text\n')` | The file whose handle is `fid` |

#### File Open Modes

| Mode | Meaning |
|---|---|
| `'w'` | Write (create new or truncate existing) |
| `'a'` | Append (create new or add to existing) |
| `'r'` | Read only |
| `'r+'` | Read and write (file must exist) |
| `'w+'` | Read and write (create or truncate) |

#### Expected Output

```
File written successfully.
```

And the file `my_notes.txt` should contain:

```
Lab 10: Strings and File I/O
Generated: 25-Feb-2026 ...

Key functions learned:
  1. fopen
  2. fprintf
  3. fclose
  4. fgetl
  5. readtable
```

#### Analysis Questions

1. What does `fopen` return if the file cannot be opened, and why should you always check it?
2. What happens if you call `fprintf(fid, ...)` after `fclose(fid)`?
3. What is the difference between mode `'w'` and mode `'a'`?

#### Save Output

Use `type my_notes.txt` in the Command Window to display the file contents. Copy the output to your lab notebook.

---

### Task 3: Reading Text Files

#### Concept

`fgetl` reads one line from a text file and returns it as a character array. It strips the newline character. When the end of file is reached, `fgetl` returns the integer `-1` (not a character). Use `ischar(line)` to distinguish text lines from the EOF sentinel.

#### MATLAB Commands

```matlab
% Write a test file first
fid = fopen('test_read.txt', 'w');
fprintf(fid, 'Line one: apples\n');
fprintf(fid, 'Line two: bananas\n');
fprintf(fid, 'Line three: cherries\n');
fclose(fid);

% Now read it back line by line
fid = fopen('test_read.txt', 'r');
if fid == -1
    error('Could not open test_read.txt for reading.');
end

lineNum = 0;
while true
    line = fgetl(fid);
    if ~ischar(line)      % fgetl returns -1 (not a char) at EOF
        break;
    end
    lineNum = lineNum + 1;
    fprintf('Line %d: %s\n', lineNum, line);
end
fclose(fid);
fprintf('Read %d lines total.\n', lineNum);
```

#### Pattern: Processing Each Line

A common pattern is to parse each line after reading:

```matlab
fid = fopen('test_read.txt', 'r');
fruits = {};
while true
    line = fgetl(fid);
    if ~ischar(line), break; end
    % Extract the part after ': '
    parts = strsplit(line, ': ');
    if numel(parts) == 2
        fruits{end+1} = parts{2};  %#ok<AGROW>
    end
end
fclose(fid);
fprintf('Fruits found: %s\n', strjoin(fruits, ', '));
```

#### Expected Output

```
Line 1: Line one: apples
Line 2: Line two: bananas
Line 3: Line three: cherries
Read 3 lines total.
Fruits found: apples, bananas, cherries
```

#### Analysis Questions

1. Why does `ischar(line)` work as an EOF check? What type does `fgetl` return at EOF?
2. What would happen if you forgot the `fclose` at the end? (Consider running the script twice.)
3. How would you modify the loop to skip blank lines?

#### Save Output

Run the code. Verify the output matches the expected output above.

---

### Task 4: Writing CSV Files

#### Concept

A CSV (comma-separated values) file is a plain text file where each row is a line and fields are separated by commas. You can write one manually using `fprintf` with a comma-separated format string. This gives you precise control over formatting.

#### MATLAB Commands

```matlab
% Student data
names   = {'Alice', 'Bob', 'Carol', 'Dave', 'Eve'};
scores  = [88, 91, 85, 90;
           72, 68, 75, 70;
           95, 98, 92, 96;
           60, 55, 62, 58;
           80, 83, 78, 85];
grades  = {'A', 'C', 'A', 'D', 'B'};

% Open CSV for writing
fid = fopen('students_manual.csv', 'w');
if fid == -1
    error('Cannot open students_manual.csv for writing.');
end

% Write header row
fprintf(fid, 'Name,Quiz1,Quiz2,Midterm,Final,Grade\n');

% Write one data row per student
for i = 1:numel(names)
    fprintf(fid, '%s,%d,%d,%d,%d,%s\n', ...
        names{i}, scores(i,1), scores(i,2), scores(i,3), scores(i,4), grades{i});
end

fclose(fid);
fprintf('Wrote %d student records to students_manual.csv\n', numel(names));
```

#### Expected Output

```
Wrote 5 student records to students_manual.csv
```

File content of `students_manual.csv`:

```
Name,Quiz1,Quiz2,Midterm,Final,Grade
Alice,88,91,85,90,A
Bob,72,68,75,70,C
Carol,95,98,92,96,A
Dave,60,55,62,58,D
Eve,80,83,78,85,B
```

#### Analysis Questions

1. Why is it important not to add a trailing comma at the end of each CSV row?
2. How would you modify the format string to include quoted names (e.g., `"Alice"` instead of `Alice`)?
3. What happens to your CSV file if a student's name contains a comma (e.g., `"Smith, John"`)?

#### Save Output

Use `type students_manual.csv` to display the file and verify it matches the expected content.

---

### Task 5: Reading CSV Files with `readtable`

#### Concept

`readtable` reads a CSV (or Excel) file and returns a MATLAB `table` object. Each column becomes a variable you can access by name using dot notation. This is far more convenient than parsing line-by-line when the file has a consistent structure.

#### MATLAB Commands

```matlab
% Load the sample student data
T = readtable('../data/sample_students.csv');

% Inspect the table
fprintf('Table size: %d rows x %d columns\n', height(T), width(T));
fprintf('Column names: ');
disp(T.Properties.VariableNames);

% Display the whole table
disp(T);

% Access columns by name
fprintf('\nStudent names:\n');
for i = 1:height(T)
    fprintf('  %s\n', T.Name{i});
end

% Compute statistics on numeric columns
fprintf('\nQuiz1 scores: ');
fprintf('%d ', T.Quiz1');
fprintf('\n');
fprintf('Quiz1 mean   : %.2f\n', mean(T.Quiz1));
fprintf('Quiz1 max    : %d\n',   max(T.Quiz1));
fprintf('Quiz1 min    : %d\n',   min(T.Quiz1));

% Find students who passed the midterm (>= 70)
passed = T(T.Midterm >= 70, :);
fprintf('\nStudents who passed the midterm (>= 70):\n');
for i = 1:height(passed)
    fprintf('  %-8s  Midterm = %d\n', passed.Name{i}, passed.Midterm(i));
end
```

#### Expected Output

```
Table size: 5 rows x 6 columns
Column names:
    'Name'    'Quiz1'    'Quiz2'    'Midterm'    'Final'    'Grade'

    Name      Quiz1    Quiz2    Midterm    Final    Grade
    _____     _____    _____    _______    _____    _____
    Alice      88       91        85        90      A
    Bob        72       68        75        70      C
    Carol      95       98        92        96      A
    Dave       60       55        62        58      D
    Eve        80       83        78        85      B

Student names:
  Alice
  Bob
  Carol
  Dave
  Eve

Quiz1 scores: 88 72 95 60 80
Quiz1 mean   : 79.00
Quiz1 max    : 95
Quiz1 min    : 60

Students who passed the midterm (>= 70):
  Alice     Midterm = 85
  Bob       Midterm = 75
  Carol     Midterm = 92
  Eve       Midterm = 78
```

#### Analysis Questions

1. What does `T.Properties.VariableNames` return? What type is it?
2. How do you select rows from a table based on a condition? Write an expression to select all students with a `Final` score above 80.
3. What is the difference between `T.Name` (a cell array of strings) and `T.Quiz1` (a numeric vector)?

#### Save Output

Display the table in the Command Window. Note the column names and at least two statistics you computed.

---

### Task 6: Saving and Loading `.mat` Files

#### Concept

MATLAB's `.mat` format stores workspace variables in a compact binary file. Unlike CSV, it preserves the exact data type, shape, and precision of every variable. Use it when you need to save intermediate results or share data between MATLAB sessions without loss of fidelity.

#### MATLAB Commands

```matlab
% Create some variables to save
student_names = {'Alice', 'Bob', 'Carol', 'Dave', 'Eve'};
scores_matrix = [88, 91, 85, 90;
                 72, 68, 75, 70;
                 95, 98, 92, 96;
                 60, 55, 62, 58;
                 80, 83, 78, 85];
class_average = mean(mean(scores_matrix));
computed_at   = datestr(now);

fprintf('Variables before save:\n');
fprintf('  student_names : %d entries\n', numel(student_names));
fprintf('  scores_matrix : %dx%d matrix\n', size(scores_matrix,1), size(scores_matrix,2));
fprintf('  class_average : %.2f\n', class_average);

% Save selected variables to a .mat file
save('lab10_results.mat', 'student_names', 'scores_matrix', 'class_average', 'computed_at');
fprintf('\nSaved to lab10_results.mat\n');

% Clear the variables from the workspace
clear student_names scores_matrix class_average computed_at
fprintf('Cleared variables from workspace.\n');

% Verify they are gone
fprintf('class_average exists after clear: %d\n', exist('class_average', 'var'));

% Load them back
load('lab10_results.mat');
fprintf('\nLoaded from lab10_results.mat\n');
fprintf('class_average restored: %.2f\n', class_average);
fprintf('student_names restored: %s\n', strjoin(student_names, ', '));

% You can also load into a struct to avoid polluting the workspace
data = load('lab10_results.mat');
fprintf('\nFields in loaded struct:\n');
disp(fieldnames(data));
```

#### Expected Output

```
Variables before save:
  student_names : 5 entries
  scores_matrix : 5x4 matrix
  class_average : 79.40

Saved to lab10_results.mat
Cleared variables from workspace.
class_average exists after clear: 0

Loaded from lab10_results.mat
class_average restored: 79.40
student_names restored: Alice, Bob, Carol, Dave, Eve

Fields in loaded struct:
    'class_average'
    'computed_at'
    'scores_matrix'
    'student_names'
```

#### When to Use `.mat` vs `.csv`

| Scenario | Recommended Format |
|---|---|
| Sharing data with Excel / Python / R | `.csv` |
| Saving a complex MATLAB struct or cell array | `.mat` |
| Human-readable log of results | `.txt` or `.csv` |
| Checkpointing a long computation | `.mat` |
| Publishing results in a report | `.csv` then format in Excel |
| Preserving exact double precision | `.mat` |

#### Analysis Questions

1. When would you prefer a `.mat` file over a `.csv` file? Give two specific scenarios.
2. What does `load('file.mat')` do to the current workspace? How does `data = load('file.mat')` differ?
3. Does `save` preserve the data type (e.g., `uint8` vs `double`)? How would you verify this?

#### Save Output

Run Section 6 of `strings_demo.m`. Confirm the output matches what is shown above. Check that `lab10_results.mat` was created using `ls` or `dir`.

---

### Task 7: Complete the Exercises

Open `starter_code/exercises.m` and implement all three exercises. Each exercise tests a different combination of skills from Tasks 1–6.

#### Exercise 1: Vowel Counter

Write the local function `count_vowels(sentence)` that counts the number of vowel characters (a, e, i, o, u — upper or lower case) in the input string.

**Hint:** Convert the sentence to lowercase first, then use a `for` loop or vectorized logical indexing to count characters in the set `{'a','e','i','o','u'}`.

**Test Cases:**

| Sentence | Expected Vowel Count |
|---|---|
| `'Hello MATLAB World'` | 5 |
| `'The quick brown fox'` | 5 |
| `'AEIOU aeiou'` | 10 |

#### Exercise 2: Temperature CSV

**(a)** Create a file `temperatures.csv` with the following content:

```
City,Jan,Jul
London,5,19
Dubai,24,38
Sydney,23,12
Toronto,-3,23
Tokyo,5,27
```

**(b)** Read the file back with `readtable`.

**(c)** Find and print which city has the highest July temperature.

Expected output: `Hottest city in July: Dubai (38°C)`

**Hint:** Use `max` with two output arguments: `[maxVal, idx] = max(T.Jul)`.

#### Exercise 3: Multiplication Table File

Write a 5x5 multiplication table to `mult_table.txt`. Each row is on its own line, values are tab-separated (`\t`). After writing, read the file back with `fgetl` and display each line.

**Expected file content:**

```
1	2	3	4	5
2	4	6	8	10
3	6	9	12	15
4	8	12	16	20
5	10	15	20	25
```

**Hint:** Use a nested `for` loop. For each row `i`, loop over columns `j = 1:5` and write `i*j`. Add a newline after each row.

---

## F. Check-off Criteria

Your lab is complete when you can demonstrate all of the following:

- [ ] `strings_demo.m` runs without errors and console output matches `expected_output/demo_output.txt`
- [ ] You can explain the return value of `fopen` and why `-1` means failure
- [ ] You can explain the difference between `fprintf('text')` and `fprintf(fid, 'text')`
- [ ] `exercises.m` runs without errors
- [ ] Exercise 1: `count_vowels` returns correct counts for all three test sentences
- [ ] Exercise 2: `temperatures.csv` is created and the correct hottest city is printed
- [ ] Exercise 3: `mult_table.txt` is created and read back correctly
- [ ] You can answer all three analysis questions in Task 6 about `.mat` vs `.csv`

---

## G. What to Submit

| File | Description |
|---|---|
| `exercises.m` | Your completed exercises file |
| `temperatures.csv` | Generated by Exercise 2 |
| `mult_table.txt` | Generated by Exercise 3 |
| Lab notebook / answers | Written answers to analysis questions from Tasks 2, 3, and 6 |

Submit all files in a single ZIP archive named `Lab10_YourName.zip`. Do not include generated `.mat` files or large intermediate files.

---

## H. Troubleshooting

| Problem | Likely Cause | Fix |
|---|---|---|
| `fopen` returns `-1` | Path does not exist or no write permission | Use `pwd` to check current directory; verify path spelling |
| `readtable` cannot find file | Wrong current directory | Use full path: `readtable('/full/path/to/file.csv')` |
| `fgetl` returns numbers instead of text | File opened in binary mode | Open with `fopen(file, 'r')` not `'rb'` |
| `str2double` returns `NaN` | String contains non-numeric characters | Check input with `strtrim` first; examine string visually |
| `load` adds unexpected variables to workspace | `.mat` file contains many variables | Use `data = load(...)` struct form to isolate |
| `strjoin` error on non-cell input | Input is `string` array not cell array | Convert with `cellstr(s)` or use `join(s)` for string arrays |
| CSV file has extra blank line at end | Missing `fclose` or extra `fprintf` | Ensure exactly one `\n` per row, call `fclose` before reading |
| `contains` not found | MATLAB version < R2016b | Use `~isempty(strfind(s, sub))` as an alternative |
| Table column access fails | Column name typo or case mismatch | Use `T.Properties.VariableNames` to list exact names |
| `save` creates file in wrong location | Current directory is not where expected | Use `save(fullfile(outputDir, 'file.mat'), ...)` with explicit path |
