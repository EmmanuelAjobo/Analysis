# Group By Function

# 1. Group By Basics
# SELECT column1, AVG(column2) AS something
# FROM table1
# GROUP BY column1
# ORDER BY something;

SELECT customer_id, SUM(tip) as TotalTips
FROM customer_orders
GROUP BY customer_id
ORDER BY TotalTips;

# 2. Aggregate Functions
# SELECT column1, AVG(column2) {Can be COUNT, SUM, MIN, MAX} AS something
# FROM table1
# GROUP BY column1
# ORDER BY something;

# SELECT column1, COUNT(column2) AS count
# FROM table1
# GROUP BY column1
# ORDER BY count {or any column written};

SELECT product_id, tip, COUNT(tip), COUNT( DISTINCT tip)
FROM customer_orders
GROUP BY product_id, tip
ORDER BY product_id, tip;

# 2. HAVING and WHERE Clause
#The WHERE clause is used to filter rows before any grouping or aggregation takes place.
# It works on the individual rows of the table.

#The HAVING clause is used to filter results after grouping has taken place.
# It works on the results of the grouping.

SELECT customer_id, SUM(tip) as TotalTips
FROM customer_orders
GROUP BY customer_id
HAVING TotalTips > 5;

# 3. ROLL UP
SELECT customer_id, SUM(tip) as TotalTips, COUNT(tip) as CountTips
FROM customer_orders
GROUP BY customer_id WITH ROLLUP; #This will give a sum of AGGREGATE columns only

