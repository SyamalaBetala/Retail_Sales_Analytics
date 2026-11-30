USE Retail_Sales_Analytics;
GO

CREATE OR ALTER VIEW vw_SellerPerformance
AS

SELECT

    seller_id,

    COUNT(*) AS TotalSales,

    SUM(price) AS Revenue,

    AVG(price) AS AverageSale

FROM Order_Items

GROUP BY seller_id;
GO


SELECT TOP 50 *
FROM vw_SellerPerformance
ORDER BY Revenue DESC;

/* OBSERVATIONS:
==========================================================
1.The highest revenue-generating seller earned approximately 229,472.63.
2.Top sellers processed hundreds to thousands of orders, indicating strong marketplace presence.
3.Some sellers generated high revenue with relatively few orders because of high average order values.
4.Average revenue per order varies significantly among sellers, showing different pricing strategies and product portfolios.
5.Revenue distribution is highly concentrated among a relatively small number of sellers.