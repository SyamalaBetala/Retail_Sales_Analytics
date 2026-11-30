USE Retail_Sales_Analytics;
GO

/*=========================================================
      13. CUSTOMER LIFETIME VALUE (CLV) ANALYSIS
=========================================================*/

---------------------------------------------------------
-- Query 1
-- Customer Lifetime Revenue
---------------------------------------------------------

SELECT

    c.customer_unique_id,

    SUM(p.payment_value) AS Lifetime_Revenue

FROM Customers c

INNER JOIN Orders o
    ON c.customer_id = o.customer_id

INNER JOIN Payments p
    ON o.order_id = p.order_id

GROUP BY

    c.customer_unique_id

ORDER BY

    Lifetime_Revenue DESC;

    ---------------------------------------------------------
-- Query 2
-- Average Order Value (AOV)
---------------------------------------------------------

SELECT

    c.customer_unique_id,

    COUNT(DISTINCT o.order_id) AS Total_Orders,

    SUM(p.payment_value) AS Lifetime_Revenue,

    ROUND
    (
        SUM(p.payment_value) * 1.0 /
        COUNT(DISTINCT o.order_id),
        2
    ) AS Average_Order_Value

FROM Customers c

INNER JOIN Orders o
    ON c.customer_id = o.customer_id

INNER JOIN Payments p
    ON o.order_id = p.order_id

GROUP BY

    c.customer_unique_id

ORDER BY

    Average_Order_Value DESC;

    ---------------------------------------------------------
-- Query 3
-- Total Orders per Customer
---------------------------------------------------------

SELECT

    c.customer_unique_id,

    COUNT(DISTINCT o.order_id) AS Total_Orders,

    SUM(p.payment_value) AS Lifetime_Revenue

FROM Customers c

INNER JOIN Orders o
    ON c.customer_id = o.customer_id

INNER JOIN Payments p
    ON o.order_id = p.order_id

GROUP BY

    c.customer_unique_id

ORDER BY

    Total_Orders DESC,
    Lifetime_Revenue DESC;

---------------------------------------------------------
-- Query 4
-- Customer Lifetime Value (CLV)
---------------------------------------------------------

SELECT

    c.customer_unique_id,

    COUNT(DISTINCT o.order_id) AS Total_Orders,

    SUM(p.payment_value) AS Lifetime_Revenue,

    ROUND(
        SUM(p.payment_value) * 1.0 /
        COUNT(DISTINCT o.order_id),
        2
    ) AS Average_Order_Value,

    ROUND(
        SUM(p.payment_value),
        2
    ) AS Customer_Lifetime_Value

FROM Customers c

INNER JOIN Orders o
    ON c.customer_id = o.customer_id

INNER JOIN Payments p
    ON o.order_id = p.order_id

GROUP BY

    c.customer_unique_id

ORDER BY

    Customer_Lifetime_Value DESC;


    ---------------------------------------------------------
-- Query 5
-- Top 10 Customers by CLV
---------------------------------------------------------

SELECT TOP (10)

    c.customer_unique_id,

    COUNT(DISTINCT o.order_id) AS Total_Orders,

    SUM(p.payment_value) AS Customer_Lifetime_Value

FROM Customers c

INNER JOIN Orders o
    ON c.customer_id = o.customer_id

INNER JOIN Payments p
    ON o.order_id = p.order_id

GROUP BY

    c.customer_unique_id

ORDER BY

    Customer_Lifetime_Value DESC;


/*=========================================================
OBSERVATIONS

1. The customer 0a0a92112bd4c708ca5fde585afaa872 has the highest Customer Lifetime Value (CLV) of 13,664.08 from a single order.

2. The second-highest customer generated a CLV of 9,553.02 across 3 orders, showing that high customer value can also be achieved through repeat purchases.

3. Most of the Top 10 customers generated high CLV from one high-value purchase rather than a large number of orders.

4. Identifying these high-value customers helps businesses design VIP programs, personalized offers, and customer retention strategies.

*/

---------------------------------------------------------
-- Query 6
-- Rank Customers by CLV
---------------------------------------------------------

SELECT

    c.customer_unique_id,

    SUM(p.payment_value) AS Customer_Lifetime_Value,

    RANK() OVER
    (
        ORDER BY SUM(p.payment_value) DESC
    ) AS Customer_Rank

FROM Customers c

INNER JOIN Orders o
    ON c.customer_id = o.customer_id

INNER JOIN Payments p
    ON o.order_id = p.order_id

GROUP BY

    c.customer_unique_id

ORDER BY

    Customer_Rank;

    /*=========================================================
OBSERVATIONS

1. Customers were ranked based on their Customer Lifetime Value (CLV) using the RANK() window function.

2. Customer 0a0a92112bd4c708ca5fde585afaa872 secured Rank 1 with the highest CLV of 13,664.08.

3. No duplicate ranks were observed among the top-ranked customers, indicating that each of the highest CLV values is unique.

4. Customer ranking helps businesses identify their most valuable customers for loyalty programs, personalized marketing, and retention strategies.

*/

/*=========================================================
--Query 7
--Compare ROW_NUMBER(), RANK(), and DENSE_RANK()
=========================================================*/

