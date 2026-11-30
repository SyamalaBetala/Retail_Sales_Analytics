USE Retail_Sales_Analytics;
GO

/*=========================================================
            INVALID VALUES CLEANING
=========================================================*/

-- Check for invalid order status values

SELECT DISTINCT
    order_status
FROM Orders_Raw
ORDER BY order_status;

-- Check for Payment Types
SELECT DISTINCT
    payment_type
FROM Payments_Raw
ORDER BY payment_type;

--Check Review Scores

SELECT DISTINCT
    review_score
FROM Order_Reviews_Raw
ORDER BY review_score;

--Check Customer States

SELECT DISTINCT
    customer_state
FROM Customers_Raw
ORDER BY customer_state;

/*
=========================================================
                    OBSERVATIONS
=========================================================

1. Order Status
   - All order statuses are valid.
   - No cleaning required.

2. Payment Type
   - All payment types are valid.
   - No cleaning required.

3. Review Score
   - Review scores fall within the expected range (1–5).
   - No cleaning required.

4. Customer State
   - State values are valid and consistent.
   - No cleaning required.

Cleaning Decision:
No invalid categorical values were identified in the dataset.
Therefore, no updates or deletions are required for this stage.
*/