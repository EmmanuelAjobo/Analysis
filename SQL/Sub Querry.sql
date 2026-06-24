# 1. Subquery Basics
# A Subquery is essentially a query within a query.
# In sub querries.. you cannot have more than one column

SELECT *
FROM customers
WHERE customer_id IN (SELECT customer_id
						FROM customer_orders
						WHERE tip > 1);
    
SELECT *
FROM customers
WHERE total_money_spent > (SELECT AVG (total_money_spent)
								FROM customers);

# 2. ANY and ALL subquerries statements
# ANY Operator:
# The ANY operator returns true if the comparison is true
# for any value in the set of values returned by the subquery.

SELECT shipper_id, order_id, quantity, unit_price, (quantity * unit_price) AS totalOrderPrice
FROM ordered_items
WHERE (quantity * unit_price) > ANY (SELECT (quantity * unit_price) AS maxTotalOrderPrice
							FROM ordered_items
                            WHERE shipper_id = 1);

SELECT shipper_id, order_id, quantity, unit_price, (quantity * unit_price) AS totalOrderPrice
FROM ordered_items
WHERE (quantity * unit_price) > (SELECT MAX(quantity * unit_price) AS maxTotalOrderPrice
									FROM ordered_items
									WHERE shipper_id = 1);

# ALL Operator:
# The ALL operator returns true only if the comparison is true
# for all values in the set of values returned by the subquery.

SELECT shipper_id, order_id, quantity, unit_price, (quantity * unit_price) AS totalOrderPrice
FROM ordered_items
WHERE (quantity * unit_price) > ALL (SELECT (quantity * unit_price) AS maxTotalOrderPrice
										FROM ordered_items
										WHERE shipper_id = 1);

# 3. EXISTS
# This is just used to check if there are values in the subquery
# it usually takes a lot of time

SELECT *
FROM customers c
WHERE EXISTS (SELECT customer_id
					FROM customer_orders
					WHERE customer_id = c.customer_id);

# 4. Subquerries in the SELECT form
# In the SELECT clause: A subquery can be used in the 
# SELECT clause to calculate a value for each row returned by the outer query.

SELECT first_name, 
       (SELECT AVG(order_total) 
        FROM customer_orders co
        WHERE co.customer_id = cu.customer_id) AS avg_order_amount
FROM customers cu;

# In the FROM clause: A subquery can be used in the FROM clause to create a
# temporary table that can be used within the scope of the outer query.

SELECT product_id, avg_quantity
FROM (SELECT product_id, quantity, (SELECT AVG(quantity)
										FROM ordered_items) avg_quantity
      FROM ordered_items) AS avg_quant;
