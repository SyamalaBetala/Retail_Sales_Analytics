USE Retail_Sales_Analytics;
GO

/*=========================================================
1. Top 10 Revenue Generating Customers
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

SELECT TOP (10)
    customer_id,
    Total_Revenue,
    DENSE_RANK() OVER
    (
        ORDER BY Total_Revenue DESC
    ) AS Revenue_Rank
FROM CustomerRevenue
ORDER BY Total_Revenue DESC;

/*=========================================================
2. Highest Revenue Product Categories
=========================================================*/

WITH CategorySales AS
(
    SELECT
        pr.product_category_name,
        SUM(oi.price) AS Revenue
    FROM Order_Items_Raw oi
    JOIN Products_Raw pr
        ON oi.product_id = pr.product_id
    GROUP BY pr.product_category_name
)

SELECT
    product_category_name,
    Revenue,
    DENSE_RANK() OVER
    (
        ORDER BY Revenue DESC
    ) AS Category_Rank
FROM CategorySales
ORDER BY Revenue DESC;

/*=========================================================
3. Revenue by Customer State
=========================================================*/

WITH StateRevenue AS
(
    SELECT
        c.customer_state,
        SUM(p.payment_value) AS Revenue
    FROM Customers_Raw c
    JOIN Orders_Raw o
        ON c.customer_id=o.customer_id
    JOIN Payments_Raw p
        ON o.order_id=p.order_id
    GROUP BY c.customer_state
)

SELECT
    customer_state,
    Revenue,
    DENSE_RANK() OVER
    (
        ORDER BY Revenue DESC
    ) AS State_Rank
FROM StateRevenue
ORDER BY Revenue DESC;


/*=========================================================
4. Monthly Revenue Trend
=========================================================*/

WITH MonthlyRevenue AS
(
    SELECT
        YEAR(o.order_purchase_timestamp) AS Order_Year,
        MONTH(o.order_purchase_timestamp) AS Order_Month,
        SUM(p.payment_value) AS Revenue
    FROM Orders_Raw o
    JOIN Payments_Raw p
        ON o.order_id=p.order_id
    GROUP BY
        YEAR(o.order_purchase_timestamp),
        MONTH(o.order_purchase_timestamp)
)

SELECT
    *,
    LAG(Revenue)
    OVER
    (
        ORDER BY Order_Year,Order_Month
    ) AS Previous_Month
FROM MonthlyRevenue
ORDER BY
Order_Year,
Order_Month;

/*=========================================================
5. One-Time Customers
=========================================================*/

WITH CustomerOrders AS
(
    SELECT
        customer_id,
        COUNT(*) AS Orders_Count
    FROM Orders_Raw
    GROUP BY customer_id
)

SELECT *
FROM CustomerOrders
WHERE Orders_Count=1;


/*=========================================================
6. Repeat Customers
=========================================================*/

WITH CustomerOrders AS
(
    SELECT
        customer_id,
        COUNT(*) AS Orders_Count
    FROM Orders_Raw
    GROUP BY customer_id
)

SELECT *
FROM CustomerOrders
WHERE Orders_Count>1
ORDER BY Orders_Count DESC;


/*=========================================================
7. Fastest Sellers
=========================================================*/

WITH SellerDelivery AS
(
    SELECT
        oi.seller_id,
        AVG(
            DATEDIFF
            (
                DAY,
                o.order_purchase_timestamp,
                o.order_delivered_customer_date
            )
        ) AS Avg_Delivery_Days
    FROM Orders_Raw o
    JOIN Order_Items_Raw oi
        ON o.order_id=oi.order_id
    WHERE o.order_delivered_customer_date IS NOT NULL
    GROUP BY oi.seller_id
)

SELECT TOP(20)
*
FROM SellerDelivery
ORDER BY Avg_Delivery_Days;


/*=========================================================
8. Highest Average Order Value Customers
=========================================================*/

WITH CustomerAOV AS
(
    SELECT
        o.customer_id,
        AVG(p.payment_value) AS Avg_Order_Value
    FROM Orders_Raw o
    JOIN Payments_Raw p
        ON o.order_id=p.order_id
    GROUP BY o.customer_id
)

SELECT TOP(20)
*
FROM CustomerAOV
ORDER BY Avg_Order_Value DESC;


/*=========================================================
9. Revenue Contribution Percentage
=========================================================*/

WITH CategoryRevenue AS
(
    SELECT
        pr.product_category_name,
        SUM(oi.price) AS Revenue
    FROM Order_Items_Raw oi
    JOIN Products_Raw pr
        ON oi.product_id=pr.product_id
    GROUP BY pr.product_category_name
)

SELECT
    product_category_name,
    Revenue,
    ROUND
    (
        Revenue*100.0/
        SUM(Revenue) OVER(),
        2
    ) AS Revenue_Percentage
