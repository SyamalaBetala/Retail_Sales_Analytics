USE Retail_Sales_Analytics;
GO

/*=========================================================
                LOAD PRODUCTS
=========================================================*/

-- Step 1: Check for product categories that do not exist
-- in the Category_Translation table.

SELECT DISTINCT
    p.product_category_name
FROM Products_Raw p
LEFT JOIN Category_Translation c
ON p.product_category_name = c.product_category_name
WHERE p.product_category_name IS NOT NULL
AND c.product_category_name IS NULL;
GO

-- Step 2: Check how many products belong to the missing categories.

SELECT
    product_category_name,
    COUNT(*) AS Total_Products
FROM Products_Raw
WHERE product_category_name IN
(
    'pc_gamer',
    'portateis_cozinha_e_preparadores_de_alimentos'
)
GROUP BY product_category_name;
GO

--From this, we concluded:
--3 + 10 = 13 products reference categories that are missing from the lookup table.

-- Step 3: Add the missing lookup values.

INSERT INTO Category_Translation
(
    product_category_name,
    product_category_name_english
)
VALUES
(
    'pc_gamer',
    'pc_gamer'
),
(
    'portateis_cozinha_e_preparadores_de_alimentos',
    'portable_kitchen_and_food_preparers'
);
GO

-- Step 4: Load Products.

INSERT INTO Products
(
    product_id,
    product_category_name,
    product_name_length,
    product_description_length,
    product_photos_qty,
    product_weight_g,
    product_length_cm,
    product_height_cm,
    product_width_cm
)
SELECT
    product_id,
    product_category_name,
    product_name_length,
    product_description_length,
    product_photos_qty,
    product_weight_g,
    product_length_cm,
    product_height_cm,
    product_width_cm
FROM Products_Raw;
GO

-- Step 5: Verify the load.

SELECT COUNT(*) AS Total_Products
FROM Products;
GO

SELECT *
FROM Products;

/*
=========================================================
                    OBSERVATIONS
=========================================================

1. During ETL, the Products table did not load due to
   a foreign key constraint violation.

2. Investigation showed that two product categories
   ('pc_gamer' and
   'portateis_cozinha_e_preparadores_de_alimentos')
   existed in Products_Raw but were missing from both
   Category_Translation_Raw and Category_Translation.

3. A total of 13 products referenced these missing categories:
      - pc_gamer : 3 products
      - portateis_cozinha_e_preparadores_de_alimentos : 10 products

4. Since the lookup dataset itself was incomplete, the two
   missing category records were manually added to the
   Category_Translation table.

5. After adding the missing lookup values, the Products table
   was successfully loaded without violating the foreign key
   constraint.

Cleaning Decision:
The issue was caused by an incomplete lookup dataset rather
than incorrect product data. Adding the missing lookup values
maintained referential integrity while preserving all valid
product records.
*/