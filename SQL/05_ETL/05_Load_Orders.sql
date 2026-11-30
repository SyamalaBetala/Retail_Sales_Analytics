USE Retail_Sales_Analytics;
GO

/*=========================================================
                    LOAD ORDERS
=========================================================*/

INSERT INTO Orders
(
    order_id,
    customer_id,
    order_status,
    order_purchase_timestamp,
    order_approved_at,
    order_delivered_carrier_date,
    order_delivered_customer_date,
    order_estimated_delivery_date
)
SELECT
    order_id,
    customer_id,
    order_status,
    order_purchase_timestamp,
    order_approved_at,
    order_delivered_carrier_date,
    order_delivered_customer_date,
    order_estimated_delivery_date
FROM Orders_Raw;
GO

SELECT COUNT(*) AS Total_Orders
FROM Orders;
GO

SELECT *
FROM Orders;