# CTES
# CTE stands for Common Table Expression
# CTE is not stored as an object or in memory and last only during the execution of a query
# Similar to a Subquery, but a CTE can be self-referencing
# ... (a recursive CTE) or can be referenced multiple times in the same query ...
# CTEs are often used for be better readability and recursion

# Temp Tables
# Temporary Tables are special types of tables that let you store a temporary result set in memory 
# You can reuse this temp table multiple times in a single session
# Great for storing complex queries that you want to reuse
# Temp tables are great for reducing the complexity of queries, ...
# ... storing intermediate result sets, and improving performance

# USING CTE
SELECT *
FROM customer_orders;

SELECT product_id, SUM(order_total), SUM(tip), COUNT(tip) 
FROM customer_orders
WHERE tip <> 0
GROUP BY product_id;

WITH CTE_Example AS (
		SELECT product_id, SUM(order_total), SUM(tip), COUNT(tip) 
		FROM customer_orders
		WHERE tip <> 0
		GROUP BY product_id
        )
SELECT * #this has to come immediately after the CTE
FROM CTE_Example
WHERE `SUM(tip)` > 3;

WITH CTE_Example AS (
		SELECT product_id, SUM(order_total), SUM(tip), COUNT(tip) 
		FROM customer_orders
		WHERE tip <> 0
		GROUP BY product_id
        )
SELECT product_id, ROUND(`SUM(tip)`/`COUNT(tip)`, 1)
FROM CTE_Example
WHERE `SUM(tip)` > 3;

# You can also name the cte columns
WITH CTE_Example (product_id, sum_order_total, sum_tip, count_tip) AS (
		SELECT product_id, SUM(order_total), SUM(tip), COUNT(tip) 
		FROM customer_orders
		WHERE tip <> 0
		GROUP BY product_id
        )
SELECT product_id, ROUND(sum_tip/count_tip, 2)
FROM CTE_Example;

SELECT product_id, ROUND(`SUM(tip)`/`COUNT(tip)`, 2)
FROM (SELECT product_id, SUM(order_total), SUM(tip), COUNT(tip) 
		FROM customer_orders
		WHERE tip <> 0
		GROUP BY product_id
	) AS SubqueryExample
GROUP BY product_id;

# Craeting multiple CTE
WITH CTE_Example (product_id, sum_order_total, sum_tip, count_tip) AS (
		SELECT product_id, SUM(order_total), SUM(tip), COUNT(tip) 
		FROM customer_orders
		WHERE tip <> 0
		GROUP BY product_id
),
CTE_Example_2 AS (SELECT product_id, SUM(order_total), SUM(tip), COUNT(tip) 
		FROM customer_orders
		GROUP BY product_id
)
SELECT *
FROM CTE_Example C1
JOIN CTE_Example_2 C2
	ON c1.product_id = c2.product_id;
    
WITH CTE_Example (product_id, sum_order_total, sum_tip, count_tip) AS (
		SELECT product_id, SUM(order_total), SUM(tip), COUNT(tip) 
		FROM customer_orders
		WHERE tip <> 0
		GROUP BY product_id
),
CTE_Example_2 AS (SELECT product_id, SUM(order_total), SUM(tip), COUNT(tip) 
		FROM customer_orders
		GROUP BY product_id
)
SELECT *
FROM CTE_Example C1
RIGHT JOIN CTE_Example_2 C2
	ON c1.product_id = c2.product_id;

# RECURSION IN CTE
# Recursion in CTEs is a concept where the CTE refers to itself,
# creating a loop that continues until a certain condition is met.
# This is particularly useful for dealing with hierarchical or tree-structured data.

# 	WITH RECURSIVE cte_name AS (
#  		SELECT column A, column B
#  		FROM table1
#  		WHERE condition
#  		UNION ALL
#  		SELECT column A, column B
#  		FROM cte_name
#  		WHERE condition
#	)
# SELECT * FROM cte_name;

SELECT *
FROM employees;

WITH RECURSIVE CTE_Example AS
(	SELECT 1 AS X
	UNION ALL # RECURSIVE CTE wll always take a UNION ALL
	SELECT x + 1
	FROM CTE_Example
	WHERE x < 10
)
SELECT X
FROM CTE_Example;

