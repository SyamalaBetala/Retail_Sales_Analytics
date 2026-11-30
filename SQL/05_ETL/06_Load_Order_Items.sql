USE Retail_Sales_Analytics;
GO

/*=========================================================
                LOAD ORDER ITEMS
=========================================================*/

INSERT INTO Order_Items
(
    order_id,
    order_item_id,
    product_id,
    seller_id,
    shipping_limit_date,
    price,
    freight_value
)
SELECT
    order_id,
    order_item_id,
    product_id,
    seller_id,
    shipping_limit_date,
    price,
    freight_value
FROM Order_Items_Raw;
GO

SELECT COUNT(*) AS Total_Order_Items
FROM Order_Items;
GO

SELECT *
FROM Order_Items;
