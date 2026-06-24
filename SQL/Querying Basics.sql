# The Querying Basics

# 1. The WHERE clause

SELECT *
FROM customers;

SELECT *
FROM customers
WHERE total_money_spent > 3000;

SELECT *
FROM customers
WHERE city = 'Scranton';

SELECT *
FROM customers
WHERE birth_date > '1985-01-01';

# 2. Comparison Operators: =, +, <, >, Not Equal to ( <>, !=) >=, <=

SELECT *
FROM customer_orders
WHERE tip = 1;

SELECT *
FROM customer_orders
WHERE tip <> 1;

# 3. Logical Operators: AND, OR, NOT
# OR: one of the conditions has be true
# AND: both conditions has to be true

SELECT *
FROM customers
WHERE state = 'PA' AND total_money_spent > 1000;

SELECT *
FROM customers
WHERE (state = 'PA' OR city = 'New York') AND total_money_spent > 1000;

SELECT *
FROM customers
WHERE NOT (total_money_spent > 1000 AND state = 'TX');

# 4. IN and NOT IN Operators: useful for searching multiple value in one column
# IN: this is used for seraching multiple values in one column
# IN NOT: this is the opposite of IN

SELECT *
FROM customers
WHERE state IN ('TX', 'PA', 'IL');

SELECT *
FROM customers
WHERE state NOT IN ('TX', 'PA', 'IL');

# 5. The BETWEEN Operator: this selects values between a given range.
# Make sure to start with the lower range before the high range

SELECT *
FROM customers
WHERE total_money_spent BETWEEN 500 AND 2000;

SELECT *
FROM customers
WHERE birth_date BETWEEN '1990-01-01' AND '2020-01-01';

SELECT *
FROM customers
WHERE city BETWEEN 'D' AND 'S';

# 6. The LIKE Operator
# %K filters the ones that ends with K
# K%  filters the ones that starts with K
# %K% filters the ones that has K anywhere
# _k filters where theres is one character before the letter
# _ identifies one character

SELECT *
FROM customers
WHERE first_name LIKE 'K%';

# 7. ORDER BY Clause: for sorting ascending order ASC and descending order DESC

SELECT *
FROM customers
ORDER BY first_name DESC;

SELECT *
FROM customers
ORDER BY state DESC, total_money_spent ASC;

SELECT *
FROM customers
ORDER BY 8 DESC; # By the column number/position but not adviceable

# 8. LIMIT: Helps with specification

SELECT *
FROM customers
LIMIT 5;

SELECT *
FROM customers
LIMIT 5, 2; # this will take the next 2 records after the first 5

# 9. ALIASING: AS for name something or changing the name

SELECT product_name, (units_in_stock * sale_price) AS PotentialRevenue 
FROM products;
