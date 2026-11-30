USE Retail_Sales_Analytics;
GO

CREATE TABLE Products
(
    product_id VARCHAR(32) NOT NULL PRIMARY KEY,

    product_category_name VARCHAR(100) NULL,

    product_name_length INT NULL,

    product_description_length INT NULL,

    product_photos_qty INT NULL,

    product_weight_g INT NULL,

    product_length_cm INT NULL,

    product_height_cm INT NULL,

    product_width_cm INT NULL
);
GO


USE Retail_Sales_Analytics;
GO

SELECT * 
FROM Products;