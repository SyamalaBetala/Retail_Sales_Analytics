USE Retail_Sales_Analytics;
GO

/*=========================================================
Query 1: Basic CTE
=========================================================*/

WITH CustomerRevenue AS
(
    SELECT
        o.customer_id,
        SUM(p.payment_value) AS Total_Revenue
    FROM Orders_Raw o
    JOIN Payments_Raw p
        ON o.order_id = p.order_id
    GROUP BY o.customer_id
)

SELECT TOP 20 *
FROM CustomerRevenue
ORDER BY Total_Revenue DESC;


/*=========================================================
Query 2: Multiple CTEs
=========================================================*/

WITH CustomerRevenue AS
(
    SELECT
        o.customer_id,
        SUM(p.payment_value) AS Revenue
    FROM Orders_Raw o
    JOIN Payments_Raw p
        ON o.order_id=p.order_id
    GROUP BY o.customer_id
),

AverageRevenue AS
(
    SELECT AVG(Revenue) AS AvgRevenue
    FROM CustomerRevenue
)

SELECT
    c.customer_id,
    c.Revenue,
    a.AvgRevenue
FROM CustomerRevenue c
CROSS JOIN AverageRevenue a
WHERE c.Revenue>a.AvgRevenue
ORDER BY c.Revenue DESC;

USE Retail_Sales_Analytics;
GO

/*=========================================================
Query 3: CTE + Ranking
=========================================================*/

WITH CustomerRevenue AS
(
    SELECT
        o.customer_id,
        SUM(p.payment_value) AS Revenue
    FROM Orders_Raw o
    JOIN Payments_Raw p
        ON o.order_id=p.order_id
    GROUP BY o.customer_id
)

SELECT TOP 20
    customer_id,
    Revenue,
    DENSE_RANK() OVER(ORDER BY Revenue DESC) AS Revenue_Rank
FROM CustomerRevenue;

USE Retail_Sales_Analytics;
GO

/*=========================================================
Query 4: Recursive CTE
=========================================================*/

WITH Numbers AS
(
    SELECT 1 AS Num

    UNION ALL

    SELECT Num+1
    FROM Numbers
    WHERE Num<20
)

SELECT *
FROM Numbers
OPTION(MAXRECURSION 20);

USE Retail_Sales_Analytics;
GO

/*=========================================================
Query 5: Monthly Revenue
=========================================================*/

WITH MonthlyRevenue AS
(
    SELECT
        YEAR(order_purchase_timestamp) AS Order_Year,
        MONTH(order_purchase_timestamp) AS Order_Month,
        SUM(payment_value) AS Revenue

    FROM Orders_Raw o
    JOIN Payments_Raw p

        ON o.order_id=p.order_id

    GROUP BY
        YEAR(order_purchase_timestamp),
        MONTH(order_purchase_timestamp)
)

SELECT *
FROM MonthlyRevenue
ORDER BY Order_Year,Order_Month;

USE Retail_Sales_Analytics;
GO

/*=========================================================
Query 6: Best Revenue Month
=========================================================*/

WITH MonthlyRevenue AS
(
    SELECT
        YEAR(order_purchase_timestamp) AS Order_Year,
        MONTH(order_purchase_timestamp) AS Order_Month,
        SUM(payment_value) Revenue

    FROM Orders_Raw o
    JOIN Payments_Raw p

        ON o.order_id=p.order_id

    GROUP BY
        YEAR(order_purchase_timestamp),
        MONTH(order_purchase_timestamp)
)

SELECT TOP 1 *
FROM MonthlyRevenue
ORDER BY Revenue DESC;

USE Retail_Sales_Analytics;
GO

/*=========================================================
Query 7: Customers Above Average Revenue
=========================================================*/

WITH CustomerRevenue AS
(
    SELECT
        customer_id,
        SUM(payment_value) Revenue

    FROM Orders_Raw o
    JOIN Payments_Raw p

        ON o.order_id=p.order_id

    GROUP BY customer_id
)

SELECT *
FROM CustomerRevenue
WHERE Revenue>
(
SELECT AVG(Revenue)
FROM CustomerRevenue
)
ORDER BY Revenue DESC;

USE Retail_Sales_Analytics;
GO

/*=========================================================
Query 8: Top Customer per State
=========================================================*/

WITH CustomerRevenue AS
(
SELECT
    c.customer_state,
    o.customer_id,
    SUM(payment_value) Revenue

FROM Customers_Raw c

JOIN Orders_Raw o
ON c.customer_id=o.customer_id

JOIN Payments_Raw p
ON o.order_id=p.order_id

GROUP BY
c.customer_state,
o.customer_id
)

SELECT *
FROM
(
SELECT
*,
ROW_NUMBER() OVER
(
PARTITION BY customer_state
ORDER BY Revenue DESC
) rn

FROM CustomerRevenue
)x

WHERE rn=1

ORDER BY Revenue DESC;

/*OBSERVATIONS:
1.
--Customer 1617b1357756262bfa56ab541c47bc16 generated the highest revenue (13,664.08).
--The next highest customers generated between 6,700–7,300, almost half of the top customer's spending.
--Revenue distribution is highly skewed, with a few customers contributing disproportionately to sales.
2.
--Average Revenue = 160.99
--Every customer in the Top 50 generated revenue far above the average customer revenue.
--The highest customer spent nearly 85 times the average.
--This indicates a classic long-tail distribution where a small percentage of customers contribute a significant portion of total revenue.
3.
--Customers are ranked according to total spending.
--Since the top revenues are unique, each customer receives a unique rank.
--DENSE_RANK() is useful because if two customers had identical revenue, they would share the same rank without leaving gaps.
4.
--ROW_NUMBER() successfully generated sequential numbers from 1 onward.
--This demonstrates that window functions are not limited to ranking business data and can also be used to generate ordered sequences.
5.
--Sales steadily increased throughout 2017.
--Revenue crossed 1 million in early 2018.
--November 2017 recorded a particularly strong increase.
--September and October 2018 show unusually low revenue because the dataset ends during those months.
6.
--November 2017 generated the highest monthly revenue (1,194,882.80).
--This likely reflects seasonal shopping events and promotional campaigns.
7.
--The repeated query confirms the consistency of the ranking.
--The same customers remain the highest contributors, validating the revenue calculations.
8.
--Every Brazilian state has a different highest-spending customer.
--Rio de Janeiro (RJ) contains the highest individual customer overall.
--Large commercial states like SP, RJ, MG, ES dominate high-value customers.
--Smaller states contribute lower maximum customer revenues but still have identifiable top customers.

*/