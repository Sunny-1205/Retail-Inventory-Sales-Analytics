
-- =============================================
-- Project: Retail Inventory & Sales Analytics
-- Script: 02_data_profiling.sql
-- Purpose: Understand dataset structure and quality
-- =============================================

USE RetailInventoryAnalytics;
GO

-- 1. Check sales record count
SELECT
    COUNT(*) AS Total_Sales_Records
FROM analytics.RetailSales;
GO

-- 2. Check inventory record count
SELECT
    COUNT(*) AS Total_Inventory_Records
FROM analytics.RetailInventory;
GO

-- 3. Inspect sales columns and sample records
SELECT TOP 10 *
FROM analytics.RetailSales;
GO

-- 4. Inspect inventory columns and sample records
SELECT TOP 10 *
FROM analytics.RetailInventory;
GO

-- 5. Check sales date range
SELECT
    MIN([Transaction Date]) AS First_Transaction_Date,
    MAX([Transaction Date]) AS Last_Transaction_Date
FROM analytics.RetailSales;
GO

-- 6. Check inventory stock status distribution
SELECT
    Stock_Status,
    COUNT(*) AS Record_Count
FROM analytics.RetailInventory
GROUP BY Stock_Status
ORDER BY Record_Count DESC;
GO
