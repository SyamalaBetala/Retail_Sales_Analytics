USE Retail_Sales_Analytics;
GO

CREATE TABLE Category_Translation
(
    product_category_name VARCHAR(100) NOT NULL PRIMARY KEY,

    product_category_name_english VARCHAR(100) NOT NULL
);
GO

USE Retail_Sales_Analytics;
GO

SELECT * 
FROM Category_Translation;