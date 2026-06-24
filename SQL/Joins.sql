# JOINS
# As a data analyst, you'll often work with data that's stored in relational databases,
# so understanding and using joins is a critical skill.
# This is because the data you need is almost never just in one table.

# If you try to put all your data in one table you would have a lot of data quality issues like 
# redundant data, data duplication, and it would be extremely inefficient. 

# Due to this, data architects, data engineers, and database developers design the schemas in databases...
# ... to store data effectively. This is why we need to use joins as analysts. 
# We can choose what data we need from the tables we need and bring them all into one output.

# 1. INNER JOINS
# An INNER JOIN in SQL is a type of join that returns the rows from both tables where
# there is a match based on the specified condition.
# If there is no match, no rows will be returned.

# SELECT column_name(s)
# FROM table1
# JOIN table2
# 	ON table1.column_name = table2.column_name
# you can then ORDER BY table1.column_name {Make sure to to be specific};

SELECT *
FROM customers c
JOIN customer_orders co
	ON c.customer_id = co.customer_id;

# 2. JOINING on multiple table
# SELECT column_name(s)
# FROM table1
# JOIN table2
# 	ON table1.column_name = table2.column_name
# JOIN table3
# 	ON table2.column_name2 = table3.column_name ;

# 3. JOINING on multiple conditions; you'll be using AND
# SELECT column_name(s)
# FROM table1
# JOIN table2
# 	ON table1.column_name = table2.column_name
#	AND table1.anycolumn_name = table2.anycolumn_name ;

SELECT c.customer_id, first_name, co.order_id
FROM customers c
JOIN customer_orders co
	ON c.customer_id = co.customer_id
ORDER BY c.customer_id, co.order_id;

# 4. OUTER JOINS
# An OUTER JOIN in SQL is a type of join that returns all the rows from one table and the matched rows from another table.
# If there is no match, the result is NULL on the side of the table that doesn't have a match.

## i. LEFT OUTER JOIN
# There is an LEFT OUTER JOIN which will return everything from the “Left” table
# (or the table in the FROM statement).

# SELECT column_name(s)
# FROM table1
# LEFT OUTER JOIN table2
# ON table1.column_name = table2.column_name;
# Here, table1 is the LEFT table and table2 is the RIGHT table.

SELECT c.customer_id, first_name, co.order_id
FROM customers c
LEFT OUTER JOIN customer_orders co
	ON c.customer_id = co.customer_id
ORDER BY c.customer_id, co.order_id;

## ii. RIGHT OUTER JOIN
# There is an RIGHT OUTER JOIN which will return everything from the “Right” table
# (or the table in the RIGHT OUTER JOIN statement).

# SELECT column_name(s)
# FROM table1
# RIGHT OUTER JOIN table2
# ON table1.column_name = table2.column_name;

SELECT c.customer_id, first_name, co.order_id
FROM customers c
RIGHT OUTER JOIN customer_orders co
	ON c.customer_id = co.customer_id
ORDER BY c.customer_id, co.order_id;

# Note: MySQL doesn't have FULL OUTER JOIN

# 5. SELF JOIN
# A SELF JOIN in SQL is a type of join where a table is joined to itself.
# It isn’t an actual built-in join like an INNER JOIN or OUTER JOIN,
# but rather a technique where you can join a table to itself as if it were two tables.

# SELECT a.column_name, b.column_name
# FROM table_name AS a
# JOIN table_name AS b
# ON a.common_field = b.common_field;

SELECT *
FROM customers c
JOIN customers ss;
#	ON c.customer_id, ss.customer_id + 1; 

# 6. CROSS JOINS
# This CROSS JOIN will cobimne all, it will create evry single variation.
# You won't be needing this in a real job
SELECT c.customer_id, c.first_name, co.customer_id, order_id
FROM customers c
CROSS JOIN customer_orders co
ORDER BY c.customer_id;

# 7. NATURAL JOIN
# In this JOIN, you let the database assume the kind of join to use
# Not recommended to use
SELECT *
FROM products p
NATURAL JOIN customer_orders co
ORDER BY p.product_id;

# 8. USING IN JOINS
# SELECT column_name(s)
# FROM table1 t
# JOIN table2 tt
# 	USING column_name
# ORDER BY t.column_name

# 9. UINONS IN JOINS
# The UNION operator in SQL is used to combine the result sets of two or more SELECT statements.
# However, it only includes distinct values.
# The UNION ALL operator does the same, but includes duplicates.
# you can't use order by before a UNION

# UNION SYNTHAX: This is the same as UNION DISTINCT
SELECT first_name, last_name, 'old' AS label
FROM customers
WHERE YEAR(birth_date) < 1950
UNION
SELECT first_name, last_name, 'old' AS label
FROM customers
WHERE YEAR(birth_date) < 1950;

# UNION ALL SYNTHAX
SELECT first_name, last_name, 'old' AS label
FROM customers
WHERE YEAR(birth_date) < 1950
UNION ALL
SELECT first_name, last_name, 'old' AS label
FROM customers
WHERE YEAR(birth_date) < 1950;

# JOINS Use Cases
SELECT DISTINCT p.product_name,
	oi.unit_price,
	p.sale_price,
    p.units_in_stock,
	p.sale_price - oi.unit_price AS profit,
    (p.sale_price - oi.unit_price) * p.units_in_stock AS potential_profit
FROM ordered_items oi
JOIN products p
	USING (product_id)
ORDER BY profit DESC;

SELECT *
FROM products;

SELECT *
FROM supplier_delivery_status;

SELECT *
FROM ordered_items;

SELECT *
FROM suppliers;

SELECT sds.name, oi.shipper_id, oi.shipped_date, s.name, oi.status
FROM ordered_items oi
JOIN supplier_delivery_status sds
	ON oi.status = sds.order_status_id
JOIN suppliers s
	ON oi.shipper_id = s.supplier_id
WHERE sds.name <> 'Delivered'
AND YEAR(shipped_date) < YEAR(NOW()) - 3;