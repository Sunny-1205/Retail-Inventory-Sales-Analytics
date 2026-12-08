
-- =============================================
-- Project: Retail Inventory & Sales Analytics
-- Script: 05_business_analysis.sql
-- Purpose: Answer key retail business questions
-- =============================================

USE RetailInventoryAnalytics;
GO

-- 1. Which product divisions generate the highest profit?
SELECT
    Product_Division,
    SUM(Sales_Amount) AS Total_Sales,
    SUM(Cogs) AS Total_COGS,
    SUM(Sales_Amount) - SUM(Cogs) AS Gross_Profit,
    CAST(
        100.0 * (SUM(Sales_Amount) - SUM(Cogs))
        / NULLIF(SUM(Sales_Amount), 0)
        AS DECIMAL(10,2)
    ) AS Gross_Margin_Percentage
FROM analytics.RetailSales
GROUP BY Product_Division
ORDER BY Gross_Profit DESC;
GO

-- 2. Which stores have the highest return sales?
SELECT
    Store,
    COUNT(*) AS Return_Records,
    SUM(Sales_Amount) AS Return_Sales
FROM analytics.RetailSales
WHERE Is_Return = 1
GROUP BY Store
ORDER BY Return_Sales ASC;
GO

-- 3. Which products have the highest inventory value?
SELECT TOP 10
    Product_No,
    Product_Description,
    SUM(Qty_on_hand) AS Stock_Quantity,
    SUM(Stocks_Selling_Amount) AS Inventory_Value
FROM analytics.RetailInventory
GROUP BY Product_No, Product_Description
ORDER BY Inventory_Value DESC;
GO

-- 4. Which products have negative stock quantities?
SELECT
    Product_No,
    Product_Description,
    Store,
    Qty_on_hand
FROM analytics.RetailInventory
WHERE Qty_on_hand < 0
ORDER BY Qty_on_hand ASC;
GO

-- 5. How much inventory value is held in each store?
SELECT
    Store,
    SUM(Stocks_Selling_Amount) AS Inventory_Value,
    SUM(Cost_of_Stocks) AS Inventory_Cost,
    SUM(Qty_on_hand) AS Stock_Quantity
FROM analytics.RetailInventory
GROUP BY Store
ORDER BY Inventory_Value DESC;
GO
