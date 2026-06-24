SELECT *
FROM product_suggestions;

# Using this ` signifies it's a column
ALTER TABLE product_suggestions RENAME COLUMN `ï»¿product_suggestion_id` TO `product_suggestion_id`;

SELECT *
FROM product_suggestions;

# Exporting Data to CSV
SELECT * 
FROM (
 SELECT c.customer_id, first_name, order_total, ROW_NUMBER() OVER(PARTITION BY customer_id ORDER BY order_total DESC) as row_num 
FROM customers c 
JOIN customer_orders co 
   ON c.customer_id = co.customer_id ) AS row_table 
WHERE row_num < 3 ;