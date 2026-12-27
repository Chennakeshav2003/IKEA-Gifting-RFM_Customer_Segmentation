/*
Tutorial-guided SQL workflow for the IKEA Gifting customer analytics project.
Credit: Mansi Goel's tutorial. Review table/column names against your SQL import.
Run the database creation section once; import the two source CSVs into the
table names shown below before running the combine/clean sections.
*/

-- 1. Create and select the project database (run CREATE DATABASE only once)
IF DB_ID(N'EcommerceCustomerAnalytics') IS NULL
    CREATE DATABASE EcommerceCustomerAnalytics;
GO

USE EcommerceCustomerAnalytics;
GO

-- 2. Check Row Count After Import
SELECT COUNT(*) AS ROWS_2009_2010 FROM dbo.[Year 2009 - 2010];
SELECT COUNT(*) AS ROWS_2010_2011 FROM dbo.[Year 2010-2011];

-- 3. Combine Both year And Convert the data type safely
SELECT 
     Invoice, Stockcode, Description, Quantity,

     COALESCE(
          TRY_CONVERT(datetime2, InvoiceDate, 120),
          TRY_CONVERT(datetime2, InvoiceDate, 105)
          ) AS InvoiceDate,

          TRY_CONVERT(decimal(10,2), Price) AS Price,
          Customer_ID, Country, '2009 - 2010' AS SourceSheet
INTO dbo.RetailCombined
FROM dbo.[Year 2009 - 2010]

UNION ALL

SELECT 
     Invoice, Stockcode, Description, Quantity,

     COALESCE(
          TRY_CONVERT(datetime2, InvoiceDate, 120),
          TRY_CONVERT(datetime2, InvoiceDate, 105)
          ) AS InvoiceDate,

          TRY_CONVERT(decimal(10,2), Price) AS Price,
          Customer_ID, Country, '2010-2011' AS SourceSheet
FROM dbo.[Year 2010-2011];

-- 4. Confirm the conversion work cleanly
SELECT COUNT(*) AS Total_Rows FROM dbo.RetailCombined;
SELECT COUNT(*) AS Failed_Dates FROM dbo.RetailCombined WHERE InvoiceDate IS NULL;
SELECT COUNT(*) AS Failed_Prices FROM dbo.RetailCombined WHERE Price IS NULL;

-- 5. Checking and Cleaningdata
-- Check 1 - MISSING Customer ID
SELECT COUNT(*) AS MISSING_CUSTOMER_ID
FROM dbo.RetailCombined WHERE Customer_ID IS NULL;

-- Check 2 - Negative or Zero Quantity
SELECT COUNT(*) AS Negative_Qty
FROM dbo.RetailCombined WHERE Quantity <= 0;

-- Check 3 - Missing Description
SELECT COUNT(*) AS Missing_Description
FROM dbo.RetailCombined WHERE Description IS NULL;

-- Check 4 - Exact Duplicate Rows
SELECT Invoice, StockCode, Description, Quantity, InvoiceDate, Price, Customer_ID, Country, 
      COUNT(*) AS ExactDupeCount
FROM dbo.RetailCombined
GROUP BY Invoice, StockCode,Description, Quantity, InvoiceDate, Price, Customer_ID, Country
HAVING COUNT(*) > 1;

-- 6. DeDuplicate And Produce the Final Cleaned Table
WITH Deduped AS (
   SELECT *,
     ROW_NUMBER() OVER (
          PARTITION BY Invoice, StockCode, Description, Quantity, InvoiceDate, Price, Customer_ID, Country
          ORDER BY (SELECT NULL)
     ) AS ROWNUM
   FROM dbo.RetailCombined
)
SELECT Invoice, StockCode, Description, Quantity, InvoiceDate, Price, Customer_ID, Country, SourceSheet
INTO dbo.RetailCleaned
FROM Deduped
WHERE RowNum = 1;

-- 7. Validate the final cleaned table
SELECT COUNT(*) AS Cleaned_Row_Count
FROM dbo.RetailCleaned;

SELECT TOP (20) *
FROM dbo.RetailCleaned;
