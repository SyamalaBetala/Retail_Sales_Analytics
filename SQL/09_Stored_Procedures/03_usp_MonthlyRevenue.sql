USE Retail_Sales_Analytics;
GO

CREATE OR ALTER PROCEDURE usp_MonthlyRevenue
AS
BEGIN

    SET NOCOUNT ON;

    SELECT

        YEAR(o.order_purchase_timestamp) AS OrderYear,

        MONTH(o.order_purchase_timestamp) AS OrderMonth,

        SUM(p.payment_value) AS Revenue

    FROM Orders o

    JOIN Payments p

        ON o.order_id=p.order_id

    GROUP BY

        YEAR(o.order_purchase_timestamp),

        MONTH(o.order_purchase_timestamp)

    ORDER BY

        OrderYear,

        OrderMonth;

END;
GO

EXEC usp_MonthlyRevenue;

/* OBSERVATION:
================================================================
1.The stored procedure successfully summarizes monthly revenue across the dataset.
2. Revenue gradually increased from late 2016 through 2017.
3. November 2017 recorded a major sales peak with revenue exceeding ₹11.94 lakh, likely due to seasonal promotions.
4. Revenue remained consistently above ₹10 lakh during most of 2018 before dropping sharply in September and October 2018 because the dataset ends during that period.
5. The procedure is useful for analyzing monthly sales trends and identifying seasonal business patterns.