USE Retail_Sales_Analytics;
GO

-- Missing Delivery Date (order_delivered_customer_date)
     
SELECT
    order_status,
    COUNT(*) AS Total_Orders
FROM Orders_Raw
WHERE order_delivered_customer_date IS NULL
GROUP BY order_status
ORDER BY Total_Orders DESC;

--Missing Carrier Date (order_delivered_carrier_date)

SELECT
    order_status,
    COUNT(*) AS Total_Orders
FROM Orders_Raw
WHERE order_delivered_carrier_date IS NULL
GROUP BY order_status
ORDER BY Total_Orders DESC;

 --Missing Approval Date (order_approved_at)

SELECT
    order_status,
    COUNT(*) AS Total_Orders
FROM Orders_Raw
WHERE order_approved_at IS NULL
GROUP BY order_status
ORDER BY Total_Orders DESC;

/*
=========================================================
                    OBSERVATIONS
=========================================================

1. Missing Delivery Date (order_delivered_customer_date)
   - Most missing values belong to orders with statuses:
     shipped, canceled, unavailable, invoiced, processing,
     created, and approved.
   - These missing values are expected because the orders
     were either not yet delivered or were canceled.
   - Only 8 delivered orders have a missing delivery date,
     which should be investigated during data cleaning.

2. Missing Carrier Date (order_delivered_carrier_date)
   - Most missing values belong to unavailable and canceled
     orders, which is expected.
   - However, 2 delivered orders have a missing carrier date,
     indicating possible data quality issues.

3. Missing Approval Date (order_approved_at)
   - Most missing values belong to canceled orders, which is
     reasonable because canceled orders may never have been approved.
   - However, 14 delivered orders have a missing approval date,
     which appears inconsistent and requires further review.

Cleaning Decision:
- Keep NULL values for canceled, unavailable, processing,
  created, approved, and invoiced orders because they are
  consistent with the business process.
- Investigate the small number of delivered orders with
  missing dates before deciding whether to update or remove
  those records.
*/