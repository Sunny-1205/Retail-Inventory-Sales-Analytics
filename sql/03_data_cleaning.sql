
-- =============================================
-- Project: Retail Inventory & Sales Analytics
-- Script: 03_data_cleaning.sql
-- Purpose: Identify data-quality issues
-- =============================================

USE RetailInventoryAnalytics;
GO

-- 1. Check NULL values in important inventory columns
SELECT
    COUNT(*) AS Total_Records,
    SUM(CASE WHEN Product_No IS NULL THEN 1 ELSE 0 END)
        AS Missing_Product_No,
    SUM(CASE WHEN Stock_Status IS NULL THEN 1 ELSE 0 END)
        AS Missing_Stock_Status,
    SUM(CASE WHEN Qty_on_hand IS NULL THEN 1 ELSE 0 END)
        AS Missing_Quantity,
    SUM(CASE WHEN Stocks_Selling_Amount IS NULL THEN 1 ELSE 0 END)
        AS Missing_Stock_Value,
    SUM(CASE WHEN Cost_of_Stocks IS NULL THEN 1 ELSE 0 END)
        AS Missing_Stock_Cost
FROM analytics.RetailInventory;
GO

-- 2. Identify negative inventory quantities
SELECT *
FROM analytics.RetailInventory
WHERE Qty_on_hand < 0;
GO

-- 3. Check inventory status categories
SELECT
    Stock_Status,
    COUNT(*) AS Record_Count
FROM analytics.RetailInventory
GROUP BY Stock_Status
ORDER BY Record_Count DESC;
GO

-- 4. Check missing values in sales data
SELECT
    COUNT(*) AS Total_Sales_Records,
    SUM(CASE WHEN Sales_Amount IS NULL THEN 1 ELSE 0 END)
        AS Missing_Sales_Amount,
    SUM(CASE WHEN Is_Return IS NULL THEN 1 ELSE 0 END)
        AS Missing_Return_Flag
FROM analytics.RetailSales;
GO

-- 5. Review return transactions
SELECT
    Is_Return,
    COUNT(*) AS Record_Count,
    SUM(Sales_Amount) AS Total_Sales_Amount
FROM analytics.RetailSales
GROUP BY Is_Return;
GO
