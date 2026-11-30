Use Retail_Sales_Analytics;
GO


-- =================================================
--          DATE CONSISTENCY CHECK
-- =================================================


-- Orders approved before they were purchased

SELECT 
    order_id,
    order_purchase_timestamp,
    order_approved_at
FROM Orders_Raw
WHERE order_approved_at IS NOT NULL
AND order_approved_at < order_purchase_timestamp;

-- Carrier date earlier than approval date

SELECT *
FROM Orders_Raw
WHERE order_delivered_carrier_date IS NOT NULL
AND order_approved_at IS NOT NULL
AND order_delivered_carrier_date < order_approved_at;

-- Customer received order before carrier picked it up

SELECT *
FROM Orders_Raw
WHERE order_delivered_customer_date IS NOT NULL
AND order_delivered_carrier_date IS NOT NULL
AND order_delivered_customer_date < order_delivered_carrier_date;

-- Estimated delivery before purchase date

SELECT *
FROM Orders_Raw
WHERE order_estimated_delivery_date < order_purchase_timestamp;

-- Delivered before purchase

SELECT *
FROM Orders_Raw
WHERE order_delivered_customer_date IS NOT NULL
AND order_delivered_customer_date < order_purchase_timestamp;

SELECT COUNT(*) AS Invalid_Carrier_Before_Approval
FROM Orders_Raw
WHERE order_delivered_carrier_date IS NOT NULL
AND order_approved_at IS NOT NULL
AND order_delivered_carrier_date < order_approved_at;

SELECT COUNT(*) AS Invalid_Delivery_Before_Carrier
FROM Orders_Raw
WHERE order_delivered_customer_date IS NOT NULL
AND order_delivered_carrier_date IS NOT NULL
AND order_delivered_customer_date < order_delivered_carrier_date;




/*
=========================================================
OBSERVATIONS
=========================================================

1. No records were found where the approval date was earlier
   than the purchase date.

2. Found 1,359 records where the carrier pickup date was
   earlier than the approval date. These are likely caused by
   timestamp synchronization or data logging issues.

3. Found 23 records where the customer delivery date was
   earlier than the carrier pickup date. These represent
   genuine data inconsistencies and should be reviewed during
   the Data Cleaning phase.

4. No issues were found for estimated delivery date occurring
   before purchase date.

5. No records were found where the customer received the order
   before the purchase date.
*/