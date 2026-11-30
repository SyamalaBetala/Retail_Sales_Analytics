USE Retail_Sales_Analytics;
GO

/*=========================================================
Challenge 1 — Top Customers by Revenue
=========================================================*/

WITH CustomerRevenue AS
(
    SELECT
        o.customer_id,
        COUNT(DISTINCT o.order_id) AS Total_Orders,
        SUM(p.payment_value) AS Total_Revenue,
        AVG(p.payment_value) AS Avg_Order_Value
    FROM Orders_Raw o
    JOIN Payments_Raw p
        ON o.order_id = p.order_id
    GROUP BY o.customer_id
)

SELECT
    customer_id,
    Total_Orders,
    ROUND(Total_Revenue,2) AS Total_Revenue,
    ROUND(Avg_Order_Value,2) AS Avg_Order_Value,
    DENSE_RANK() OVER(ORDER BY Total_Revenue DESC) AS Customer_Rank
FROM CustomerRevenue
ORDER BY Customer_Rank;


/*=========================================================
Challenge 2 — Best Selling Products
=========================================================*/

WITH ProductSales AS
(
    SELECT
        oi.product_id,
        p.product_category_name,
        SUM(oi.price) AS Revenue,
        COUNT(*) AS Quantity_Sold
    FROM Order_Items_Raw oi
    JOIN Products_Raw p
        ON oi.product_id = p.product_id
    GROUP BY
        oi.product_id,
        p.product_category_name
)

SELECT
    product_id,
    product_category_name,
    Quantity_Sold,
    ROUND(Revenue,2) AS Revenue,
    DENSE_RANK() OVER(ORDER BY Revenue DESC) AS Product_Rank
FROM ProductSales
ORDER BY Product_Rank;


/*=========================================================
Challenge 3 — Monthly Revenue Growth
=========================================================*/

WITH MonthlyRevenue AS
(
    SELECT
        YEAR(o.order_purchase_timestamp) AS Sales_Year,
        MONTH(o.order_purchase_timestamp) AS Sales_Month,
        SUM(p.payment_value) AS Revenue
    FROM Orders_Raw o
    JOIN Payments_Raw p
        ON o.order_id = p.order_id
    GROUP BY
        YEAR(o.order_purchase_timestamp),
        MONTH(o.order_purchase_timestamp)
)

SELECT
    Sales_Year,
    Sales_Month,
    ROUND(Revenue,2) AS Revenue,
    ROUND(
        Revenue
        - LAG(Revenue) OVER(
            ORDER BY Sales_Year, Sales_Month
        ),2) AS Revenue_Growth
FROM MonthlyRevenue
ORDER BY Sales_Year, Sales_Month;


/*=========================================================
Challenge 4 — Repeat Customers
=========================================================*/

SELECT
    customer_id,
    COUNT(order_id) AS Total_Orders
FROM Orders_Raw
GROUP BY customer_id
HAVING COUNT(order_id) > 1
ORDER BY Total_Orders DESC;

/*=========================================================
Challenge 5 — Customer Retention
=========================================================*/

WITH CustomerYears AS
(
SELECT
customer_id,
YEAR(order_purchase_timestamp) AS Purchase_Year
FROM Orders_Raw
GROUP BY
customer_id,
YEAR(order_purchase_timestamp)
)

SELECT
customer_id,
COUNT(*) AS Active_Years
FROM CustomerYears
GROUP BY customer_id
HAVING COUNT(*)>1
ORDER BY Active_Years DESC;


/*=========================================================
Challenge 6 — Seller Performance
=========================================================*/

SELECT
seller_id,
COUNT(order_id) AS Orders_Sold,
ROUND(SUM(price),2) AS Revenue,
ROUND(AVG(price),2) AS Avg_Order_Value
FROM Order_Items_Raw
GROUP BY seller_id
ORDER BY Revenue DESC;

/*=========================================================
Challenge 7 — Order Analytics
=========================================================*/

SELECT
order_status,
COUNT(*) AS Total_Orders,
ROUND(AVG(DATEDIFF(day,
order_purchase_timestamp,
order_delivered_customer_date)),2) AS Avg_Delivery_Days
FROM Orders_Raw
WHERE order_delivered_customer_date IS NOT NULL
GROUP BY order_status
ORDER BY Total_Orders DESC;

/*=========================================================
Challenge 8 — Product Analytics
=========================================================*/

SELECT
p.product_category_name,
COUNT(DISTINCT oi.product_id) AS Unique_Products,
ROUND(SUM(oi.price),2) AS Revenue,
ROUND(AVG(oi.price),2) AS Avg_Product_Price
FROM Products_Raw p
JOIN Order_Items_Raw oi
ON p.product_id=oi.product_id
GROUP BY p.product_category_name
ORDER BY Revenue DESC;

/*=========================================================
Challenge 9 — Advanced Window Functions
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

SELECT
customer_id,
Revenue,
RANK() OVER(ORDER BY Revenue DESC) AS Rank_No,
DENSE_RANK() OVER(ORDER BY Revenue DESC) AS Dense_Rank,
NTILE(4) OVER(ORDER BY Revenue DESC) AS Customer_Quartile
FROM CustomerRevenue
ORDER BY Revenue DESC;

/*=========================================================
Challenge 10 — Final Business Dashboard
=========================================================*/