SELECT *
FROM employees;

SELECT 	employee_id, first_name, last_name, boss_id, 0 AS hierachy_level
FROM employees
WHERE boss_id IS NULL;

WITH RECURSIVE Company_hierachy AS
(	SELECT 	employee_id, first_name, last_name, boss_id, 0 AS hierachy_level
	FROM employees
	WHERE boss_id IS NULL
    
	UNION ALL
    
	SELECT e.employee_id, e.first_name, e.last_name, e.boss_id, hierachy_level + 1
	FROM employees e, Company_hierachy ch
	WHERE e.boss_id = ch.employee_id
)	SELECT ch.first_name Employee_First_Name, ch.last_name Employee_Last_Name,
			e.first_name Boss_First_Name, e.last_name Boss_Last_Name, hierachy_level
	FROM Company_hierachy ch
	JOIN employees e
		ON ch.boss_id = ch.employee_id;

# USING TEMPORARY TABLES
# If you exist yur current session when creating this.. it will stop working
# so, you will have to create another temp table

CREATE TEMPORARY TABLE temp_Table (
	first_name varchar (50),
    last_name varchar (50),
    favourite_movie varchar (100)
    );

SELECT *
FROM temp_Table;

INSERT INTO temp_Table
VALUES ('Jesutofunmi', 'Ajobo', 'Mr.Queen');
        
SELECT *
FROM temp_Table;       
        
# OPTION 2: The most used
CREATE TEMPORARY TABLE temp_Table2 (
	SELECT *
    FROM employees
    WHERE salary > 50000
    );

SELECT *
FROM temp_Table2;

# TEMP TABLE vs CTE
# 1. How are they stored in memory
# 2. How they handle complex query

# This won't work! It's wrong
SELECT *, ROW_NUMBER () OVER (PARTITION BY department ORDER BY salary DESC) rowNum
FROM employees
WHERE rowNum > 2;

WITH CTE_Sxample AS 
(	SELECT *, ROW_NUMBER () OVER (PARTITION BY department ORDER BY salary DESC) rowNum
	FROM employees )
SELECT *
FROM CTE_Sxample
WHERE rowNum > 2;

# If you are going to be need it over and over again
CREATE TEMPORARY TABLE tempTablee
	SELECT *, ROW_NUMBER () OVER (PARTITION BY department ORDER BY salary DESC) rowNum
	FROM employees;
    
SELECT *
FROM tempTablee;

# NOTES
# Both temporary tables and Common Table Expressions (CTEs) are
# used to store and manipulate intermediate results in SQL,
# but they have different characteristics and use cases.
# Here's a comparison:

# Temporary Tables
# 1. Scope: Temporary tables are available for the duration of the session in which they are created.
# They can be used across multiple queries and statements within that session.
# 2. Performance: Temporary tables can be indexed, which can improve performance for large datasets.
# They also allow for statistics, which can help the query optimizer make better decisions.
# 3. Usage: Temporary tables are useful when you need to refer to the same intermediate result
# set multiple times in different queries or procedures,
# or when you're working with a very large amount of data.

# Common Table Expressions (CTEs):
# 1. Scope: CTEs are available only for the duration of the single query in which they are defined.
# They cannot be used across multiple queries.
# 2. Performance: CTEs cannot be indexed and do not have statistics.
# For large datasets, this can lead to slower performance compared to temporary tables.
# 3. Usage: CTEs are useful for breaking down complex queries into simpler, more readable parts.
# They also support recursion, which can be used to handle hierarchical data.

# Which is better?
# The choice between temporary tables and CTEs depends on the specific requirements of your task.
# If you're dealing with large amounts of data, need to use the result set in multiple queries,
# or need to improve performance with indexing, a temporary table might be the better choice.

# If you're looking to improve query readability, simplify complex queries,
# or handle hierarchical data with recursion, a CTE might be more suitable.

# Remember, these are not mutually exclusive. In many real-world scenarios,
# you might find yourself using both temporary tables and CTEs to accomplish different tasks.