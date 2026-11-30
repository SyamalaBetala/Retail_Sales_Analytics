USE Retail_Sales_Analytics;
GO

/*=========================================================
                    ORDER ANALYSIS
=========================================================*/

-- 1. Total Orders
SELECT
    COUNT(*) AS Total_Orders
FROM Orders;


-- 2. Orders by Status
SELECT
    order_status,
    COUNT(*) AS Total_Orders
FROM Orders
GROUP BY order_status
ORDER BY Total_Orders DESC;

-- 3. Orders Placed Each Year
SELECT
    YEAR(order_purchase_timestamp) AS Order_Year,
    COUNT(*) AS Total_Orders
FROM Orders
GROUP BY YEAR(order_purchase_timestamp)
ORDER BY Order_Year;

-- 4. Orders Placed Each Month
SELECT
    YEAR(order_purchase_timestamp) AS Order_Year,
    MONTH(order_purchase_timestamp) AS Order_Month,
    COUNT(*) AS Total_Orders
FROM Orders
GROUP BY
    YEAR(order_purchase_timestamp),
    MONTH(order_purchase_timestamp)
ORDER BY
    Order_Year,
    Order_Month;

-- 5. Orders by Weekday
SELECT
    DATENAME(WEEKDAY, order_purchase_timestamp) AS Weekday,
    COUNT(*) AS Total_Orders
FROM Orders
GROUP BY DATENAME(WEEKDAY, order_purchase_timestamp)
ORDER BY Total_Orders DESC;


-- 6. Average Delivery Time (Days)
SELECT
    AVG(
        DATEDIFF(
            DAY,
            order_purchase_timestamp,
            order_delivered_customer_date
        )
    ) AS Avg_Delivery_Days
FROM Orders
WHERE order_delivered_customer_date IS NOT NULL;


-- 7. Fastest and Slowest Delivery
SELECT
    MIN(
        DATEDIFF(
            DAY,
            order_purchase_timestamp,
            order_delivered_customer_date
        )
    ) AS Fastest_Delivery_Days,

    MAX(
        DATEDIFF(
            DAY,
            order_purchase_timestamp,
            order_delivered_customer_date
        )
    ) AS Slowest_Delivery_Days
FROM Orders
WHERE order_delivered_customer_date IS NOT NULL;


-- 8. Orders Delivered After Estimated Date

SELECT
    COUNT(*) AS Late_Deliveries
FROM Orders
WHERE order_delivered_customer_date >
      order_estimated_delivery_date;


-- 9. Order Status Ranking


SELECT
    order_status,
    COUNT(*) AS Total_Orders,

    RANK() OVER
    (
        ORDER BY COUNT(*) DESC
    ) AS Status_Rank
FROM Orders
GROUP BY order_status
ORDER BY Status_Rank;



-- 10. Dense Ranking

SELECT
    order_status,
    COUNT(*) AS Total_Orders,

    DENSE_RANK() OVER
    (
        ORDER BY COUNT(*) DESC
    ) AS Dense_Status_Rank
FROM Orders
GROUP BY order_status
ORDER BY Dense_Status_Rank;


/*=========================================================
                    OBSERVATIONS
===========================================================

1. The Orders table contains 99,441 customer orders.

2. Approximately 97% of all orders were successfully
   delivered (96,478), indicating a high overall order
   fulfillment rate.

3. The remaining orders are distributed across shipped,
   canceled, unavailable, invoiced, processing, created,
   and approved statuses.

4. Order volume increased significantly from
   45,101 orders in 2017 to 54,011 orders in 2018,
   showing business growth.

5. Monthly order volume peaked during November 2017
   (7,544 orders), likely due to seasonal shopping events
   and promotional campaigns.

6. The average delivery time is approximately
   12 days from purchase to customer delivery.

7. Delivery times range from same-day delivery
   (0 days) to a maximum of 210 days, indicating
   the presence of a few extreme delivery delays.

8. A total of 7,827 orders were delivered after the
   estimated delivery date, representing opportunities
   to improve logistics and delivery performance.

9. Customer purchases are fairly evenly distributed
   throughout the week, with Monday recording the
   highest number of orders and Saturday the lowest.

10. Since each order status has a unique order count,
    RANK() and DENSE_RANK() produce identical rankings.

11. Only 20 orders appear after August 2018
    (16 in September and 4 in October), suggesting the
    dataset ends during this period rather than
    containing complete data for the remaining months.

Business Insight:
The business demonstrates strong order fulfillment and
consistent growth. However, delayed deliveries and a few
extreme delivery times indicate opportunities for
improving logistics efficiency and customer satisfaction.

=========================================================*/
