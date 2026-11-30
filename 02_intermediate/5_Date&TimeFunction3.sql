/*
   SQL Date & Time Functions

   This script demonstrates various date and time functions in SQL.
   It covers functions such as GETDATE, DATETRUNC, DATENAME, DATEPART,
   YEAR, MONTH, DAY, EOMONTH, FORMAT, CONVERT, CAST, DATEADD, DATEDIFF,
   and ISDATE.
   
   Table of Contents:
     1. GETDATE | Date Values
     2. Date Part Extractions (DATETRUNC, DATENAME, DATEPART, YEAR, MONTH, DAY)
     3. DATETRUNC
     4. EOMONTH
     5. Date Parts
     6. FORMAT
     7. CONVERT
     8. CAST
     9. DATEADD / DATEDIFF
    10. ISDATE

*/

/*
   GETDATE() | DATE VALUES
*/

/* TASK 1:
   Display OrderID, CreationTime, a hard-coded date, and the current system date.
*/
SELECT 
    OrderID,
    CreationTime,
    '2026-02-20' AS HardCodedDate,
    CAST(GETDATE() AS DATE) AS TodaysDate
FROM Sales.Orders

/*
   DATE PART EXTRACTIONS
   (DATETRUNC, DATENAME, DATEPART, YEAR, MONTH, DAY)
*/

/* TASK 2:
   Extract various parts of CreationTime using DATETRUNC, DATENAME, DATEPART,
   YEAR, MONTH, and DAY.
*/
SELECT 
    OrderID,
    CreationTime,
    -- DATETRUNC() Extraction
    DATETRUNC(day, CreationTime) day_dt,
    DATETRUNC(year,CreationTime) year_dt,
    DATETRUNC(hour, CreationTime) hout_dt,
    DATETRUNC(MINUTE, CreationTime) min_dt,
    -- DATENAME() Extraction
    DATENAME(Day, CreationTime) Day_dn,
    DATENAME(WeekDay, CreationTime) WeekDay_dn,
    DATENAME(month, CreationTime) Month_dn,
    DATENAME(year, CreationTime) year_dn,
    DATENAME(hour, CreationTime) hout_dn,
    -- DATEPART() Extraction
    DATEPART(year, CreationTime) year_dp,
    DATEPART(month, CreationTime) month_dp,
    DATEPART(day, CreationTime) day_dp,
    DATEPART(week, CreationTime) week_dp,
    DATEPART(quarter, CreationTime) quater_dp,
    DATEPART(hour,CreationTime) hour_dp,
    DATEPART(minute, CreationTime) min_dp,
    DATEPART(SECOND, CreationTime) sec_dp,
    -- NORMAL EXTRACTIONS
    YEAR(CreationTime) year_n,
    MONTH(CreationTime) month_n,
    DAY(CreationTime) day_n
FROM Sales.Orders

/*
   DATETRUNC() DATA AGGREGATION
*/

/* TASK 3:
   Aggregate orders by year using DATETRUNC on CreationTime.
*/
SELECT 
    DATETRUNC(year, CreationTime) Order_Year,
    COUNT(*) No_of_Orders 
FROM Sales.Orders
GROUP BY DATETRUNC(year, CreationTime)

/*
   EOMONTH()
*/

/* TASK 4:
   Display OrderID, CreationTime, and the end-of-month date for CreationTime.
*/

SELECT 
    OrderID,
    CreationTime,
    EOMONTH(CreationTime) End_of_Month
FROM Sales.Orders

/*
   DATE PARTS | USE CASES
*/

/* TASK 5:
   How many orders were placed each year?
*/

SELECT 
    DATEPART(year, CreationTime) Year,
    COUNT(*) OrdersPlaced
FROM Sales.Orders
GROUP BY DATEPART(year, CreationTime)

/* TASK 6:
   How many orders were placed each month?
*/

SELECT 
    MONTH(CreationTime) Month,
    COUNT(*) OrdersPlaced
FROM Sales.Orders
GROUP BY MONTH(CreationTime)

/* TASK 7:
   How many orders were placed each month (using friendly month names)?
*/

SELECT
    DATENAME(MONTH, CreationTime) MonthName,
    COUNT(*) OrdersPlaced
FROM Sales.Orders
GROUP BY DATENAME(MONTH, CreationTime)

/* TASK 8:
   Show all orders that were placed during the month of February.
*/

SELECT *
FROM Sales.Orders
WHERE MONTH(CreationTime) = 2

-- SHOW TOTAL ORDERS PLACED ON February Month
SELECT
    DATENAME(MONTH, CreationTime) MonthName,
    COUNT(*) OrdersPlaced
FROM Sales.Orders
WHERE DATENAME(MONTH, CreationTime) = 'February'
GROUP BY DATENAME(MONTH, CreationTime)

/*
   FORMAT()
*/

/* TASK 9:
   Format CreationTime into various string representations.
*/

