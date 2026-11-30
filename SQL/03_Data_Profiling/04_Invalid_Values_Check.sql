USE Retail_Sales_Analytics;
GO

--Orders_Raw -> Check order_status

SELECT
    order_status,
    COUNT(*) AS Total_Orders
FROM Orders_Raw
GROUP BY order_status
ORDER BY Total_Orders DESC;

--Customers_Raw -> Check customer_state

SELECT
    customer_state,
    COUNT(*) AS Total_Customers
FROM Customers_Raw
GROUP BY customer_state
ORDER BY customer_state;

--Payments_Raw -> Check payment_type

SELECT
    payment_type,
    COUNT(*) AS Total_Payments
FROM Payments_Raw
GROUP BY payment_type
ORDER BY Total_Payments DESC;

--Reviews_Raw -> Check review_score

SELECT
    review_score,
    COUNT(*) AS Total_Reviews
FROM Order_Reviews_Raw
GROUP BY review_score
ORDER BY review_score;

