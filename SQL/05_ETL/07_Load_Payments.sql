USE Retail_Sales_Analytics;
GO

/*=========================================================
                LOAD PAYMENTS
=========================================================*/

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
GO

SELECT COUNT(*) AS Total_Payments
FROM Payments;
GO

SELECT *
FROM Payments;