SELECT

    c.customer_unique_id,

    SUM(p.payment_value) AS Customer_Lifetime_Value,

    ROW_NUMBER() OVER
    (
        ORDER BY SUM(p.payment_value) DESC
    ) AS Row_Number,

    RANK() OVER
    (
        ORDER BY SUM(p.payment_value) DESC
    ) AS Customer_Rank,

    DENSE_RANK() OVER
    (
        ORDER BY SUM(p.payment_value) DESC
    ) AS Dense_Rank

FROM Customers c

INNER JOIN Orders o
    ON c.customer_id = o.customer_id

INNER JOIN Payments p
    ON o.order_id = p.order_id

GROUP BY

    c.customer_unique_id

ORDER BY

    Customer_Lifetime_Value DESC;

/*=========================================================
OBSERVATIONS

1. ROW_NUMBER(), RANK(), and DENSE_RANK() produced identical rankings because all top customers have unique Customer Lifetime Values (CLV).

2. No duplicate CLV values were observed among the top-ranked customers, so there was no difference in the ranking assigned by the three window functions.

3. If customers had identical CLV values, ROW_NUMBER() would assign unique sequential numbers, RANK() would assign the same rank and skip the next rank, while DENSE_RANK() would assign the same rank without skipping subsequent ranks.

4. Comparing these ranking functions helps in selecting the appropriate method for business reporting, customer leaderboards, and performance analysis.

*/

/*=========================================================
--Query 8
--Customer Segmentation using NTILE()
=========================================================*/

SELECT

    c.customer_unique_id,

    SUM(p.payment_value) AS Customer_Lifetime_Value,

    NTILE(4) OVER
    (
        ORDER BY SUM(p.payment_value) DESC
    ) AS Customer_Quartile

FROM Customers c

INNER JOIN Orders o
    ON c.customer_id = o.customer_id

INNER JOIN Payments p
    ON o.order_id = p.order_id

GROUP BY

    c.customer_unique_id

ORDER BY

    Customer_Lifetime_Value DESC;

    /*=========================================================
OBSERVATIONS

1. Customers were divided into four equal-sized quartiles based on their Customer Lifetime Value (CLV) using the NTILE() window function.

2. The first quartile contains the highest-value customers with the greatest CLV.

3. The top 20 customers in the result all belong to Quartile 1, indicating they are among the highest revenue-generating customers.

4. Customer quartiles can be used for targeted marketing campaigns, loyalty programs, and customer segmentation strategies.

*/

/*=========================================================
Query 9
Customer Quartile Summary
=========================================================*/

WITH Customer_CLV AS
(
    SELECT

        c.customer_unique_id,

        SUM(p.payment_value) AS Customer_Lifetime_Value,

        NTILE(4) OVER
        (
            ORDER BY SUM(p.payment_value) DESC
        ) AS Customer_Quartile

    FROM Customers c

    INNER JOIN Orders o
        ON c.customer_id = o.customer_id

    INNER JOIN Payments p
        ON o.order_id = p.order_id

    GROUP BY

        c.customer_unique_id
)

SELECT

    Customer_Quartile,

    COUNT(*) AS Total_Customers,

    MIN(Customer_Lifetime_Value) AS Minimum_CLV,

    MAX(Customer_Lifetime_Value) AS Maximum_CLV,

    AVG(Customer_Lifetime_Value) AS Average_CLV

FROM Customer_CLV

GROUP BY

    Customer_Quartile

ORDER BY

    Customer_Quartile;

    /*=========================================================
OBSERVATIONS

1. Customers were evenly divided into four quartiles based on Customer Lifetime Value (CLV), with approximately 24,000 customers in each segment.

2. Quartile 1 represents the highest-value customers, with CLV ranging from 183.53 to 13,664.08 and an average CLV of 397.48.

3. Quartile 4 represents the lowest-value customers, with CLV ranging from 0.00 to 63.12 and an average CLV of 43.66.

4. The significant difference in average CLV across quartiles indicates a wide variation in customer spending behavior.

5. Businesses can use this segmentation to provide premium services and personalized offers to high-value customers while designing engagement campaigns for lower-value segments.

*/


/*=========================================================
--Query 10
--Running Total of Sales
=========================================================*/

SELECT

    CAST(o.order_purchase_timestamp AS DATE) AS Order_Date,

    SUM(p.payment_value) AS Daily_Sales,

    SUM(SUM(p.payment_value)) OVER
    (
        ORDER BY CAST(o.order_purchase_timestamp AS DATE)
    ) AS Running_Total_Sales

FROM Orders o

INNER JOIN Payments p
    ON o.order_id = p.order_id

GROUP BY

    CAST(o.order_purchase_timestamp AS DATE)

ORDER BY Order_Date;


/*=========================================================
OBSERVATIONS

1. The running total of sales was calculated using the SUM() window function over the ordered purchase dates.

2. The cumulative sales value increases progressively as new daily sales are added, providing a continuous view of revenue growth over time.

3. The running total helps identify long-term sales trends and overall business performance instead of focusing only on daily fluctuations.

4. This type of analysis is commonly used in business dashboards, financial reporting, and sales performance monitoring.

*/



