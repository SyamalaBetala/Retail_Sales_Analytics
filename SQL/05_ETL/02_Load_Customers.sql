USE Retail_Sales_Analytics;
GO

/*=========================================================
                LOAD CUSTOMERS
=========================================================*/

INSERT INTO Customers
(
    customer_id,
    customer_unique_id,
    customer_zip_code_prefix,
    customer_city,
    customer_state
)
SELECT
    customer_id,
    customer_unique_id,
    customer_zip_code_prefix,
    customer_city,
    customer_state
FROM Customers_Raw;
GO

SELECT * 
FROM Customers;

SELECT COUNT(*) AS Total_Customers
FROM Customers;