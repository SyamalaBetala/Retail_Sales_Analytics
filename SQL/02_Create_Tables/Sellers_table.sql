USE Retail_Sales_Analytics;
GO

CREATE TABLE Sellers
(
    seller_id VARCHAR(32) NOT NULL PRIMARY KEY,

    seller_zip_code_prefix VARCHAR(5) NOT NULL,

    seller_city VARCHAR(100) NOT NULL,

    seller_state CHAR(2) NOT NULL
);
GO

USE Retail_Sales_Analytics;
GO

SELECT * 
FROM Sellers;