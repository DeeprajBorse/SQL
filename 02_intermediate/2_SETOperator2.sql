/*
   SQL SET Operations

   SQL set operations enable you to combine results from multiple queries
   into a single result set.
   USING SETS WE COMBINE ROWS  
    
*/

/* 
   RULES OF SET OPERATIONS
*/

/* RULE: Data Types
   The data types of columns in each query should match.
*/

-- This Query Genertaes Error Because while performing Union Columns arnt matching.
SELECT
    FirstName,
    LastName,
    Country
FROM Sales.Customers
UNION
SELECT
    FirstName,
    LastName
FROM Sales.Employees;

-- CORRECT 

SELECT
    FirstName,
    LastName
FROM Sales.Customers
UNION
SELECT
    FirstName,
    LastName
FROM Sales.Employees;

/* RULE: Data Types (Example)
   The data types of columns in each query should match.
*/

SELECT 
    EmployeeID, -- DT int
    FirstName
FROM Sales.Employees
UNION
SELECT 
    FirstName, -- DT string
    LastName
FROM Sales.Customers

-- CORRECT 

SELECT 
    EmployeeID, -- DT int
    FirstName
FROM Sales.Employees
UNION
SELECT 
    CustomerID, -- DT int
    FirstName
FROM Sales.Customers;

/* RULE: Column Order
   The order of the columns in each query must be the same.
*/
SELECT
    LastName, -- DT String
    CustomerID -- DT int
FROM Sales.Customers
UNION
SELECT
    EmployeeID, -- DT int
    LastName -- DT string
FROM Sales.Employees;

-- CORRECT

SELECT 
    EmployeeID, -- DT int
    FirstName  -- DT string
FROM Sales.Employees
UNION
SELECT 
    CustomerID, -- DT int
    FirstName  -- DT string
FROM Sales.Customers;

/* RULE: Column Aliases
   The column names in the result set are determined by the column names
   specified in the first SELECT statement.
*/
SELECT 
    CustomerID AS ID,
    FirstName AS First_Name
FROM Sales.Customers
UNION
SELECT 
    EmployeeID,
    FirstName
FROM Sales.Employees

/* RULE: Correct Columns
   Ensure that the correct columns are used to maintain data consistency.
*/

-- By Doing this Confusion and Invalid Data Report may generate
SELECT
    FirstName,
    LastName
FROM Sales.Customers
UNION
SELECT
    LastName,
    FirstName
FROM Sales.Employees;

-- CORRECT

SELECT
    FirstName,
    LastName
FROM Sales.Customers
UNION
SELECT 
    FirstName,
    LastName
FROM Sales.Employees

/* ==============================================================================
   SETS: UNION, UNION ALL, EXCEPT, INTERSECT
===============================================================================*/

/* TASK 1: 
   Combine the data from Customers and Employees into one table using UNION 
*/
SELECT
    FirstName,
    LastName
FROM Sales.Customers
UNION
SELECT
    FirstName,
    LastName
FROM Sales.Employees
/* TASK 2: 
   Combine the data from Employees and Customers into one table, including duplicates, using UNION ALL 
*/
SELECT 
    FirstName,
    LastName
FROM Sales.Employees
UNIoN ALL
SELECT
    FirstName,
    LastName
FROM Sales.Customers

/* TASK 3: 
   Find employees who are NOT customers using EXCEPT 
*/

SELECT
    FirstName,
    LastName
FROM Sales.Employees 
EXCEPT 
SELECT
    FirstName,
    LastName
FROM Sales.Customers

/* TASK 4: 
   Find employees who are also customers using INTERSECT 
*/

SELECT
    FirstName,
    LastName
FROM Sales.Employees
INTERSECT
SELECT 
    FirstName,
    LastName
FROM Sales.Customers

/* TASK 5: 
   Combine order data from Orders and OrdersArchive into one report without duplicates 
*/

SELECT 
    'Orders' AS Source,
    OrderID,
    ProductID,
    CustomerID,
    SalesPersonID,
    OrderDate,
    OrderStatus,
    Sales,
    Quantity
FROM Sales.Orders
UNION 
SELECT 
    'OrdersArchive' AS Source,
    OrderID,
    ProductID,
    CustomerID,
    SalesPersonID,
    OrderDate,
    OrderStatus,
    Sales,
    Quantity
FROM Sales.OrdersArchive