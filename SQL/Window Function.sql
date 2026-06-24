# A Window Function is a function that performs a calculation across a set of rows that are related to the current row
# Similar to an aggregate function, but a window function does not cause rows to group into a single output row 
# Functions are applied to each row individually, and the result is displayed in a separate column of the output

# 1. Window Functions Basics - Over + Partition By

# i. OVER Clause:
# The OVER clause defines a window or set of rows within the query result set.
# A window function then computes a value for each row in the window.
# You can think of it as a moving or sliding window for each row.

SELECT c.customer_id, first_name, order_total, MAX(order_total) OVER() AS MaxOrderTotal
FROM customers c
JOIN customer_orders co
	ON c.customer_id = co.customer_id;

# ii. PARTITION BY:
# The PARTITION BY clause divides the result set produced by the FROM clause into
# partitions to which the window function is applied.
# In other words, it creates a 'window' for each set of rows
# sharing the same values of the PARTITION BY clause.

SELECT c.customer_id, first_name, order_total, MAX(order_total) OVER(PARTITION BY customer_id) AS MaxOrderTotal
FROM customers c
JOIN customer_orders co
	ON c.customer_id = co.customer_id;


# 2. ROW NUMBER
# ROW_NUMBER() is a window function in SQL that assigns a unique
# row number to each row within the partition of a result set.
# The first row selected has a row number of 1, the second has 2, and so on.

SELECT c.customer_id, first_name, order_total, ROW_NUMBER() OVER()
FROM customers c
JOIN customer_orders co
	ON c.customer_id = co.customer_id;
    
SELECT c.customer_id, first_name, order_total, ROW_NUMBER() OVER(PARTITION BY customer_id ORDER BY order_total DESC)
FROM customers c
JOIN customer_orders co
	ON c.customer_id = co.customer_id;

SELECT c.customer_id, first_name, order_total, ROW_NUMBER()
		OVER(PARTITION BY customer_id ORDER BY order_total ASC) AS rowNum
FROM customers c
JOIN customer_orders co
	ON c.customer_id = co.customer_id
WHERE rowNum < 3;			# THIS WON'T WORK!! INSTEAD DO THIS..

SELECT *
FROM (
	SELECT c.customer_id, first_name, order_total, ROW_NUMBER() OVER(PARTITION BY customer_id ORDER BY order_total ASC) AS rowNum
	FROM customers c
	JOIN customer_orders co
	ON c.customer_id = co.customer_id
) AS rowTable
WHERE rowNum < 3;

# 3. RANK and DENSE RANK
# RANK() and DENSE_RANK() are both window functions in SQL that assign a unique rank
# to each row within a partition of a result set.

# RANK() function assigns a unique rank to each distinct row within a 
# partition but leaves gaps in the ranking for tied rows.
# If two (or more) rows tie for a rank, each tied rows receives the same rank, 
# and then the next rank in the sequence is skipped.
# For example, if two rows tie for rank 1, RANK() gives both rows a rank of 1,
# but the next row receives a rank of 3.

# DENSE_RANK() function also assigns a unique rank to each distinct row within a partition,
# but unlike RANK(), it does not skip any ranks. If two (or more) rows tie for a rank,
# each tied rows receives the same rank, and the next row receives the next rank in the sequence.
# For example, if two rows tie for rank 1, DENSE_RANK() gives both rows a rank of 1,
# and the next row receives a rank of 2.

#RANK()
SELECT *, RANK() OVER()
FROM employees;

SELECT *, RANK() OVER(PARTITION BY department ORDER BY salary DESC)
FROM employees;

SELECT *
FROM (
	SELECT *, RANK() OVER(PARTITION BY department ORDER BY salary DESC) AS rankedRow
	FROM employees) AS rankedTable
WHERE rankedRow < 3;

# DENSE_RANK()
SELECT *,
	DENSE_RANK() OVER(PARTITION BY department ORDER BY salary DESC) AS denseRanked,
    RANK() OVER(PARTITION BY department ORDER BY salary DESC) AS ranked
FROM employees;

SELECT *
FROM (
	SELECT *, DENSE_RANK() OVER(PARTITION BY department ORDER BY salary DESC) AS rankedRow
	FROM employees) AS ranked
WHERE rankedRow < 3;

# 4. LAG and LEAD Functions
# LAG() and LEAD() are window functions in SQL that provide a way to access data from a
# different row in the same result set without using a self-join.
# They are often used in data analysis to compare the current row with the previous or next row.

# LAG() function fetches the value from a row that is a certain number of rows before the current row
# within the same result set. It's useful when you want to compare a value in a row with a value in a preceding row.

# LEAD() function fetches the value from a row that is a certain number of rows after the current row
# within the same result set.

# LAG
SELECT *,
LAG (salary) OVER(),
LEAD (salary) OVER()
FROM employees;

SELECT *,
LAG (salary) OVER(PARTITION BY department ORDER BY employee_id)
FROM employees;

# This shows the amount the are making less
SELECT *, lagCol - salary AS payDiscrepancy
FROM (SELECT *,
	LAG (salary) OVER(PARTITION BY department ORDER BY employee_id) AS lagCol
	FROM employees) AS lagTable;

# This shows the amount they are making more
SELECT *, lagCol - salary AS payDiscrepancy, IF(salary > lagCol, 'MORE', 'LESS')
FROM (SELECT *,
	LEAD (salary) OVER(PARTITION BY department ORDER BY employee_id) AS lagCol
	FROM employees) AS lagTable;
    
