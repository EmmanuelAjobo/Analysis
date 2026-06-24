# TRIGGER

# Basic syntax for Trigger:
# CREATE TRIGGER trigger_name 
# trigger_time trigger_event ON table_name 
# FOR EACH ROW 
# trigger_body;

SELECT *
FROM client_invoices;

SELECT *
FROM client_payments;

DELIMITER $$
CREATE TRIGGER update_invoices_with_payments
	AFTER INSERT ON client_payments
	FOR EACH ROW
BEGIN
	UPDATE client_invoices
    SET total_paid = total_paid + NEW.amount_paid
    WHERE invoice_id = NEW.invoice_id;
END $$

INSERT INTO client_payments
VALUES (11, 1001, 3, '2023-04-24', 1003.87); # It worked

# Now the trigger to remove
DELIMITER $$
CREATE TRIGGER update_invoices_when_deleted
	AFTER DELETE ON client_payments
	FOR EACH ROW
BEGIN
	UPDATE client_invoices
    SET total_paid = total_paid - OLD.amount_paid
    WHERE invoice_id = OLD.invoice_id;
END $$

DELETE FROM client_payments
WHERE payment_id = 11;		# it worked

SELECT *
FROM client_invoices;

SELECT *
FROM client_payments;

# 3. Viewing and deleting triggers

SHOW TRIGGERS;

SHOW TRIGGERS
WHERE Event = 'INSERT';

DROP TRIGGER IF EXISTS update_invoices_when_deleted;

# If you want to update a trigger.. you can't on SQL
# so, you delete and write it again

# 4. Creating and Updating Events
# In order to use Events you need to have your Event Scheduler on.

# Syntax to create an Event:
# CREATE EVENT event_name
# ON SCHEDULE schedule
# DO
# Event_body;

# You can check and update this using this code:
# SHOW VARIABLES LIKE ‘event%’;
# SET event_scheduler = ‘ON’

SHOW VARIABLES LIKE 'event%';

# To reset
SET event_scheduler = 'ON';

SELECT *
FROM customer_orders
ORDER BY order_date ASC;

... Wacth the video again
