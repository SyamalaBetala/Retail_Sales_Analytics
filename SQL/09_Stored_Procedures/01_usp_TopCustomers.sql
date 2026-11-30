USE Retail_Sales_Analytics;
GO

CREATE OR ALTER PROCEDURE usp_TopCustomers
AS
BEGIN

    SET NOCOUNT ON;

    SELECT TOP 10

        o.customer_id,

        COUNT(o.order_id) AS TotalOrders,

        SUM(p.payment_value) AS TotalSpent

    FROM Orders o

    JOIN Payments p
        ON o.order_id = p.order_id

    GROUP BY o.customer_id

    ORDER BY TotalSpent DESC;

END;
GO

EXEC usp_TopCustomers;

/* OBSERVATION:
================================================================
1.The stored procedure successfully returns the Top 10 customers based on total spending.
2. Customer ID 1617b1357756262bfa56ab541c47bc16 is the highest spending customer with ₹13,664.08.
3. The remaining top customers have total spending ranging from ₹4,681 to ₹7,275.
4. Each of the top customers has only one completed order, indicating that a single high-value purchase can significantly impact customer ranking.
5. The procedure enables quick retrieval of high-value customers without rewriting the SQL query.