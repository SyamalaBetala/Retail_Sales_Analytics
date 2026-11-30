USE Retail_Sales_Analytics;
GO

CREATE OR ALTER PROCEDURE usp_SellerPerformance
AS
BEGIN

    SET NOCOUNT ON;

    SELECT

        seller_id,

        COUNT(*) AS TotalSales,

        SUM(price) AS Revenue

    FROM Order_Items

    GROUP BY seller_id

    ORDER BY Revenue DESC;

END;
GO

EXEC usp_SellerPerformance;

/* OBSERVATION:
================================================================
1. The stored procedure successfully identifies sellers based on total sales revenue.
2. Seller ID '4869f7a5dfa277a7dca6462dcf3b52b2' generated the highest revenue of ₹229,472.63 from 1,156 products sold.
3. Some sellers achieved high revenue through a large number of orders, while others generated higher average revenue with fewer orders.
4. Revenue distribution varies significantly among sellers, highlighting differences in seller performance.
5. This procedure can be used to identify top-performing sellers for business performance analysis and incentive programs.