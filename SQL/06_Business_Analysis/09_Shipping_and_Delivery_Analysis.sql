USE Retail_Sales_Analytics;
GO

/*=========================================================
        SHIPPING & DELIVERY ANALYSIS
=========================================================*/

--=========================================================
-- 1. Average Delivery Time (Days)
--=========================================================

SELECT
    ROUND(AVG(
        DATEDIFF(DAY,
                 order_purchase_timestamp,
                 order_delivered_customer_date)
    ),2) AS Avg_Delivery_Days
FROM Orders
WHERE order_delivered_customer_date IS NOT NULL;


--=========================================================
-- 2. Average Approval Time (Hours)
--=========================================================

SELECT
    ROUND(AVG(
        DATEDIFF(HOUR,
                 order_purchase_timestamp,
                 order_approved_at)
    ),2) AS Avg_Approval_Hours
FROM Orders
WHERE order_approved_at IS NOT NULL;


--=========================================================
-- 3. Average Shipping Time (Days)
--=========================================================

SELECT
    ROUND(AVG(
        DATEDIFF(DAY,
                 order_delivered_carrier_date,
                 order_delivered_customer_date)
    ),2) AS Avg_Shipping_Days
FROM Orders
WHERE order_delivered_carrier_date IS NOT NULL
AND order_delivered_customer_date IS NOT NULL;


--=========================================================
-- 4. Average Time to Carrier (Days)
--=========================================================

SELECT
    ROUND(AVG(
        DATEDIFF(DAY,
                 order_approved_at,
                 order_delivered_carrier_date)
    ),2) AS Avg_Time_To_Carrier
FROM Orders
WHERE order_approved_at IS NOT NULL
AND order_delivered_carrier_date IS NOT NULL;


--=========================================================
-- 5. Delayed Deliveries
--=========================================================

SELECT
    COUNT(*) AS Delayed_Orders
FROM Orders
WHERE order_delivered_customer_date >
      order_estimated_delivery_date;


--=========================================================
-- 6. On-Time Deliveries
--=========================================================

SELECT
    COUNT(*) AS OnTime_Orders
FROM Orders
WHERE order_delivered_customer_date <=
      order_estimated_delivery_date;


--=========================================================
-- 7. Delivery Status
--=========================================================

SELECT
    CASE
        WHEN order_delivered_customer_date >
             order_estimated_delivery_date
        THEN 'Delayed'

        ELSE 'On Time'
    END AS Delivery_Status,

    COUNT(*) AS Total_Orders
FROM Orders
WHERE order_delivered_customer_date IS NOT NULL
GROUP BY
CASE
        WHEN order_delivered_customer_date >
             order_estimated_delivery_date
        THEN 'Delayed'

        ELSE 'On Time'
END;


--=========================================================
-- 8. Monthly Average Delivery Time
--=========================================================

SELECT
    YEAR(order_purchase_timestamp) AS Order_Year,
    MONTH(order_purchase_timestamp) AS Order_Month,

    ROUND(
        AVG(
            DATEDIFF(DAY,
                     order_purchase_timestamp,
                     order_delivered_customer_date)
        ),2
    ) AS Avg_Delivery_Days

FROM Orders
WHERE order_delivered_customer_date IS NOT NULL

GROUP BY
YEAR(order_purchase_timestamp),
MONTH(order_purchase_timestamp)

ORDER BY
Order_Year,
Order_Month;


--=========================================================
-- 9. Fastest Delivered Orders
--=========================================================

SELECT TOP (10)

    order_id,

    DATEDIFF(DAY,
             order_purchase_timestamp,
             order_delivered_customer_date)
             AS Delivery_Days

FROM Orders
WHERE order_delivered_customer_date IS NOT NULL

ORDER BY Delivery_Days;


--=========================================================
-- 10. Longest Delivered Orders
--=========================================================

SELECT TOP (10)

    order_id,

    DATEDIFF(DAY,
             order_purchase_timestamp,
             order_delivered_customer_date)
             AS Delivery_Days

FROM Orders
WHERE order_delivered_customer_date IS NOT NULL

ORDER BY Delivery_Days DESC;


/*=========================================================
                    OBSERVATIONS
===========================================================

1. The average delivery time from purchase to customer
   delivery is approximately 12 days.

2. Orders are approved quickly, with an average approval
   time of about 10 hours.

3. Once handed over to the carrier, products take an
   average of 9 days to reach customers.

4. Sellers dispatch orders to logistics partners within
   an average of 2 days after order approval.

5. Out of all delivered orders, 88,649 were delivered
   on or before the estimated delivery date, while
   7,827 orders were delayed.

6. Approximately 91.9% of deliveries were completed
   on time, indicating strong logistics performance.

7. Monthly average delivery time remained relatively
   stable between 7 and 16 days during most of
   2017 and 2018.

8. The fastest deliveries reached customers within
   the same day (0 days), while several orders were
   delivered within just 1 day.

9. The longest delivery recorded took 210 days,
   highlighting a few extreme outlier cases.

10. The large difference between average delivery time
    (12 days) and the maximum delivery time (210 days)
    suggests that most deliveries are efficient, but a
    small number of exceptional delays exist.

Business Insight:
The logistics network performs efficiently for the
majority of orders, with nearly 92% delivered on time.
However, a small number of extreme delivery delays
indicate opportunities for investigating carrier
performance, regional logistics issues, or exceptional
operational cases.

=========================================================*/