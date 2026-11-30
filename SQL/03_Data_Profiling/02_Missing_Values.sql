USE Retail_Sales_Analytics;
GO

/*====================================================
    MISSING VALUES CHECK
====================================================*/

/* Customers_Raw */

SELECT
    SUM(CASE WHEN customer_id IS NULL THEN 1 ELSE 0 END) AS Missing_Customer_ID,
    SUM(CASE WHEN customer_unique_id IS NULL THEN 1 ELSE 0 END) AS Missing_Customer_Unique_ID,
    SUM(CASE WHEN customer_zip_code_prefix IS NULL THEN 1 ELSE 0 END) AS Missing_Zip_Code,
    SUM(CASE WHEN customer_city IS NULL THEN 1 ELSE 0 END) AS Missing_City,
    SUM(CASE WHEN customer_state IS NULL THEN 1 ELSE 0 END) AS Missing_State
FROM Customers_Raw;

/*
Observation:
No missing values found.
*/

/* Orders_Raw */

SELECT
    SUM(CASE WHEN order_id IS NULL THEN 1 ELSE 0 END) AS Missing_Order_ID,
    SUM(CASE WHEN customer_id IS NULL THEN 1 ELSE 0 END) AS Missing_Customer_ID,
    SUM(CASE WHEN order_status IS NULL THEN 1 ELSE 0 END) AS Missing_Order_Status,
    SUM(CASE WHEN order_purchase_timestamp IS NULL THEN 1 ELSE 0 END) AS Missing_Order_Purchase_Timestamp,
    SUM(CASE WHEN order_approved_at IS NULL THEN 1 ELSE 0 END) AS Missing_Order_Approved_At,
    SUM(CASE WHEN order_delivered_carrier_date IS NULL THEN 1 ELSE 0 END) AS Missing_Order_Delivered_Carrier_Date,
    SUM(CASE WHEN order_delivered_customer_date IS NULL THEN 1 ELSE 0 END) AS Missing_Order_Delivered_Customer_Date,
    SUM(CASE WHEN order_estimated_delivery_date IS NULL THEN 1 ELSE 0 END) AS Missing_Order_Estimated_Delivery_Date
FROM Orders_Raw;

/*
Observation:
- order_approved_at: 160 NULLs
- order_delivered_carrier_date: 1783 NULLs
- order_delivered_customer_date: 2965 NULLs

These NULL values represent valid business scenarios
(e.g., cancelled or undelivered orders), not data quality issues.
*/