SELECT
COUNT(DISTINCT o.order_id) AS Total_Orders,
COUNT(DISTINCT o.customer_id) AS Total_Customers,
COUNT(DISTINCT oi.product_id) AS Total_Products,
ROUND(SUM(p.payment_value),2) AS Total_Revenue,
ROUND(AVG(p.payment_value),2) AS Avg_Order_Value,
ROUND(MAX(p.payment_value),2) AS Highest_Order,
ROUND(MIN(p.payment_value),2) AS Lowest_Order
FROM Orders_Raw o
JOIN Payments_Raw p
ON o.order_id=p.order_id
JOIN Order_Items_Raw oi
ON o.order_id=oi.order_id;


/*=========================================================
MODULE 6 – ADVANCED SQL ANALYTICS
OBSERVATIONS (Queries 1–4)
=========================================================

Query 1 – Customer Lifetime Value (CLV)

Observation:
• The query calculated the total lifetime spending of each customer.
• Customer ID 1617b1357756262bfa56ab541c47bc16 recorded the highest lifetime value of 13,664.08.
• The ranking identified the top 50 highest-value customers.
• Only a small number of customers contributed significantly higher revenue than the majority.
• This analysis helps businesses identify VIP customers for loyalty programs and personalized marketing campaigns.


---------------------------------------------------------

Query 2 – Top Revenue Generating Products

Observation:
• The query ranked products based on total revenue generated.
• Product bb50f2e236e5eea0100680137654686c (Beauty & Health category) generated the highest revenue (63,885.00).
• Beauty & Health, Watches & Gifts, PCs, and Computer Accessories dominated the highest revenue products.
• Some products generated high revenue through high sales volume, while others achieved it through higher selling prices.
• This analysis helps identify best-selling products for inventory planning and promotional strategies.


---------------------------------------------------------

Query 3 – Month-over-Month Sales Growth

Observation:
• The query compared monthly sales revenue with the previous month using the LAG() function.
• Sales showed consistent growth throughout most of 2017 and early 2018.
• November 2017 recorded the largest positive increase due to seasonal demand.
• Large declines were observed after peak sales months, especially December 2017.
• September and October 2018 showed very low revenue because the dataset contains incomplete data for those months.
• This analysis helps businesses understand seasonal sales patterns and revenue trends over time.


---------------------------------------------------------

Query 4 – Customers with Consecutive Monthly Purchases

Observation:
• The query searched for customers who made purchases in consecutive months.
• No rows were returned.
• This indicates that no customers in the dataset satisfied the consecutive monthly purchase condition.
• The result suggests that repeat purchases across consecutive months were either rare or absent in the available data.
• This insight may indicate opportunities for improving customer retention and repeat purchase behavior.

---------------------------------------------------------

Query 5 – Customers with Above Average Spending

Observation:
• The query returned no rows.
• No customer satisfied the filtering condition used in the query.
• This suggests either the threshold was very high or the query logic already filtered those customers.
• No exceptional customer was identified under the given condition.

-----------------------------------------------------------

Query 6 – Seller Performance Analysis

Observation:
• Seller 4869f7a5dfa277a7dca6462dcf3b52b2 generated the highest total revenue (₹229,472.63).
• Some sellers processed thousands of orders but had relatively low average order values.
• Other sellers handled fewer orders but maintained very high average order values, indicating premium-priced products.
• The highest average order value exceeded ₹1,600 despite having only a small number of orders.
• Seller performance varies significantly between high-volume and high-value business models.
• These insights can be used for seller ranking, commission planning, and performance incentives.

-----------------------------------------------------------

Query 7 – Order Status Distribution

Observation:
• Delivered orders dominate the dataset with 96,470 orders.
• Only 6 cancelled orders were returned under the query conditions.
• Delivered orders required an average of approximately 12 days.
• Cancelled orders remained open for approximately 20 days before cancellation.
• The dataset indicates excellent order fulfillment performance with an extremely low cancellation rate.

-----------------------------------------------------------

Query 8 – Category Sales Performance

Observation:
• Beauty & Health generated the highest total revenue (₹1.26 million).
• Watches, Bed & Bath, Sports, and Computer Accessories were the other leading categories.
• Categories such as PCS generated very high average order values despite low sales volume.
• Categories like Beauty & Health achieved high revenue mainly through large sales volume.
• Some premium categories sold fewer products but contributed significant revenue due to higher pricing.
• One NULL product category still exists, indicating remaining data quality issues.

-----------------------------------------------------------

Query 9 – Customer Revenue Ranking Comparison

Observation:
• ROW_NUMBER(), RANK(), and DENSE_RANK() produced identical rankings for most customers because revenues were unique.
• Customers with identical revenue values shared the same RANK() and DENSE_RANK().
• ROW_NUMBER() still assigned unique sequential numbers to tied customers.
• NTILE(1) placed every row into the same bucket because only one bucket was requested.
• This query demonstrates the practical differences between SQL ranking functions.

-----------------------------------------------------------

Query 10 – Business KPI Dashboard

Observation:
• Total Orders: 98,665
• Total Customers: 98,665
• Active Sellers: 32,951
• Total Revenue: ₹20,308,134.71
• Average Order Value: ₹172.69
• Highest Customer Spend: ₹13,664.08
• Minimum Revenue recorded: ₹0.00
• These KPIs provide a concise executive summary of overall marketplace performance.
• The business appears to have a large customer base with a healthy distribution of sellers and revenue.


=========================================================*/