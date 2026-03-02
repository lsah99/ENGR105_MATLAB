---
marp: true
theme: default
paginate: true
backgroundColor: #ffffff
---

# Week 10: Strings & File I/O

**MATLAB Introductory Labs — Lab 10**

Topics: String operations, text files, CSV files, readtable, .mat files

---

## Agenda

1. String types in MATLAB (`char` vs `string`)
2. Core string operations
3. Splitting and joining strings
4. Testing string content
5. Number ↔ String conversion
6. `sprintf` vs `fprintf`
7. File I/O workflow
8. Writing and reading text files
9. Writing and reading CSV files
10. `readtable` and the table data type
11. Saving and loading `.mat` files
12. `.mat` vs `.csv` — which to use?
13. Common mistakes
14. Quick reference
15. Exercises and key takeaways

---

## String Types in MATLAB

MATLAB has two string types:

| Type | Syntax | Notes |
|------|--------|-------|
| `char` | Single quotes `'hello'` | Legacy type, character array |
| `string` | Double quotes `"hello"` | Modern type, scalar object |

```matlab
c = 'Hello';      % char array  — class(c) = 'char'
s = "Hello";      % string obj  — class(s) = 'string'

% Convert between them:
c2 = char(s);     % string  → char
s2 = string(c);   % char    → string
```

Most I/O functions (`fprintf`, `fopen`, `strsplit`, etc.) accept **both** types.
Use `string` for new code; `char` is common in older MATLAB examples.

---

## Core String Operations

```matlab
str = 'Hello, MATLAB World!';

length(str)                      % 20  (number of characters)
upper(str)                       % 'HELLO, MATLAB WORLD!'
lower(str)                       % 'hello, matlab world!'
strtrim('  hello  ')             % 'hello'  (removes whitespace)

strfind(str, 'MATLAB')           % 8  (starting index of match)

strrep(str, 'MATLAB', 'Programming')
% 'Hello, Programming World!'

% Concatenation:
a = 'foo';  b = 'bar';
combined = [a, b]                % 'foobar'
combined2 = strcat(a, b)         % 'foobar'
```

These functions work on both `char` arrays and `string` objects.

---

## Splitting and Joining Strings

**Splitting** — break a string into parts using a delimiter:

```matlab
parts = strsplit('one,two,three', ',');
% parts = {'one', 'two', 'three'}   (1×3 cell array of char)

for i = 1:numel(parts)
    fprintf('%s\n', parts{i})
end
% one
% two
% three
```

**Joining** — combine parts back into one string:

```matlab
joined = strjoin({'a', 'b', 'c'}, ' | ');
% joined = 'a | b | c'

joined2 = strjoin({'2024', '01', '15'}, '-');
% joined2 = '2024-01-15'
```

`strsplit` returns a **cell array**; use `{i}` to index into it.

---

## Testing String Content

Use these functions to check whether a string contains a pattern:

```matlab
str = 'Hello, World!';

contains(str, 'World')        % 1  (true)
contains(str, 'world')        % 0  (case-sensitive by default)

startsWith(str, 'Hello')      % 1
endsWith(str, '!')             % 1

% Equality comparisons:
strcmp('abc', 'abc')          % 1  (case-sensitive)
strcmp('ABC', 'abc')          % 0
strcmpi('ABC', 'abc')         % 1  (case-insensitive)

% Pattern matching (wildcards):
% Use regexp for complex patterns:
idx = regexp(str, '[A-Z]');   % positions of capital letters
% idx = [1, 8]
```

---

## Number to String Conversion

Convert numeric values to text for display or file output:

```matlab
s  = num2str(3.14159);        % '3.1416'   (default 5 sig figs)
s2 = num2str(pi, '%.8f');     % '3.14159265'  (format string)
s3 = num2str(42);             % '42'

% Format a full sentence:
msg = sprintf('x = %.3f and n = %d', 3.14, 7);
% msg = 'x = 3.140 and n = 7'

% Combine string and number:
name = 'Score';
val  = 95;
label = [name, ': ', num2str(val)];
% label = 'Score: 95'
```

`sprintf` is the most flexible — it accepts any `printf`-style format string.

---

## String to Number Conversion

Convert text back to numeric values when reading data:

```matlab
n  = str2double('2.718');     % 2.7180  (always returns double)
n2 = str2num('42');           % 42      (evaluates expression)
n3 = str2double('hello');     % NaN     (graceful failure)

% str2double on a cell array:
c = {'1.1', '2.2', '3.3'};
nums = str2double(c);         % [1.1, 2.2, 3.3]  (numeric array)

% Check for failed conversion:
val = str2double(input_str);
if isnan(val)
    error('Input is not a valid number: %s', input_str)
end
```

