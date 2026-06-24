# What are Stored Procedures?
# Stored Procedures are a way to save SQL code that can be saved and used over and over
# You use a Stored Procedure by “Calling” it which executes the code saved within the Stored Procedure
# Great for storing complex SQL code, simplifying repetitive code, and enhanced performance
# Parameters are variables that are passed as an input or output to a stored procedure. 
# They allow the stored procedure to accept input values from the calling program,
# to perform certain actions based on those input values
# IN Parameters are used to pass input values to the stored procedure
# OUT Parameters are used to return output values from the stored procedure

# Basic syntax of a Stored Procedure:
# CREATE PROCEDURE “procedure_name”()
# BEGIN
# SELECT *
# FROM table1
# END;
# CALL procedure_name();

SELECT *
FROM customer_orders
WHERE order_total > 20;

CREATE PROCEDURE largeOrderTotal ()
	SELECT *
	FROM customer_orders
	WHERE order_total > 20;

CALL largeOrderTotal ();

DELIMITER $$
CREATE PROCEDURE largeOrderTotal2 ()
BEGIN
	SELECT *
	FROM customer_orders
	WHERE order_total > 20;
	SELECT *
	FROM customer_orders
	WHERE order_total > 5;
END $$
DELIMITER ;

CALL largeOrderTotal2();

# 2. Parameters in Stored Procedures

DROP PROCEDURE IF EXISTS ordersByProduct;
DELIMITER $$
CREATE PROCEDURE ordersByProduct(p_product_id_param INT)
BEGIN
	SELECT *
	FROM customer_orders
	WHERE product_id = p_product_id_param;
END $$

CALL ordersByProduct(1001);

DROP PROCEDURE IF EXISTS productDetermineOrder;
DELIMITER $$
CREATE PROCEDURE productDetermineOrder (p_product_id_param INT, p_order_date_param DATE)
BEGIN
	SELECT *
	FROM customer_orders
	WHERE product_id = p_product_id_param
    AND order_date = p_order_date_param;
END $$

CALL productDetermineOrder(1001, '2022-09-20');

# DEFAULT VALUE

DROP PROCEDURE IF EXISTS largeOrderTotal3;
DELIMITER $$
CREATE PROCEDURE largeOrderTotal3 ()
BEGIN
	IF largeOrderTotal3 IS NULL
    THEN SET largeOrderTotal3 = 1001;
	END IF;
	SELECT *
	FROM customer_orders
	WHERE order_total > 20;
END $$

CALL largeOrderTotal3(NULL);

.... WACTH THE VIDEO AGAIN

# OUTPUT PARAMETERS

.... WACTH THE VIDEO AGAIN

# Session vs Local Variables

.... WACTH THE VIDEO AGAIN


