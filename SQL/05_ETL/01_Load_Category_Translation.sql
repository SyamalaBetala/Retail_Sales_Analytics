USE Retail_Sales_Analytics;
GO

/*=========================================================
        LOAD CATEGORY TRANSLATION
=========================================================*/

INSERT INTO Category_Translation
(
    product_category_name,
    product_category_name_english
)
SELECT
    product_category_name,
    product_category_name_english
FROM Category_Translation_Raw;
GO

SELECT *
FROM Category_Translation;

SELECT COUNT(*) AS Total_Rows
FROM Category_Translation;