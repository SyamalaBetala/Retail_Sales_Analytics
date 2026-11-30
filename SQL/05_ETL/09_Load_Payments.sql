USE Retail_Sales_Analytics;
GO

/*=========================================================
                    LOAD PAYMENTS
=========================================================*/

/*
INSERT INTO Payments
(
    order_id,
    payment_sequential,
    payment_type,
    payment_installments,
    payment_value
)
SELECT
    order_id,
    payment_sequential,
    payment_type,
    payment_installments,
    payment_value
FROM Payments_Raw;
*/

GO

/*=========================================================
                    VALIDATION
=========================================================*/

SELECT COUNT(*) AS Total_Payments
FROM Payments;

/*=========================================================
                    OBSERVATIONS
=========================================================

1. Successfully loaded 103,886 payment records into the Payments table.

2. The composite primary key (order_id, payment_sequential)
   ensures that duplicate payment records cannot be inserted.

3. While testing, re-running the INSERT statement produced a
   PRIMARY KEY violation because the records had already been
   loaded. This confirmed that the primary key constraint is
   enforcing data integrity correctly.

=========================================================*/