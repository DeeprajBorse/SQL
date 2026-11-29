/*
   SQL String Functions

   Table of Contents:
     1. Manipulations
        - CONCAT
        - LOWER
        - UPPER
	- TRIM
	- REPLACE
     2. Calculation
        - LEN
     3. Substring Extraction
        - LEFT
        - RIGHT
        - SUBSTRING
*/

/* 
   CONCAT() - String Concatenation */

-- Concatenate first name and country into one column
SELECT
    CONCAT(first_name, '-', country,'-', score) Customer_Info
FROM customers

/* ============================================================================== 
   LOWER() & UPPER() - Case Transformation
=============================================================================== */

-- Convert the first name to lowercase
SELECT
    LOWER(first_name) First_Name
FROM customers

-- Convert the first name to uppercase
SELECT
    UPPER(first_name) First_Name
FROM customers
	
/* 
   TRIM() - Remove White Spaces 
*/

-- Find customers whose first name contains leading or trailing spaces

SELECT
    first_name,
    LEN(first_name) len_first_name,
    LEN(TRIM(first_name)) len_trim_name,
    LEN(first_name)  - LEN(TRIM(first_name)) Flag
FROM customers
WHERE LEN(TRIM(first_name)) != LEN(first_name)
--WHERE first_name != TRIM(first_name)

/*
INSERT INTO customers 
VALUES(6,' Megan' , 'USA', 580)*/

/*
   REPLACE() - Replace or Remove old value with new one
*/
-- Remove dashes (-) from a phone number
SELECT
    '986-854-8745' AS Phone,
    REPLACE('986-854-8745', '-', '') clean_phone

-- REPLACE '-' TO '/' IN ORDER DATE

SELECT 
    order_id,
    order_date,
    REPLACE(order_date, '-', '/') updated_orderDate
FROM orders
-- Replace File Extence from txt to csv

SELECT
'report.txt' AS old_filename,
REPLACE('report.txt', '.txt', '.csv') new_filename

/*
   LEN() - String Length & Trimming
*/

-- Calculate the length of each customer's first name

SELECT 
    first_name,
    LEN(first_name) Len_Name
FROM customers

/*
   LEFT() & RIGHT() - Substring Extraction
*/

-- Retrieve the first two characters of each first name

SELECT
    first_name,
    LEFT(first_name, 2) first_two_char
FROM customers

-- Retrieve the last two characters of each first name

SELECT 
    first_name,
    RIGHT(first_name, 2) last_two_char
FROM customers

/*
   SUBSTRING() - Extracting Substrings

   SUBSTRING(value, start, length)
*/

-- Retrieve a list of customers' first names after removing the first character

SELECT 
    first_name,
    SUBSTRING(TRIM(first_name), 2, 5) SubString_static,
    SUBSTRING(TRIM(first_name), 2, LEN(first_name)) SubString_Dynamic
FROM customers

/*
   NESTING FUNCTIONS
*/

-- Nesting
SELECT 
'india raj 960 9658963256' AS Info,
UPPER(REPLACE('india raj 960 9658963256', ' ', '-')) Updated_Info

SELECT
    CONCAT(c.id, '--', UPPER(c.first_name), '--',o.order_id, '--',REPLACE(o.order_date, '-', '/'), '--',o.sales) Detailed_info
FROM orders o
LEFT JOIN customers c
ON o.customer_id = c.id

SELECT
    first_name,
    UPPER(LOWER(first_name)) nested_upper,
    LOWER(UPPER(first_name)) nested_lower
FROM customers
