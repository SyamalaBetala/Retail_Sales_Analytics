USE Retail_Sales_Analytics;
GO

/*=========================================================
                    SALES KPIs
=========================================================*/
--KPI 1 — Total Orders

SELECT
    COUNT(*) AS Total_Orders
FROM Orders;

--KPI 2 — Delivered Orders
SELECT
    COUNT(*) AS Delivered_Orders
FROM Orders
WHERE order_status = 'delivered';


--KPI 3 — Cancelled Orders
SELECT
    COUNT(*) AS Cancelled_Orders
FROM Orders
WHERE order_status = 'canceled';


--KPI 4 — Total Revenue
SELECT
    ROUND(SUM(payment_value),2) AS Total_Revenue
FROM Payments;


--KPI 5 — Average Order Value
SELECT
    ROUND(AVG(payment_value),2) AS Average_Order_Value
FROM Payments;


--KPI 6 — Highest Order Value
SELECT
    MAX(payment_value) AS Highest_Order_Value
FROM Payments;


--KPI 7 — Lowest Order Value
SELECT
    MIN(payment_value) AS Lowest_Order_Value
FROM Payments;


--KPI 8 — Average Freight Cost
SELECT
    ROUND(AVG(freight_value),2) AS Average_Freight
FROM Order_Items;


--KPI 9 — Total Products Sold
SELECT
    COUNT(*) AS Total_Products_Sold
FROM Order_Items;


--KPI 10 — Total Customers
SELECT
    COUNT(*) AS Total_Customers
FROM Customers;

--KPI 11 -- TotalUnique Customers
SELECT COUNT(DISTINCT customer_unique_id) AS Unique_Customers
FROM Customers;

/*=========================================================
                    OBSERVATIONS
=========================================================

1. The dataset contains 99,441 customer orders.

2. Out of all orders, 96,478 were successfully delivered,
   indicating a high order fulfillment rate.

3. A total of 625 orders were cancelled.

4. The total revenue generated from all payments is
   16,008,872.12.

5. The average payment value per transaction is 154.10.

6. The highest payment value recorded is 13,664.08,
   while the lowest payment value is 0.00.

7. The average freight (shipping) cost per order item
   is 19.99.

8. A total of 112,650 order items were sold, indicating
   that many orders contained multiple products.

9. The dataset contains 99,441 total customers.

10.The dataset contains 96096 unique customers.

Business Insight:
The business demonstrates a strong order fulfillment rate,
healthy revenue generation, and relatively low cancellation
levels. The difference between the number of orders and
order items indicates that customers frequently purchase
multiple products within a single order.

=========================================================*/