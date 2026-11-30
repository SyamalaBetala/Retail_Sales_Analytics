USE Retail_Sales_Analytics;
GO

CREATE OR ALTER PROCEDURE usp_CustomerSummary
AS
BEGIN

    SET NOCOUNT ON;

    SELECT

        COUNT(DISTINCT customer_id) AS TotalCustomers,

        COUNT(order_id) AS TotalOrders

    FROM Orders;

END;
GO

EXEC usp_CustomerSummary;

/* OBSERVATION:
================================================================
1. The stored procedure provides a quick summary of the customer base.
2. The dataset contains 99,441 unique customers.
3. Since each customer has placed one order on average in this dataset, the total number of orders is also 99,441.
4. This procedure serves as a quick dashboard query for obtaining high-level customer statistics.
5. The procedure can be reused whenever an overall customer summary is required.