USE Retail_Sales_Analytics;
GO

/*=========================================================
            CUSTOMER ORDER INSIGHTS
=========================================================*/

--=========================================================
-- 1. Total Customers
--=========================================================

SELECT
    COUNT(*) AS Total_Customers
FROM Customers;


--=========================================================
-- 2. Customers by State
--=========================================================

SELECT
    customer_state,
    COUNT(*) AS Total_Customers
FROM Customers
GROUP BY customer_state
ORDER BY Total_Customers DESC;


--=========================================================
-- 3. Total Revenue by Customer State
--=========================================================

SELECT
    c.customer_state,
    ROUND(SUM(p.payment_value),2) AS Total_Revenue
FROM Customers c
JOIN Orders o
    ON c.customer_id = o.customer_id
JOIN Payments p
    ON o.order_id = p.order_id
GROUP BY c.customer_state
ORDER BY Total_Revenue DESC;


--=========================================================
-- 4. Average Order Value by State
--=========================================================

SELECT
    c.customer_state,
    ROUND(AVG(p.payment_value),2) AS Avg_Order_Value
FROM Customers c
JOIN Orders o
    ON c.customer_id = o.customer_id
JOIN Payments p
    ON o.order_id = p.order_id
GROUP BY c.customer_state
ORDER BY Avg_Order_Value DESC;


--=========================================================
-- 5. Orders per Customer
--=========================================================

SELECT TOP (10)
    customer_id,
    COUNT(order_id) AS Total_Orders
FROM Orders
GROUP BY customer_id
ORDER BY Total_Orders DESC;


--=========================================================
-- 6. One-time vs Repeat Customers
--=========================================================

SELECT
    CASE
        WHEN Total_Orders = 1 THEN 'One-time'
        ELSE 'Repeat'
    END AS Customer_Type,
    COUNT(*) AS Total_Customers
FROM
(
    SELECT
        customer_id,
        COUNT(order_id) AS Total_Orders
    FROM Orders
    GROUP BY customer_id
) AS CustomerOrders
GROUP BY
    CASE
        WHEN Total_Orders = 1 THEN 'One-time'
        ELSE 'Repeat'
    END;


--=========================================================
-- 7. Highest Spending Customers
--=========================================================

SELECT TOP (10)
    o.customer_id,
    ROUND(SUM(p.payment_value),2) AS Total_Spent
FROM Orders o
JOIN Payments p
    ON o.order_id = p.order_id
GROUP BY o.customer_id
ORDER BY Total_Spent DESC;


--=========================================================
-- 8. Customer Ranking by Spending
--=========================================================

SELECT
    o.customer_id,
    ROUND(SUM(p.payment_value),2) AS Total_Spent,

    RANK() OVER
    (
        ORDER BY SUM(p.payment_value) DESC
    ) AS Spending_Rank
FROM Orders o
JOIN Payments p
    ON o.order_id = p.order_id
GROUP BY o.customer_id
ORDER BY Spending_Rank;


--=========================================================
-- 9. Top 10 States by Revenue
--=========================================================

SELECT TOP (10)
    c.customer_state,
    ROUND(SUM(p.payment_value),2) AS Revenue
FROM Customers c
JOIN Orders o
    ON c.customer_id = o.customer_id
JOIN Payments p
    ON o.order_id = p.order_id
GROUP BY c.customer_state
ORDER BY Revenue DESC;


--=========================================================
-- 10. Customer State Contribution (%)
--=========================================================

SELECT
    c.customer_state,
    ROUND(SUM(p.payment_value),2) AS Revenue,

    ROUND(
        SUM(p.payment_value) * 100.0 /
        (
            SELECT SUM(payment_value)
            FROM Payments
        ),
        2
    ) AS Revenue_Percentage
FROM Customers c
JOIN Orders o
    ON c.customer_id = o.customer_id
JOIN Payments p
    ON o.order_id = p.order_id
GROUP BY c.customer_state
ORDER BY Revenue DESC;


-- 11.Repeat Customers using customer_unique_id

SELECT
    CASE
        WHEN COUNT(o.order_id) = 1 THEN 'One-time'
        ELSE 'Repeat'
    END AS Customer_Type,
    COUNT(*) AS Total_Customers
FROM Customers c
JOIN Orders o
    ON c.customer_id = o.customer_id
GROUP BY c.customer_unique_id
HAVING COUNT(o.order_id) >= 1;


/*=========================================================
                    OBSERVATIONS
===========================================================

1. The platform contains 99,441 customer records.

2. São Paulo (SP) has the largest customer base with
   41,746 customers, followed by Rio de Janeiro (RJ)
   and Minas Gerais (MG).

3. São Paulo generated the highest revenue
   (5,998,226.96), contributing approximately 37.47%
   of the platform's total revenue.

4. Although São Paulo generates the highest overall
   revenue, smaller states such as Paraíba (PB),
   Acre (AC), and Rondônia (RO) have the highest
   average order values.

5. Every customer_id is associated with exactly one
   order in this dataset.

6. As a result, all customers are classified as
   one-time customers, while repeat customers are
   not present when analysis is performed using
   customer_id.

7. The highest-spending customer contributed
   13,664.08 in total purchases.

8. Customer spending rankings show a gradual decline,
   with no tied spending values among the highest
   spending customers.

9. Revenue is concentrated in a few states,
   particularly São Paulo, Rio de Janeiro,
   and Minas Gerais.

10. The top three states contribute more than
    62% of the total revenue, highlighting a strong
    geographical concentration of sales.

11.customer_unique_id represents the actual customer,
   whereas customer_id represents a customer record for a
   specific order. Therefore, customer_unique_id should
   be used to analyze true repeat customers and customer
   retention.

Business Insight:
The customer base is geographically concentrated,
with São Paulo driving both customer volume and
overall revenue. While customer_id indicates only
one purchase per customer, customer_unique_id
would be required to analyze true customer loyalty
and repeat purchasing behaviour.

=========================================================*/