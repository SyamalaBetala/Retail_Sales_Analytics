-- ==========================================
--  DATA PROFILING
-- ==========================================

-- Row Count Validation

USE Retail_Sales_Analytics;
GO

SELECT 'Customers_Raw' AS TableName, COUNT(*) AS TotalRows
FROM Customers_Raw

UNION ALL

SELECT 'Orders_Raw', COUNT(*)
FROM Orders_Raw

UNION ALL

SELECT 'Products_Raw', COUNT(*)
FROM Products_Raw

UNION ALL

SELECT 'Sellers_Raw', COUNT(*)
FROM Sellers_Raw

UNION ALL

SELECT 'Order_Items_Raw', COUNT(*)
FROM Order_Items_Raw

UNION ALL

SELECT 'Payments_Raw', COUNT(*)
FROM Payments_Raw

UNION ALL

SELECT 'Reviews_Raw', COUNT(*)
FROM Reviews_Raw

UNION ALL

SELECT 'Geolocation_Raw', COUNT(*)
FROM Geolocation_Raw

UNION ALL

SELECT 'Category_Translation_Raw', COUNT(*)
FROM Category_Translation_Raw;