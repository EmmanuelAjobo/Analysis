# Data cleaning, also known as data cleansing or data scrubbing,
# is the process of identifying and correcting (or removing) errors in a dataset.
# This could include dealing with missing values,
# incorrect values, inconsistent formats,and duplicate data.
# As a data analyst, data cleaning is a crucial step before any analysis or modeling can be done.

# The DISTINCT keyword can be used in a SELECT statement to remove duplicate rows from the result set.
# If you want to permanently remove duplicates from a table,
# you might need to create a new table with the duplicates removed,
# and then replace the original table with the new one.

SELECT *
FROM customer_sweepstakes;

# Renaming the columns
ALTER TABLE customer_sweepstakes RENAME COLUMN `ï»¿sweepstake_id` TO `sweepstake_id`;

SELECT *
FROM customer_sweepstakes;

# REMOVING DUPLICATES
## Method 1
SELECT customer_id, COUNT(customer_id)
FROM customer_sweepstakes
GROUP BY customer_id
HAVING COUNT(customer_id) > 1;

## Method 2: Windows Function
SELECT *
FROM ( SELECT customer_id,
	ROW_NUMBER () OVER (PARTITION BY customer_id ORDER BY customer_id) AS rowNumber
	FROM customer_sweepstakes) AS rowTable
WHERE rowNumber > 1;

## Deleting Duplicates
SELECT sweepstake_id,
		ROW_NUMBER () OVER (PARTITION BY customer_id ORDER BY customer_id) AS rowNumber
		FROM customer_sweepstakes;

SELECT sweepstake_id
	FROM (
		SELECT sweepstake_id,
		ROW_NUMBER () OVER (PARTITION BY customer_id ORDER BY customer_id) AS rowNumber
		FROM customer_sweepstakes) AS rowTable
	WHERE rowNumber > 1;

DELETE FROM customer_sweepstakes
WHERE sweepstake_id IN (
	SELECT sweepstake_id
	FROM (
		SELECT sweepstake_id,
		ROW_NUMBER () OVER (PARTITION BY customer_id ORDER BY customer_id) AS rowNumber
		FROM customer_sweepstakes) AS rowTable
	WHERE rowNumber > 1
						);

SELECT *
FROM customer_sweepstakes;

# STANDARDIZE DATA
# MySQL provides a variety of string functions that you can use to
# standardize the format of your data. For example, you can use the LOWER()
# or UPPER() functions to convert text to lower or upper case, the TRIM()
# function to remove leading and trailing whitespace,
# and the DATE_FORMAT() function to standardize the format of date values.
## Note: From Regular Expression: Here is how to remove characters once

SELECT phone, REGEXP_REPLACE(phone, '[()-/+]', '') 
FROM customer_sweepstakes;

## Then now you update the table
UPDATE customer_sweepstakes
SET phone = REGEXP_REPLACE(phone, '[()-/+]', '');

SELECT *
FROM customer_sweepstakes;

SELECT phone, SUBSTRING(phone,1,3) AS firstset,
		SUBSTRING(phone,4,3) AS secondset,
        SUBSTRING(phone,7,4) AS thirdset
FROM customer_sweepstakes;

SELECT phone, CONCAT(SUBSTRING(phone,1,3),'-',
		SUBSTRING(phone,4,3),'-',
        SUBSTRING(phone,7,4))
FROM customer_sweepstakes
WHERE phone <> ''; #This is to remove the empty blanks

UPDATE customer_sweepstakes
SET phone = CONCAT(SUBSTRING(phone,1,3),'-',
		SUBSTRING(phone,4,3),'-',
        SUBSTRING(phone,7,4))
WHERE phone <> '';

SELECT *
FROM customer_sweepstakes;

## Note: the birth_date wasn't a date b4.. it was a text..
## so, you will need to convert it to date
SELECT birth_date,
	STR_TO_DATE(birth_date, '%m/%d/%Y'),
    STR_TO_DATE(birth_date, '%Y/%d/%m')
FROM customer_sweepstakes;

SELECT birth_date,
	IF (STR_TO_DATE(birth_date, '%m/%d/%Y') IS NOT NULL, #If it is populated
			STR_TO_DATE(birth_date, '%m/%d/%Y'), STR_TO_DATE(birth_date, '%Y/%d/%m')),
	STR_TO_DATE(birth_date, '%m/%d/%Y'),
    STR_TO_DATE(birth_date, '%Y/%d/%m')
FROM customer_sweepstakes;

# This won't work because IF function don't work with a UPDATE statement
UPDATE customer_sweepstakes
SET birth_date = IF(STR_TO_DATE(birth_date, '%m/%d/%Y') IS NOT NULL, STR_TO_DATE(birth_date, '%m/%d/%Y'), STR_TO_DATE(birth_date, '%Y/%d/%m'));

