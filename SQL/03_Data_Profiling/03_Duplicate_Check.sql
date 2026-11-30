USE Retail_Sales_Analytics;
GO

-- =================================================
--              DUPLICATE CHECK
-- =================================================

-- 1. Duplicate Customer IDs
-- customer_id should be unique in Customers_Raw

SELECT
    customer_id,
    COUNT(*) AS Duplicate_Count
FROM Customers_Raw
GROUP BY customer_id
HAVING COUNT(*) > 1;


-- 2. Duplicate Order IDs
-- order_id should be unique in Orders_Raw

SELECT
    order_id,
    COUNT(*) AS Duplicate_Count
FROM Orders_Raw
GROUP BY order_id
HAVING COUNT(*) > 1;


-- 3. Duplicate Product IDs
-- product_id should be unique in Products_Raw

SELECT
    product_id,
    COUNT(*) AS Duplicate_Count
FROM Products_Raw
GROUP BY product_id
HAVING COUNT(*) > 1;


-- 4. Duplicate Seller IDs
-- seller_id should be unique in Sellers_Raw

SELECT
    seller_id,
    COUNT(*) AS Duplicate_Count
FROM Sellers_Raw
GROUP BY seller_id
HAVING COUNT(*) > 1;


-- 5. Duplicate Review IDs
-- review_id should be unique in Order_Reviews_Raw

SELECT
    review_id,
    COUNT(*) AS Duplicate_Count
FROM Order_Reviews_Raw
GROUP BY review_id
HAVING COUNT(*) > 1;
/*
Observation:

791 review_ids appear more than once.

Investigation showed that the same review_id can be linked
to different order_ids in the Olist dataset.

Therefore, review_id alone is not unique and cannot be used
as the primary key.

The Order_Reviews table uses the composite primary key:
(review_id, order_id).
*/

-- Verify uniqueness using the correct composite key

SELECT
    review_id,
    order_id,
    COUNT(*) AS Duplicate_Count
FROM Order_Reviews_Raw
GROUP BY
    review_id,
    order_id
HAVING COUNT(*) > 1;
--This proves the composite key is unique.


-- 6. Duplicate Payment Records
-- order_id alone is NOT unique because
-- one order can have multiple payments.
-- Therefore, check the combination of
-- order_id + payment_sequential.

SELECT
    order_id,
    payment_sequential,
    COUNT(*) AS Duplicate_Count
FROM Payments_Raw
GROUP BY
    order_id,
    payment_sequential
HAVING COUNT(*) > 1;


-- 7. Duplicate Order Items
-- order_id alone is NOT unique because
-- one order can contain multiple items.
-- Therefore, check order_id + order_item_id.

SELECT
    order_id,
    order_item_id,
    COUNT(*) AS Duplicate_Count
FROM Order_Items_Raw
GROUP BY
    order_id,
    order_item_id
HAVING COUNT(*) > 1;


-- 8. Duplicate Category Names
-- product_category_name should be unique
-- in the translation table.

SELECT
    product_category_name,
    COUNT(*) AS Duplicate_Count
FROM Category_Translation_Raw
GROUP BY product_category_name
HAVING COUNT(*) > 1;