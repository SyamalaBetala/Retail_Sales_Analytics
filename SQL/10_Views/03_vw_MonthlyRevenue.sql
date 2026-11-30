USE Retail_Sales_Analytics;
GO

CREATE OR ALTER VIEW vw_MonthlyRevenue
AS

SELECT

    YEAR(o.order_purchase_timestamp) AS OrderYear,

    MONTH(o.order_purchase_timestamp) AS OrderMonth,

    SUM(p.payment_value) AS Revenue

FROM Orders o

JOIN Payments p

ON o.order_id=p.order_id

GROUP BY

YEAR(o.order_purchase_timestamp),
MONTH(o.order_purchase_timestamp);
GO


SELECT *
FROM vw_MonthlyRevenue
ORDER BY OrderYear, OrderMonth;

/* OBSERVATIONS:
==========================================================
1.Sales increased steadily throughout 2017, indicating continuous business growth.
2.November 2017 recorded the highest monthly sales (around 1.19 million), likely due to Black Friday and holiday shopping.
3.Sales remained consistently above 1 million during most of 2018, showing stable business performance.
4.A sharp decline appears in September and October 2018, which is expected because the dataset ends during this period rather than representing poor business performance.
5.Overall, the company demonstrates a strong upward sales trend over time.