# This didn't work too
UPDATE customer_sweepstakes
SET birth_date = CASE
					WHEN STR_TO_DATE(birth_date, '%m/%d/%Y') IS NOT NULL THEN STR_TO_DATE(birth_date, '%m/%d/%Y')
                    WHEN STR_TO_DATE(birth_date, '%m/%d/%Y') IS NULL THEN STR_TO_DATE(birth_date, '%Y/%d/%m')
				END;

SELECT birth_date, SUBSTRING(birth_date,9,2), SUBSTRING(birth_date,6,2), SUBSTRING(birth_date,1,4), CONCAT(SUBSTRING(birth_date,9,2),'/', SUBSTRING(birth_date,6,2),'/', SUBSTRING(birth_date,1,4))
FROM customer_sweepstakes;

UPDATE customer_sweepstakes
SET birth_date = CONCAT(SUBSTRING(birth_date,9,2),'/', SUBSTRING(birth_date,6,2),'/', SUBSTRING(birth_date,1,4))
WHERE sweepstake_id IN (9,11);

SELECT birth_date
FROM customer_sweepstakes;

UPDATE customer_sweepstakes
SET birth_date = STR_TO_DATE(birth_date, '%m/%d/%Y');

SELECT *
FROM customer_sweepstakes;

SELECT `Are you over 18?`
FROM customer_sweepstakes;

SELECT `Are you over 18?`, CASE
								WHEN `Are you over 18?` = 'Yes' THEN 'Y'
                                WHEN `Are you over 18?` = 'No' THEN 'N'
                                ELSE `Are you over 18?`
							END
FROM customer_sweepstakes;

UPDATE customer_sweepstakes
SET `Are you over 18?` = CASE
								WHEN `Are you over 18?` = 'Yes' THEN 'Y'
                                WHEN `Are you over 18?` = 'No' THEN 'N'
                                ELSE `Are you over 18?`
						END;

SELECT *
FROM customer_sweepstakes;


# Separating into columns

SELECT address, SUBSTRING_INDEX(address, ',',1)
FROM customer_sweepstakes;

SELECT address, SUBSTRING_INDEX(address, ',',1), SUBSTRING_INDEX(address,',', -1)
FROM customer_sweepstakes;

SELECT 
    address,
    SUBSTRING_INDEX(address, ',', 1) AS street,
    SUBSTRING_INDEX(SUBSTRING_INDEX(address, ',', 2), ',', -1) AS city,
    SUBSTRING_INDEX(address, ',', -1) AS state
FROM customer_sweepstakes;

ALTER TABLE customer_sweepstakes
ADD COLUMN street VARCHAR(50) AFTER address;

ALTER TABLE customer_sweepstakes
	ADD COLUMN city VARCHAR(50) AFTER street,
	ADD COLUMN state VARCHAR(50) AFTER city;
    
## Adding the texts into the columns
SELECT 
    address,
    SUBSTRING_INDEX(address, ',', 1) AS street,
    SUBSTRING_INDEX(SUBSTRING_INDEX(address, ',', 2), ',', -1) AS city,
    SUBSTRING_INDEX(address, ',', -1) AS state
FROM customer_sweepstakes;

UPDATE customer_sweepstakes
SET street = SUBSTRING_INDEX(address,',',1);

UPDATE customer_sweepstakes
SET city = SUBSTRING_INDEX(SUBSTRING_INDEX(address, ',', 2), ',', -1);

UPDATE customer_sweepstakes
SET state = SUBSTRING_INDEX(address,',',-1);

SELECT state, UPPER(state)
FROM customer_sweepstakes;

UPDATE customer_sweepstakes
SET state = UPPER(state);

SELECT street, city, state, TRIM(street), TRIM(city), TRIM(state) # This is to remove the spaces
FROM customer_sweepstakes;

UPDATE customer_sweepstakes
SET city = TRIM(city);

UPDATE customer_sweepstakes
SET street = TRIM(street);

UPDATE customer_sweepstakes
SET state = TRIM(state);

SELECT *
FROM customer_sweepstakes;


# WORKING WITH NULL VALUES
SELECT COUNT(sweepstake_id), COUNT(phone)
FROM customer_sweepstakes;

# Update to null
UPDATE customer_sweepstakes
SET phone = NULL
WHERE phone = '';

UPDATE customer_sweepstakes
SET income = NULL
WHERE income = '';

SELECT AVG(income)
FROM customer_sweepstakes;

SELECT AVG(income)
FROM customer_sweepstakes
WHERE income IS NOT NULL;

SELECT AVG(COALESCE(income,0)) #This was used because of the average
FROM customer_sweepstakes;

SELECT birth_date, `Are you over 18?`
FROM customer_sweepstakes
WHERE (YEAR(NOW()) - 18) > YEAR(birth_date);

UPDATE customer_sweepstakes
SET `Are you over 18?` = 'Y'
WHERE (YEAR(NOW()) - 18) > YEAR(birth_date);

SELECT *
FROM customer_sweepstakes;

# deleting column
ALTER TABLE customer_sweepstakes
DROP COLUMN address;

ALTER TABLE customer_sweepstakes
DROP COLUMN favorite_color;

SELECT *
FROM customer_sweepstakes;



