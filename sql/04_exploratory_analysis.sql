
-- =============================================
-- Project: Retail Inventory & Sales Analytics
-- Script: 04_exploratory_analysis.sql
-- Purpose: Explore sales and inventory trends
-- =============================================

USE RetailInventoryAnalytics;
GO

-- 1. Sales performance by product division
SELECT
    Product_Division,
    SUM(Sales_Amount) AS Total_Sales,
    SUM(Cogs) AS Total_COGS,
    SUM(Sales_Amount) - SUM(Cogs) AS Gross_Profit
FROM analytics.RetailSales
GROUP BY Product_Division
ORDER BY Total_Sales DESC;
GO

-- 2. Sales performance by store
SELECT
    Store,
    SUM(Sales_Amount) AS Total_Sales,
    COUNT(*) AS Transaction_Records
FROM analytics.RetailSales
GROUP BY Store
ORDER BY Total_Sales DESC;
GO

-- 3. Sales performance by sales channel
SELECT
    Sales_Channel,
    SUM(Sales_Amount) AS Total_Sales,
    SUM(Qty_Sold) AS Total_Quantity
FROM analytics.RetailSales
GROUP BY Sales_Channel
ORDER BY Total_Sales DESC;
GO

-- 4. Inventory value by stock status
SELECT
    Stock_Status,
    SUM(Stocks_Selling_Amount) AS Inventory_Value,
    SUM(Qty_on_hand) AS Stock_Quantity
FROM analytics.RetailInventory
GROUP BY Stock_Status
ORDER BY Inventory_Value DESC;
GO

-- 5. Inventory value by product division
SELECT
    Product_Division,
    SUM(Stocks_Selling_Amount) AS Inventory_Value,
    SUM(Cost_of_Stocks) AS Inventory_Cost,
    SUM(Qty_on_hand) AS Stock_Quantity
FROM analytics.RetailInventory
GROUP BY Product_Division
ORDER BY Inventory_Value DESC;
GO

-- 6. Inventory value by store
SELECT
    Store,
    SUM(Stocks_Selling_Amount) AS Inventory_Value,
    SUM(Qty_on_hand) AS Stock_Quantity
FROM analytics.RetailInventory
GROUP BY Store
ORDER BY Inventory_Value DESC;
GO