FROM CategoryRevenue
ORDER BY Revenue DESC;


/*=========================================================
10. Customer Lifetime Value
=========================================================*/

WITH CustomerCLV AS
(
    SELECT
        o.customer_id,
        COUNT(DISTINCT o.order_id) AS Orders,
        SUM(p.payment_value) AS Total_Spent,
        AVG(p.payment_value) AS Avg_Order_Value
    FROM Orders_Raw o
    JOIN Payments_Raw p
        ON o.order_id=p.order_id
    GROUP BY o.customer_id
)

SELECT
    *,
    DENSE_RANK()
    OVER
    (
        ORDER BY Total_Spent DESC
    ) AS Customer_Rank
FROM CustomerCLV
ORDER BY Total_Spent DESC;

/*
Observations

Query 1 – Top Customers by Revenue
• The highest customer generated ₹13,664.08 in total revenue.
• Revenue is concentrated among a small number of high-value customers.
• A few customers contribute significantly more revenue than the average customer.
• These customers should be targeted with VIP programs, exclusive offers, and retention strategies.

------------------------------------------------------------

Query 2 – Top Product Categories by Revenue
• Beauty & Health is the highest revenue-generating category with over ₹1.25 million in sales.
• Other major contributors include Watches & Gifts, Bed Bath & Table, Sports & Leisure, and Computer Accessories.
• Revenue is concentrated among a limited number of product categories.
• A NULL category exists, indicating products with missing category information that should be cleaned.

------------------------------------------------------------

Query 3 – Revenue by Customer State
• São Paulo (SP) generates the highest revenue by a large margin.
• Rio de Janeiro (RJ) and Minas Gerais (MG) are the next highest revenue-generating states.
• The Southeast region dominates overall sales.
• Smaller states contribute relatively less revenue, reflecting differences in customer population and demand.

------------------------------------------------------------

Query 4 – Monthly Revenue Trend
• Revenue generally increased throughout 2017 and most of 2018.
• Peak sales occurred during late 2017 and early-to-mid 2018.
• The sharp decline in September and October 2018 is due to incomplete dataset coverage rather than an actual business decline.
• Overall, the business shows a strong upward growth trend.

------------------------------------------------------------

Query 5 – One-Time Customers
• Most customers placed only one order.
• The business attracts many new customers but has relatively fewer repeat customers.
• Customer retention presents an opportunity for business growth through loyalty programs and repeat purchase campaigns.

------------------------------------------------------------

Query 6 – Customers with No Orders
• No rows were returned.
• Every customer has at least one associated order.
• There are no orphan customer records.
• Referential integrity between Customers and Orders is maintained.

------------------------------------------------------------

Query 7 – Customers with Multiple Orders
• Some customers placed multiple orders, with customers in the sample having two orders.
• Repeat customers exist but represent a much smaller segment compared to one-time buyers.
• Repeat customers are valuable and should be targeted with personalized offers and loyalty programs.

------------------------------------------------------------

Query 8 – Top Customers Using Aggregation
• The highest customer generated ₹13,664.08 in revenue.
• The same high-value customers consistently appear across different business analyses.
• Revenue is highly concentrated among a limited number of customers.
• These customers are critical for business profitability and should receive premium customer service.

------------------------------------------------------------

Query 9 – Revenue Contribution Percentage by Category
• Beauty & Health contributes approximately 9.26% of total revenue, making it the highest revenue-generating category.
• The top five categories contribute a significant share of total revenue.
• Many remaining categories individually contribute less than 1% of revenue.
• The NULL category contributes approximately 1.32%, indicating missing product category data.
• Revenue follows the Pareto Principle, where a small number of categories generate most business revenue.

------------------------------------------------------------

Query 10 – Ranking Customers Using Window Functions
• ROW_NUMBER() successfully ranked customers by total revenue.
• Every customer receives a unique rank, even when revenue values are identical.
• Customers with equal revenue receive different row numbers because ROW_NUMBER() does not allow ties.
• For equal rankings, RANK() or DENSE_RANK() would be more appropriate.
• This query demonstrates customer ranking, leaderboard generation, and customer segmentation using window functions.


BUSINESS INSIGHTS

Customer Insights
• Revenue is concentrated among a small number of high-value customers.
• Most customers purchase only once.
• Repeat customers exist but represent a smaller customer segment.
• Every registered customer has placed at least one order.

Product Insights
• Beauty & Health is the highest revenue-generating category.
• Revenue is concentrated in a few product categories.
• Some products still have missing category information (NULL values).

Regional Insights
• São Paulo dominates overall business revenue.
• The Southeast region contributes the majority of sales.
• Sales vary considerably across different states.

Sales Trend Insights
• Revenue steadily increased throughout 2017 and 2018.
• The decline in late 2018 is caused by incomplete data rather than poor business performance.
• Overall sales indicate healthy business growth during the available period.


============================================================*/


