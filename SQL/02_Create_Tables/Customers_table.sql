USE Retail_Sales_Analytics;
GO

CREATE TABLE Customers
(
    customer_id VARCHAR(32) NOT NULL PRIMARY KEY,
    customer_unique_id VARCHAR(32) NOT NULL,
    customer_zip_code_prefix VARCHAR(5) NOT NULL,
    customer_city VARCHAR(100) NOT NULL,
    customer_state CHAR(2) NOT NULL
);
GO

USE Retail_Sales_Analytics;
GO

SELECT * 
FROM Customers;