SELECT
    OrderID,
    CreationTime,
    --FORMAT
    FORMAT(CreationTime, 'dd-MM-yyyy') EURO_Format,
    FORMAT(CreationTime, 'MM-dd-yyyy') USA_Format,
    FORMAT(CreationTime, 'dd-MMM-yyyy') dd_Month_yyyy,
    FORMAT(CreationTime, 'dd') dd,
    FORMAT(CreationTime, 'ddd') ddd,
    FORMAT(CreationTime, 'dddd') dddd,
    FORMAT(CreationTime, 'MM') MM,
    FORMAT(CreationTime, 'MMM') MMM,
    FORMAT(CreationTime, 'MMMM') MMMM,
    FORMAT(CreationTime, 'yyyy') yyyy,
    FORMAT(CreationTime, 'hh:mm') hh_mm
FROM Sales.Orders

/* TASK 10:
   Display CreationTime using a custom format:
   Example: Day Wed Jan Q1 2025 12:34:56 PM
*/

SELECT 
    OrderID,
    CreationTime,
    'Day ' + FORMAT(CreationTime, 'ddd MMM') + ' Q' + 
    DATENAME(quarter, CreationTime) +  FORMAT(CreationTime, ' yyyy hh:mm:ss tt') AS CustomeFormat
FROM Sales.Orders


/* TASK 11:
   How many orders were placed each year, formatted by month and year (e.g., "Jan 25")?
*/

SELECT 
    FORMAT(CreationTime, 'MMM yy') Month_Year,
    COUNT(*) OrdersPlaced
FROM Sales.Orders
GROUP BY FORMAT(CreationTime, 'MMM yy')

/*
   CONVERT()
*/

/* TASK 12:
   Demonstrate conversion using CONVERT.
*/

SELECT
    CONVERT(INT, '12300') [String to Int Conversion],
    CONVERT(varchar, '2026-10-02') [Date to String],
    CreationTime,
    CONVERT(date, CreationTime) [DateTime to Date],
    CONVERT(varchar, CreationTime, 32) [USA STD. Style:32],
    CONVERT(varchar, CreationTime, 34) [EURO STD. Style:34]
FROM Sales.Orders

/*
   CAST()
*/

/* TASK 13:
   Convert data types using CAST.
*/

SELECT 
    CAST('2026-10-02 09:56:59' AS DATE) Str_Date,
    CAST('2026-10-02 09:56:59' AS datetime2) Str_Date,
    CAST('2026-10-02 09:56:59' AS time) Str_time,
    CAST(GETDATE() AS DATE) Todays_DateTime_Date,
    CAST(123 AS VARCHAR) INT_VARCHAR,
    CreationTime,
    CAST(CreationTime AS date) DT_D,
    CAST(CreationTime AS time) DT_T,
    CAST(CreationTime AS varchar) DT_varchar
FROM Sales.Orders

/* ==============================================================================
   DATEADD() / DATEDIFF()
===============================================================================*/

/* TASK 14:
   Perform date arithmetic on OrderDate.
*/

SELECT
    OrderID,
    OrderDate, 
    DATEADD(day, -10 , OrderDate) TenDays_Before,
    DATEADD(month, 2, OrderDate) Two_months_After,
    DATEADD(year, 3, OrderDate) ThreeYearsAfter
FROM Sales.Orders

/* TASK 15:
   Calculate the age of employees.
*/

SELECT 
    EmployeeID,
    CONCAT(FirstName, ' ', LastName) EmployeesName,
    DATEDIFF(year, BirthDate , GETDATE()) Employees_age
FROM Sales.Employees

/* TASK 16:
   Find the average shipping duration in days for each month.
*/

SELECT 
    FORMAT(OrderDate, 'MMM') OrderMonth,
    AVG(DATEDIFF(day, OrderDate, ShipDate)) Avg_ShippingDuration
FROM Sales.Orders
GROUP BY FORMAT(OrderDate, 'MMM')

/* TASK 17:
   Time Gap Analysis: Find the number of days between each order and the previous order.
*/

SELECT 
    OrderID,
    OrderDate,
    LAG(OrderDate) OVER(ORDER BY OrderDate) PreviousOrderDate,
    ABS(DATEDIFF(day, OrderDate, LAG(OrderDate) OVER(ORDER BY OrderDate))) NoOfDays
FROM Sales.Orders

/* ==============================================================================
   ISDATE()
===============================================================================*/

/* TASK 18:
   Validate OrderDate using ISDATE and convert valid dates.
*/

SELECT 
    OrderDate,
    ISDATE(OrderDate) IsValidDate,
    CASE
        WHEN ISDATE(OrderDate) = 1 THEN CAST(OrderDate AS Date)
        ELSE '9999-01-01'
    END AS newOrderDate
FROM (
    SELECT '2025-10-18' AS OrderDate UNION
    SELECT '2025-08-21' UNION
    SELECT '2025-08-23' UNION
    SELECT '2025-08'
)t
-- WHERE ISDATE(OrderDate) = 0