# 1. Regular Expression Methods

# REGEXP (or RLIKE): This is a pattern match operator, which is used to match a column
# value against a pattern using a regular expression.
# If the value matches the pattern, the REGEXP operator returns 1, otherwise it returns 0.
# SELECT column_name 
# FROM table_name 
# WHERE column_name REGEXP 'pattern';

# NOT REGEXP (or NOT RLIKE): This is the negation of REGEXP.
# It returns 1 if the column value does not match the pattern, and 0 if it does.
# SELECT column_name 
# FROM table_name 
# WHERE column_name NOT REGEXP 'pattern';

# REGEXP_LIKE(string, pattern, [match_type]): This function is similar to REGEXP,
# but it allows you to specify a match type. The match type can include 'c' for case-sensitive matching,
# 'i' for case-insensitive matching, 'm' for multi-line mode, 'n' for Unix newline mode, and 'u' for Unicode mode.
# SELECT column_name 
# FROM table_name 
# WHERE REGEXP_LIKE(column_name, 'pattern', 'i');

# REGEXP_INSTR(string, pattern, [position, occurrence, match_type, return_end]):
# This function returns the starting index of the first occurrence of the pattern in the string.
# If the pattern is not found, it returns 0.
# SELECT REGEXP_INSTR(column_name, 'pattern') 
# FROM table_name;

# REGEXP_SUBSTR(string, pattern, [position, occurrence, match_type]):
# This function returns the substring of the string that matches the pattern.
# If no match is found, it returns NULL.
# SELECT REGEXP_SUBSTR(column_name, 'pattern') 
# FROM table_name;

# REGEXP_REPLACE(string, pattern, replacement, [position, occurrence, match_type]):
# This function replaces occurrences of the pattern in the string with a
# replacement string and returns the resulting string.
# SELECT REGEXP_REPLACE(column_name, 'pattern', 'replacement') 
# FROM table_name;

SELECT *
FROM customers
WHERE first_name LIKE '%K%';

SELECT *
FROM customers
WHERE first_name REGEXP 'K';

SELECT first_name, REGEXP_REPLACE(first_name, 'a', 'b')
FROM customers;

SELECT first_name, REGEXP_LIKE(first_name, 'a')
FROM customers;

SELECT first_name, REGEXP_INSTR(first_name, 'a')
FROM customers;

SELECT first_name, REGEXP_SUBSTR(first_name, 'char')
FROM customers;

# 2. Regular Expression Metacharacters

# [-.^$*+?}|
# ^: Matches the start of a line.
# $: Matches the end of a line.
# .: Matches any single character except a newline character.
# [...]: Matches any one character enclosed in the square brackets.
# If the first character is "^", it matches any character not enclosed in the brackets.
# [^...]: Matches any character not enclosed in the brackets.
# p1|p2|p3: Matches any of the patterns p1, p2, or p3.
# *: Matches zero or more occurrences of the preceding character or pattern.
# +: Matches one or more occurrences of the preceding character or pattern.
# ?: Matches zero or one occurrence of the preceding character or pattern.
# {n}: Matches exactly n occurrences of the preceding character or pattern.
# {n,}: Matches n or more occurrences of the preceding character or pattern.
# {n,m}: Matches between n and m (inclusive) occurrences of the preceding character or pattern.
# ( ... ): Groups characters or patterns together.
# \b: Matches a word boundary.
# \B: Matches a non-word boundary.
# \d: Matches any digit.
# \D: Matches any non-digit character.
# \s: Matches any whitespace character.
# \S: Matches any non-whitespace character.
# \w: Matches any word character (equivalent to [a-zA-Z0-9_]).
# \W: Matches any non-word character.
# \n: Matches a newline character.
# \r: Matches a carriage return character.
# \t: Matches a tab character.
# \: Matches a backslash character.

SELECT *
FROM customers
WHERE first_name REGEXP '[a-c]';

SELECT *
FROM customers
WHERE total_money_spent REGEXP '[0-2]';

SELECT *
FROM customers
WHERE total_money_spent REGEXP '0-2'; # This means you are looking for the exact 0-2: its a string

SELECT *
FROM customers
WHERE phone REGEXP '6.'; #This will bring out with any amount of value after it

SELECT *
FROM customers
WHERE first_name REGEXP 'k...n';

SELECT *
FROM customers
WHERE first_name REGEXP '^k'; # This gives anyhting that starts with the letter k

SELECT *
FROM customers
WHERE first_name REGEXP 'n$'; # This gives anyhting that ends with the letter n

SELECT *
FROM customers
WHERE first_name REGEXP 'obi.*'; # This * shows it does need to have something after. ocurrences

SELECT *
FROM customers
WHERE first_name REGEXP 'obi.+'; # This + say it has to at least have one occurence

SELECT *
FROM customers
WHERE first_name REGEXP 'obi.?'; # This shows it havs to have 0 or 1 occurence

SELECT *
FROM customers
WHERE first_name REGEXP 'k.?n'; # This will look for k with 0 or 1 character then n

SELECT *
FROM customers
WHERE first_name REGEXP 'k.{3}n';

# Same with
SELECT *
FROM customers
WHERE first_name REGEXP 'k...n';

SELECT *
FROM customers
WHERE first_name REGEXP 'kev|Mic'; #This serves like either look for this or that
