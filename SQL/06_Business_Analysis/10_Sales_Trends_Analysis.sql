USE Retail_Sales_Analytics;
GO

/*=========================================================
                SALES TRENDS ANALYSIS
=========================================================*/

--=========================================================
-- 1. Total Sales by Year
--=========================================================

SELECT
    YEAR(o.order_purchase_timestamp) AS Order_Year,
    ROUND(SUM(p.payment_value),2) AS Total_Sales
FROM Orders o
JOIN Payments p
    ON o.order_id = p.order_id
GROUP BY YEAR(o.order_purchase_timestamp)
ORDER BY Order_Year;


--=========================================================
-- 2. Total Sales by Month
--=========================================================

SELECT
    YEAR(o.order_purchase_timestamp) AS Order_Year,
    MONTH(o.order_purchase_timestamp) AS Order_Month,
    ROUND(SUM(p.payment_value),2) AS Total_Sales
FROM Orders o
JOIN Payments p
    ON o.order_id = p.order_id
GROUP BY
    YEAR(o.order_purchase_timestamp),
    MONTH(o.order_purchase_timestamp)
ORDER BY
    Order_Year,
    Order_Month;


--=========================================================
-- 3. Average Monthly Sales
--=========================================================

SELECT
    ROUND(AVG(Monthly_Sales),2) AS Avg_Monthly_Sales
FROM
(
    SELECT
        YEAR(o.order_purchase_timestamp) AS Order_Year,
        MONTH(o.order_purchase_timestamp) AS Order_Month,
        SUM(p.payment_value) AS Monthly_Sales
    FROM Orders o
    JOIN Payments p
        ON o.order_id = p.order_id
    GROUP BY
        YEAR(o.order_purchase_timestamp),
        MONTH(o.order_purchase_timestamp)
) AS MonthlyData;


--=========================================================
-- 4. Highest Sales Month
--=========================================================

SELECT TOP (1)
    YEAR(o.order_purchase_timestamp) AS Order_Year,
    MONTH(o.order_purchase_timestamp) AS Order_Month,
    ROUND(SUM(p.payment_value),2) AS Total_Sales
FROM Orders o
JOIN Payments p
    ON o.order_id = p.order_id
GROUP BY
    YEAR(o.order_purchase_timestamp),
    MONTH(o.order_purchase_timestamp)
ORDER BY Total_Sales DESC;


--=========================================================
-- 5. Lowest Sales Month
--=========================================================

SELECT TOP (1)
    YEAR(o.order_purchase_timestamp) AS Order_Year,
    MONTH(o.order_purchase_timestamp) AS Order_Month,
    ROUND(SUM(p.payment_value),2) AS Total_Sales
FROM Orders o
JOIN Payments p
    ON o.order_id = p.order_id
GROUP BY
    YEAR(o.order_purchase_timestamp),
    MONTH(o.order_purchase_timestamp)
ORDER BY Total_Sales ASC;


--=========================================================
-- 6. Sales by Weekday
--=========================================================

SELECT
    DATENAME(WEEKDAY, o.order_purchase_timestamp) AS Weekday,
    ROUND(SUM(p.payment_value),2) AS Total_Sales
FROM Orders o
JOIN Payments p
    ON o.order_id = p.order_id
GROUP BY DATENAME(WEEKDAY, o.order_purchase_timestamp)
ORDER BY Total_Sales DESC;


--=========================================================
-- 7. Average Daily Sales
--=========================================================

SELECT
    ROUND(
        AVG(Daily_Sales),
        2
    ) AS Avg_Daily_Sales
FROM
(
    SELECT
        CAST(order_purchase_timestamp AS DATE) AS Order_Date,
        SUM(payment_value) AS Daily_Sales
    FROM Orders o
    JOIN Payments p
        ON o.order_id = p.order_id
    GROUP BY CAST(order_purchase_timestamp AS DATE)
) AS DailyData;


--=========================================================
-- 8. Top 10 Highest Sales Days
--=========================================================

SELECT TOP (10)
    CAST(order_purchase_timestamp AS DATE) AS Order_Date,
    ROUND(SUM(payment_value),2) AS Total_Sales
FROM Orders o
JOIN Payments p
    ON o.order_id = p.order_id
GROUP BY CAST(order_purchase_timestamp AS DATE)
ORDER BY Total_Sales DESC;


--=========================================================
-- 9. Running Total Sales
--=========================================================

SELECT
    CAST(order_purchase_timestamp AS DATE) AS Order_Date,
    ROUND(SUM(payment_value),2) AS Daily_Sales,

    ROUND(
        SUM(SUM(payment_value)) OVER(
            ORDER BY CAST(order_purchase_timestamp AS DATE)
        ),
        2
    ) AS Running_Total_Sales

FROM Orders o
JOIN Payments p
    ON o.order_id = p.order_id
GROUP BY CAST(order_purchase_timestamp AS DATE)
ORDER BY Order_Date;


--=========================================================
-- 10. Monthly Sales Ranking
--=========================================================

SELECT
    YEAR(o.order_purchase_timestamp) AS Order_Year,
    MONTH(o.order_purchase_timestamp) AS Order_Month,
    ROUND(SUM(payment_value),2) AS Total_Sales,

    DENSE_RANK() OVER
    (
        ORDER BY SUM(payment_value) DESC
    ) AS Sales_Rank

FROM Orders o
JOIN Payments p
    ON o.order_id = p.order_id

GROUP BY
    YEAR(o.order_purchase_timestamp),
    MONTH(o.order_purchase_timestamp)

ORDER BY Sales_Rank;



/*=========================================================
                    OBSERVATIONS
===========================================================

1. Total sales increased significantly over the years,
   growing from 59,362.34 in 2016 to 7.25 million in
   2017 and 8.70 million in 2018.

2. The average monthly sales across the dataset are
   approximately 640,354.88.

3. November 2017 recorded the highest monthly sales
   (1,194,882.80), indicating a strong seasonal
   shopping period.

4. December 2016 recorded the lowest monthly sales
   (19.62), mainly because the dataset contains
   very limited transactions for that month.

5. Monthly sales showed steady growth throughout
   2017 and remained consistently above one million
   during several months of 2018.

6. Monday generated the highest sales revenue,
   followed by Tuesday and Wednesday, while
   Saturday recorded the lowest sales.

7. The average daily sales amount is approximately
   25,290.48.

8. The highest single-day sales occurred on
   24-Nov-2017 (179,200.03), which likely
   corresponds to Black Friday shopping.

9. Running total sales show continuous revenue
   growth throughout the observation period,
   reflecting steady business expansion.

10. Monthly sales rankings confirm that most of the
    highest-performing months occurred during
    late 2017 and throughout 2018.

Business Insight:
Sales demonstrate strong year-over-year growth,
with clear seasonal peaks during major shopping
events such as November (Black Friday). The
business experienced rapid expansion from 2017
to 2018, suggesting increasing customer demand
and marketplace adoption.

==========================================================*/