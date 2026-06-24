# Data Types Introduction

# 1. Numeric Functions
SELECT product_name, units_in_stock, ROUND (units_in_stock, 2) AS twoSigFig
FROM products;

SELECT product_name, units_in_stock, ROUND (units_in_stock) AS wholeFig # will round to the nearest whole number
FROM products;

SELECT product_name, units_in_stock, CEILING(units_in_stock) AS upFig # Ceiling will round it up
FROM products;

SELECT product_name, units_in_stock, FLOOR(units_in_stock) AS downFig # Floor will round it down
FROM products;

SELECT ABS(4.6) AS positiveValue; #This will give positive values only

# 2. String Funcrions
SELECT LENGTH('sky');

SELECT first_name, LENGTH(first_name) AS NumberOfLetter
FROM customers
ORDER BY NumberOfLetter;

SELECT first_name, UPPER(first_name), LOWER(first_name)
FROM customers;

SELECT TRIM('   sky'); #this TRIM will remove spaces. same with LTRIM and RTRIM

SELECT first_name, LEFT(first_name, 3), RIGHT(first_name, 3)
FROM customers;

SELECT SUBSTRING('Alexander', 2, 3);

SELECT phone, SUBSTRING(phone, 1, 3), SUBSTRING(phone, 5, 3), SUBSTRING(phone, 9, 4)
FROM customers;

SELECT phone, REPLACE(phone, '-', '')
FROM customers;

SELECT first_name, LOCATE('Mic', first_name)
FROM customers;

SELECT CONCAT('Jesu','Tofunmi');

SELECT phone, SUBSTRING(phone, 1, 3) AS one, SUBSTRING(phone, 5, 3) AS two, SUBSTRING(phone, 9, 4) AS three,
	CONCAT(SUBSTRING(phone, 1, 3), SUBSTRING(phone, 5, 3), SUBSTRING(phone, 9, 4)) AS joinedTogether
FROM customers;

# 3. Date and Date Format Funcrions
SELECT *
FROM customers;

SELECT NOW(); # This will give the current date time you are running the query

SELECT NOW(), CURDATE(), CURTIME();

SELECT YEAR(NOW()), MONTH(NOW()), DAY(NOW());

SELECT DAYNAME(NOW());

SELECT *
FROM customer_orders
WHERE YEAR(order_date) + 3 = YEAR(NOW());

SELECT order_date, DAYNAME(order_date), MONTHNAME(order_date)
FROM customer_orders;

SELECT birth_date, DATE_FORMAT(birth_date, '%D %M %Y')
FROM customers;

SELECT birth_date, DATE_FORMAT(birth_date, '%D %m %Y')
FROM customers;

SELECT birth_date, DATE_FORMAT(birth_date, '%d-%m-%Y')
FROM customers;

# https://dev.mysql.com/doc/refman/8.0/en/date-and-time-functions.html

# 4. The IF Function
SELECT tip,
IF(tip > 1, 'Amazing!!', 'Cheap!!')
FROM customer_orders;

SELECT order_total, tip,
IF(tip > 2, order_total * 0.75, order_total * 1.1) AS newOrder_total 
FROM customer_orders;

# CASE Statements
# A Case Statement is a conditional control flow structure that allows you to perform conditional logic.
# The Basic syntax:
# CASE expression
#     WHEN value1 THEN result1
#     WHEN value2 THEN result2
#     ...
#     [ELSE else_result]
# END

SELECT units_in_stock,
CASE
    WHEN units_in_stock < 20 THEN 'Order Now!'
    WHEN units_in_stock BETWEEN 21 AND 50 THEN 'Check in 3 days!'
    WHEN units_in_stock > 50 THEN 'In Stock!'
    ELSE 'Out of Stock!'
END AS OrderStatus
FROM products;

# Cast and Convert Functions
SELECT CAST("2025-08-25" AS DATETIME);

SELECT birth_date,
CAST(birth_date AS DATETIME)
FROM customers;

SELECT birth_date,
CAST(birth_date AS DATETIME),
CONVERT(birth_date, DATETIME)
FROM customers;