Prefer `str2double` over `str2num` — it is safer and works on cell arrays.

---

## sprintf vs fprintf

Both format text using `printf`-style format specifiers.

| Function | What it does | Returns |
|----------|-------------|---------|
| `sprintf` | Formats into a string variable | `char` array |
| `fprintf` | Formats and prints immediately | nothing |

```matlab
% sprintf — store the result:
msg = sprintf('pi is approximately %.4f', pi);
disp(msg)            % pi is approximately 3.1416
title(msg)           % use as a plot title

% fprintf to Command Window:
fprintf('pi is approximately %.4f\n', pi);

% fprintf to a file (see next slides):
fprintf(fid, 'pi is approximately %.4f\n', pi);
```

Key `\n` = newline. `%d` = integer. `%f` = float. `%s` = string. `%e` = scientific.

---

## File I/O Workflow

The standard pattern for all file operations: **open → read/write → close**.

```matlab
% --- Writing ---
fid = fopen('output.txt', 'w');   % 'w' = write (create or overwrite)
if fid == -1
    error('Cannot open file for writing!')
end
fprintf(fid, 'Hello, file!\n');
fclose(fid);

% --- Reading ---
fid = fopen('output.txt', 'r');   % 'r' = read
if fid == -1
    error('Cannot open file for reading!')
end
% ... read operations ...
fclose(fid);
```

**Always** check `fid == -1`. It means the file could not be opened
(wrong path, permission denied, drive full, etc.).

---

## fopen Mode Strings

| Mode | Meaning |
|------|---------|
| `'r'` | Read (file must exist) |
| `'w'` | Write — create new or overwrite existing |
| `'a'` | Append — add to end of existing file (or create) |
| `'r+'` | Read and write (file must exist) |
| `'w+'` | Read and write (create or overwrite) |

```matlab
% Append to an existing log file:
fid = fopen('log.txt', 'a');
fprintf(fid, '[%s] Run completed\n', datestr(now));
fclose(fid);
```

After `fclose`, MATLAB flushes all buffers and releases the file handle.
Forgetting `fclose` can leave the file locked until MATLAB exits.

---

## Writing a Text File

```matlab
fid = fopen('report.txt', 'w');
if fid == -1
    error('Could not open report.txt')
end

fprintf(fid, 'MATLAB Report\n');
fprintf(fid, '=============\n\n');
fprintf(fid, 'Generated:  %s\n\n', datestr(now));
fprintf(fid, 'Pi         = %.6f\n', pi);
fprintf(fid, 'e          = %.6f\n', exp(1));
fprintf(fid, 'sqrt(2)    = %.6f\n', sqrt(2));

fclose(fid);
fprintf('Wrote report.txt successfully.\n')
```

Note: `fprintf(fid, ...)` with a file ID writes to the **file**.
`fprintf(...)` without a file ID writes to the **Command Window** (stdout).

---

## Reading a Text File Line by Line

```matlab
fid = fopen('report.txt', 'r');
if fid == -1
    error('Could not open report.txt')
end

line_count = 0;
line = fgetl(fid);            % reads one line (strips newline)

while ischar(line)            % fgetl returns -1 (integer) at EOF
    line_count = line_count + 1;
    fprintf('Line %2d: %s\n', line_count, line)
    line = fgetl(fid);        % advance to next line
end

fclose(fid);
fprintf('Total lines: %d\n', line_count)
```

`fgetl` strips the trailing newline character.
`fgets` keeps it (useful when you need to preserve exact line endings).

---

## Writing a CSV File Manually

```matlab
fid = fopen('students.csv', 'w');
if fid == -1; error('Cannot open students.csv'); end

% Write header row:
fprintf(fid, 'Name,Score,Grade\n');

% Data:
names  = {'Alice', 'Bob', 'Carol', 'David'};
scores = [92,       78,    85,      61    ];
grades = {'A',     'C',   'B',     'D'   };

for i = 1:numel(names)
    fprintf(fid, '%s,%d,%s\n', names{i}, scores(i), grades{i});
end

fclose(fid);
fprintf('Wrote %d rows to students.csv\n', numel(names))
```

The resulting file is plain text — open it in Excel, Python, or any editor.

---

## Reading CSV with readtable

`readtable` reads a CSV (or Excel) file into a MATLAB **table** object:

```matlab
T = readtable('students.csv');
disp(T)
%     Name     Score    Grade
%     _____    _____    _____
%     Alice      92      A
%     Bob        78      C
%     Carol      85      B
%     David      61      D

T.Score              % [92; 78; 85; 61]  — access column by name
mean(T.Score)        % 79.0
max(T.Score)         % 92

% Filter rows:
T(T.Score > 80, :)   % rows where Score > 80
```

No manual `fopen`/`fclose` needed — `readtable` handles everything.

---

## The Table Data Type

`readtable` returns a MATLAB `table` — a powerful 2-D data container.

```matlab
T = readtable('students.csv');

% Access by column name:
T.Name           % cell array of names
T.Score          % numeric vector

% Access by position:
T{:, 2}          % all rows, column 2 (as array)
T{1, :}          % first row (as cell)

% Sort by Score descending:
T_sorted = sortrows(T, 'Score', 'descend');

% Add a new column:
T.Passed = T.Score >= 60;

% Write table back to CSV:
writetable(T, 'students_updated.csv');
```

Tables allow mixed types (numbers + strings) in one object — like a spreadsheet.

---

## Saving and Loading .mat Files

`.mat` is MATLAB's native binary format. It preserves all variable types exactly.

```matlab
% --- Saving ---
a = [1, 2, 3];
b = 'Hello';
M = magic(4);

save('mydata.mat', 'a', 'b', 'M')   % save specific variables
save('workspace.mat')               % save entire workspace

% --- Loading ---
clear a b M                         % remove from workspace
load('mydata.mat')                  % restore all saved variables
disp(a)                             % [1 2 3]

% Load into a struct (avoid polluting workspace):
S = load('mydata.mat');
S.a       % [1 2 3]
S.M       % 4×4 magic square
```

---

## .mat vs .csv — Which to Use?

| Aspect | `.mat` | `.csv` |
|--------|--------|--------|
| Format | Binary (compact) | Plain text |
| Human-readable | No | Yes |
| Other tools | MATLAB only | Excel, Python, R, … |
| Supported types | All MATLAB types | Numbers and strings |
| Speed for large data | Fast | Slower |
| Precision | Exact double | Limited by format string |
| Use case | MATLAB-only workflows | Data sharing |

**Rule of thumb:**
- Sharing data with others or other tools → use `.csv`
- Saving intermediate results for your own MATLAB workflow → use `.mat`

---

## Common Mistakes

**1. Not checking `fid == -1`**
If the file cannot be opened, `fid` is `-1`. All subsequent `fprintf(fid,...)` calls silently fail or write garbage.

**2. Forgetting `fclose`**
The file may stay locked (especially on Windows). Changes may not be flushed to disk.

**3. `fprintf` without `fid`**
`fprintf('data\n')` prints to the Command Window, not to your file.

**4. `fgetl` at end-of-file**
`fgetl` returns the integer `-1` at EOF, not an empty string. Always use `ischar(line)` to check.

**5. `readtable` column name mangling**
Column headers with spaces or special characters get modified (e.g., `'First Name'` → `FirstName`). Check `T.Properties.VariableNames`.

**6. `str2num` on invalid input**
`str2num('hello')` returns `[]` (empty), not `NaN`. Use `str2double` for safer behavior.

---

## Quick Reference — String Functions

| Function | Purpose | Example |
|----------|---------|---------|
| `length(s)` | Number of characters | `length('abc')` → 3 |
| `upper(s)` | Uppercase | `upper('hi')` → `'HI'` |
| `lower(s)` | Lowercase | `lower('HI')` → `'hi'` |
| `strtrim(s)` | Remove whitespace | `strtrim(' a ')` → `'a'` |
| `strfind(s,p)` | Find pattern index | `strfind('abc','b')` → 2 |
| `strrep(s,o,n)` | Replace substring | `strrep('abc','b','X')` |
| `strsplit(s,d)` | Split by delimiter | `strsplit('a,b',',')` |
| `strjoin(c,d)` | Join cell array | `strjoin({'a','b'},' ')` |
| `strcmp(a,b)` | Case-sensitive compare | `strcmp('a','a')` → 1 |
| `strcmpi(a,b)` | Case-insensitive compare | `strcmpi('A','a')` → 1 |
| `num2str(n)` | Number to char | `num2str(3.14)` |
| `str2double(s)` | String to double | `str2double('2.5')` |
| `sprintf(fmt,…)` | Format to string | `sprintf('%.2f',pi)` |

---

## Quick Reference — File I/O Functions

