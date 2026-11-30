USE Retail_Sales_Analytics;
GO

/*=========================================================
        DATE INCONSISTENCY CLEANING
=========================================================*/

-- Carrier date before approval date

SELECT TOP 20
    order_id,
    order_purchase_timestamp,
    order_approved_at,
    order_delivered_carrier_date,
    DATEDIFF(HOUR,
             order_delivered_carrier_date,
             order_approved_at) AS Hours_Difference
FROM Orders_Raw
WHERE order_delivered_carrier_date < order_approved_at
ORDER BY Hours_Difference DESC;

--Customer Delivery Before Carrier Date

SELECT TOP 20
    order_id,
    order_delivered_carrier_date,
    order_delivered_customer_date,
    DATEDIFF(DAY,
             order_delivered_customer_date,
             order_delivered_carrier_date) AS Days_Difference
FROM Orders_Raw
WHERE order_delivered_customer_date < order_delivered_carrier_date
ORDER BY Days_Difference DESC;

/*
=========================================================
                    OBSERVATIONS
=========================================================

1. Carrier Date Before Approval Date
   - Identified 1,359 records where the carrier date is earlier
     than the approval date.
   - The maximum time difference observed was 220 hours
     (approximately 9 days).
   - This is likely due to timestamp synchronization delays,
     data entry issues, or system logging inconsistencies.
   - Since the correct timestamps cannot be determined, these
     records will be retained and documented rather than modified.

2. Customer Delivery Before Carrier Date
   - Identified 23 records where the customer delivery date is
     earlier than the carrier date.
   - The maximum difference observed was 2 days.
   - These records represent genuine date inconsistencies.
   - Due to the lack of reliable information to correct the dates,
     these records will be retained and documented.

Cleaning Decision:
No records were updated or deleted because the original values
cannot be verified. The inconsistencies have been identified,
documented, and will be acknowledged as data quality issues in
the final project documentation.
*/