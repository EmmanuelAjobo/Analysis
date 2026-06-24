# Create an Index

SELECT *
FROM us_household_income
WHERE Area_Code = 203;

EXPLAIN SELECT *
FROM us_household_income
WHERE Area_Code = 203;

# CREATE INDEX index_name
# ON table_name (column_name);

CREATE INDEX idxAreaCode
ON us_household_income(Area_Code);

SHOW INDEXES IN us_household_income;

EXPLAIN SELECT *
FROM us_household_income
WHERE Area_Code = 203;

# Prefix Indexes
SELECT *
FROM us_household_income;

SELECT DISTINCT State_Name
FROM us_household_income;

EXPLAIN SELECT *
FROM us_household_income
WHERE State_Name = 'Rhode Island';

CREATE INDEX idxStateName
ON us_household_income(State_Name(8));

EXPLAIN SELECT *
FROM us_household_income
WHERE State_Name = 'Rhode Island';

CREATE INDEX idxStateName2
ON us_household_income(State_Name(12));

EXPLAIN SELECT *
FROM us_household_income
WHERE State_Name = 'Rhode Island';

SHOW INDEXES IN us_household_income;

# Composite Indexes
# This is creating index on multiple column at the same time

EXPLAIN SELECT *
FROM us_household_income
WHERE State_Name = 'Rhode Island'
AND ALand > 500000;

SELECT *
FROM us_household_income
WHERE State_Name = 'Rhode Island'
AND ALand > 500000;

CREATE INDEX idxStateAland
ON us_household_income(State_Name(8), Aland);

EXPLAIN SELECT *
FROM us_household_income
WHERE State_Name = 'Rhode Island'
AND ALand > 500000;

SHOW INDEXES IN us_household_income;

# Order of composite index
SELECT *
FROM us_household_income
WHERE State_ab = 'NC'
AND City LIKE 'A%'; #where city starts with A

SELECT COUNT(DISTINCT State_ab), COUNT(DISTINCT City)
FROM us_household_income;

CREATE INDEX idxCityStateAb
ON us_household_income(City(10), State_ab(2));

SHOW INDEXES IN us_household_income;

EXPLAIN SELECT *
FROM us_household_income
WHERE State_ab = 'NC'
AND City LIKE 'A%';

CREATE INDEX idxStateAbCity
ON us_household_income(State_ab(10), City(2));

SHOW INDEXES IN us_household_income;

EXPLAIN SELECT *
FROM us_household_income
WHERE State_ab = 'NC'
AND City LIKE 'A%';

# Understanding Indexes Better + Best Practices

# look at the doc or re watch

# BEST PRACTICES
# Composite indexes are good
# Order matters
# avoid using SELECT *
# looking at your WHERE clause
# Full table vs indexes