| Function | Purpose |
|----------|---------|
| `fopen(name, mode)` | Open file; returns file ID |
| `fclose(fid)` | Close file |
| `fprintf(fid, fmt, …)` | Write formatted text to file |
| `fgetl(fid)` | Read one line (strip newline) |
| `fgets(fid)` | Read one line (keep newline) |
| `fscanf(fid, fmt)` | Read formatted data |
| `feof(fid)` | Test for end-of-file |
| `readtable(file)` | Read CSV/Excel into table |
| `writetable(T, file)` | Write table to CSV/Excel |
| `save(file, vars…)` | Save variables to .mat |
| `load(file)` | Load variables from .mat |
| `csvread(file)` | Read numeric CSV (legacy) |
| `csvwrite(file, M)` | Write numeric CSV (legacy) |

---

## Exercise 1 — Count Vowels

Write a function `count_vowels(sentence)` that returns the number of vowels (a, e, i, o, u) in a string, case-insensitive.

```matlab
function n = count_vowels(sentence)
    % Convert to lowercase so we only check 5 letters
    s = lower(sentence);
    n = 0;
    vowels = 'aeiou';
    for i = 1:length(s)
        if any(s(i) == vowels)
            n = n + 1;
        end
    end
end

% Test:
count_vowels('Hello, MATLAB World!')   % expected: 5
count_vowels('The quick brown fox')    % expected: 5
```

**Bonus:** Can you do it in one line using `sum` and `ismember`?

---

## Exercise 2 — Temperature CSV

Create a CSV file `temperatures.csv` with city temperature data, then read it back and find the hottest city in July.

```matlab
% Part A — write the file:
cities = {'Boston','Miami','Denver','Seattle','Phoenix'};
% Columns: City, Jan, Apr, Jul, Oct (average °F)
data = [28  46  74  55;
        67  76  89  77;
        30  47  74  50;
        46  52  66  53;
        54  68  105 84];

fid = fopen('temperatures.csv', 'w');
fprintf(fid, 'City,Jan,Apr,Jul,Oct\n');
for i = 1:5
    fprintf(fid, '%s,%d,%d,%d,%d\n', cities{i}, data(i,:));
end
fclose(fid);

% Part B — read back and find hottest July:
T = readtable('temperatures.csv');
[~, idx] = max(T.Jul);
fprintf('Hottest in July: %s (%.0f F)\n', T.City{idx}, T.Jul(idx))
```

---

## Exercise 3 — Multiplication Table File

Write a 5×5 multiplication table to a tab-separated text file, then read it back and verify one entry.

```matlab
% Write:
fid = fopen('mult_table.txt', 'w');
for row = 1:5
    for col = 1:5
        fprintf(fid, '%4d', row * col);
        if col < 5; fprintf(fid, '\t'); end
    end
    fprintf(fid, '\n');
end
fclose(fid);

% Read back:
fid = fopen('mult_table.txt', 'r');
M = zeros(5);
for row = 1:5
    line = fgetl(fid);
    vals = str2double(strsplit(strtrim(line), '\t'));
    M(row, :) = vals;
end
fclose(fid);

disp(M)           % verify: M(3,4) should be 12
```

---

## Key Takeaways

- MATLAB has two string types: `char` (legacy, single quotes) and `string` (modern, double quotes). Most functions accept both.

- Core string tools: `upper`, `lower`, `strfind`, `strrep`, `strsplit`, `strjoin`, `strcmp`, `contains`, `startsWith`, `endsWith`.

- `num2str` and `str2double` convert between numbers and text. `sprintf` formats a string without printing it.

- File I/O pattern: `fopen` → check `fid ~= -1` → `fprintf`/`fgetl` → `fclose`. Never skip the check or the close.

- `fprintf(fid, ...)` writes to a file. `fprintf(...)` writes to the Command Window.

- `fgetl` returns `-1` at end-of-file — test with `ischar(line)`.

- `readtable` is the easiest way to load a CSV into MATLAB. Access columns by name: `T.ColumnName`.

- `.mat` files are fast, exact, and MATLAB-only. `.csv` files are portable but text-only.

---

## Lab 10 Complete

**Strings & File I/O** — covered in this deck:

| Topic | Key Functions |
|-------|---------------|
| String operations | `upper`, `lower`, `strfind`, `strrep` |
| Splitting/joining | `strsplit`, `strjoin` |
| Testing content | `contains`, `strcmp`, `startsWith` |
| Conversion | `num2str`, `str2double`, `sprintf` |
| Writing files | `fopen('w')`, `fprintf(fid,…)`, `fclose` |
| Reading files | `fopen('r')`, `fgetl`, `fclose` |
| CSV files | Manual `fprintf` or `readtable`/`writetable` |
| Binary data | `save`, `load` |

**Next: Lab 11 — Numerical Methods**
Root finding, differentiation, integration, interpolation, ODEs
