-- =============================================
-- Project: Retail Inventory & Sales Analytics
-- Script: 01_database_setup.sql
-- Database: RetailInventoryAnalytics
-- =============================================

IF DB_ID('RetailInventoryAnalytics') IS NULL
BEGIN
    CREATE DATABASE RetailInventoryAnalytics;
END;
GO

USE RetailInventoryAnalytics;
GO

IF SCHEMA_ID('analytics') IS NULL
BEGIN
    EXEC('CREATE SCHEMA analytics');
END;
GO

SELECT
    DB_NAME() AS Current_Database,
    SCHEMA_NAME() AS Default_Schema;
GO