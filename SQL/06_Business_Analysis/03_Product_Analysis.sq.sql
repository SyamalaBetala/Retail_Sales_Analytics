USE Retail_Sales_Analytics;
GO

/*=========================================================
                PRODUCT ANALYSIS
=========================================================*/


-- 1. Total Products

SELECT
    COUNT(*) AS Total_Products
FROM Products;


-- 2. Unique Product Categories

SELECT
    COUNT(DISTINCT product_category_name) AS Unique_Categories
FROM Products;


-- 3. Top 10 Product Categories

SELECT TOP (10)
    ct.product_category_name_english AS Category,
    COUNT(*) AS Total_Products
FROM Products p
INNER JOIN Category_Translation ct
    ON p.product_category_name = ct.product_category_name
GROUP BY ct.product_category_name_english
ORDER BY Total_Products DESC;


-- 4. Products Without Category

SELECT
    COUNT(*) AS Products_Without_Category
FROM Products
WHERE product_category_name IS NULL;


-- 5. Average Product Weight

SELECT
    AVG(product_weight_g) AS Avg_Product_Weight_g
FROM Products;


-- 6. Lightest and Heaviest Products

SELECT
    MIN(product_weight_g) AS Minimum_Weight_g,
    MAX(product_weight_g) AS Maximum_Weight_g
FROM Products;


-- 7. Average Product Dimensions

SELECT
    AVG(product_length_cm) AS Avg_Length_cm,
    AVG(product_height_cm) AS Avg_Height_cm,
    AVG(product_width_cm) AS Avg_Width_cm
FROM Products;


-- 8. Category Ranking

SELECT
    ct.product_category_name_english AS Category,
    COUNT(*) AS Total_Products,
    RANK() OVER
    (
        ORDER BY COUNT(*) DESC
    ) AS Category_Rank
FROM Products p
INNER JOIN Category_Translation ct
    ON p.product_category_name = ct.product_category_name
GROUP BY ct.product_category_name_english
ORDER BY Category_Rank;


-- 9. Dense Ranking

SELECT
    ct.product_category_name_english AS Category,
    COUNT(*) AS Total_Products,
    DENSE_RANK() OVER
    (
        ORDER BY COUNT(*) DESC
    ) AS Dense_Category_Rank
FROM Products p
INNER JOIN Category_Translation ct
    ON p.product_category_name = ct.product_category_name
GROUP BY ct.product_category_name_english
ORDER BY Dense_Category_Rank;

/*=========================================================
                    OBSERVATIONS
===========================================================

1. The Products table contains 32,951 products across
   73 distinct product categories.

2. A total of 610 products have missing category
   information (NULL), indicating incomplete product
   classification.

3. Bed, Bath & Table is the largest product category
   with 3,029 products, followed by Sports & Leisure
   (2,867) and Furniture Decor (2,657).

4. The average product weight is approximately
   2,276 grams (2.28 kg).

5. Product weights vary significantly, ranging from
   0 grams to 40,425 grams, indicating a wide variety
   of products from lightweight to heavy items.

6. The average product dimensions are:
      • Length : 30 cm
      • Height : 16 cm
      • Width  : 23 cm

7. RANK() and DENSE_RANK() produce different rankings
   because several categories have the same number of
   products (ties). RANK() skips positions after ties,
   whereas DENSE_RANK() assigns consecutive ranks.

Business Insight:
The product catalog is highly diversified, but a few
categories such as Bed Bath Table, Sports Leisure,
Furniture Decor and Health Beauty dominate the inventory.
Products with missing categories should be reviewed to
improve catalog quality and reporting accuracy.

==============================================================*/