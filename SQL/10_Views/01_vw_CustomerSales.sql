USE Retail_Sales_Analytics;
GO

CREATE OR ALTER VIEW vw_CustomerSales
AS

SELECT

    o.customer_id,

    COUNT(o.order_id) AS TotalOrders,

    SUM(p.payment_value) AS TotalSpent

FROM Orders o

JOIN Payments p

ON o.order_id = p.order_id

GROUP BY

o.customer_id;
GO


SELECT TOP 50 *
FROM vw_CustomerSales
ORDER BY TotalSpent DESC;

/* OBSERVATIONS:
==========================================================
The highest-value order in the dataset is worth 13,664.08, significantly higher than the remaining orders.
Most of the top 50 highest-value orders contain only one order item, indicating that expensive products contribute more than bulk purchases.
Only a few orders contain multiple items (2 items) among the highest-value orders.
The top orders mostly fall between ₹3,000 and ₹13,000, showing a small segment of premium purchases.