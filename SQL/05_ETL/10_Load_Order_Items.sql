USE Retail_Sales_Analytics;
GO

/*=========================================================
                LOAD ORDER ITEMS
=========================================================*/

-- Validate foreign key references before loading

SELECT COUNT(*) AS Missing_Orders
FROM Order_Items_Raw oi
LEFT JOIN Orders o
ON oi.order_id = o.order_id
WHERE o.order_id IS NULL;


SELECT COUNT(*) AS Missing_Products
FROM Order_Items_Raw oi
LEFT JOIN Products p
ON oi.product_id = p.product_id
WHERE p.product_id IS NULL;


SELECT COUNT(*) AS Missing_Sellers
FROM Order_Items_Raw oi
LEFT JOIN Sellers s
ON oi.seller_id = s.seller_id
WHERE s.seller_id IS NULL;


/*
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
*/


--VALIDATION


SELECT COUNT(*) AS Total_Order_Items
FROM Order_Items;
GO

/*=========================================================
                    OBSERVATIONS
=========================================================

1. Before loading, foreign key validation was performed.

      Missing Orders   : 0
      Missing Products : 0
      Missing Sellers  : 0

2. Successfully loaded 112,650 order item records into the
   Order_Items table.

3. The composite primary key (order_id, order_item_id)
   uniquely identifies each order item.

4. During ETL testing, re-running the INSERT statement
   produced a PRIMARY KEY violation because the records
   had already been loaded. This confirmed that the
   primary key constraint correctly prevents duplicate
   order item records.

ETL Result:
All order items were loaded successfully while maintaining
referential integrity with Orders, Products, and Sellers.
=========================================================*/