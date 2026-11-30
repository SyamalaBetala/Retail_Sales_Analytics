USE Retail_Sales_Analytics;
GO

/*=========================================================
                OUTLIER CLEANING
=========================================================*/

-- Highest Payment Values

SELECT TOP 20
    order_id,
    payment_value
FROM Payments_Raw
ORDER BY payment_value DESC;

-- Highest Freight Charges

SELECT TOP 20
    order_id,
    freight_value
FROM Order_Items_Raw
ORDER BY freight_value DESC;

-- Most Expensive Products Sold

SELECT TOP 20
    product_id,
    price
FROM Order_Items_Raw
ORDER BY price DESC;

-- Heaviest Products

SELECT TOP 20
    product_id,
    product_weight_g
FROM Products_Raw
ORDER BY product_weight_g DESC;

/*
=========================================================
                    OBSERVATIONS
=========================================================

1. Payment Values
   - High payment values were identified.
   - These may represent expensive customer purchases rather
     than incorrect data.

2. Freight Charges
   - Some orders have unusually high freight charges.
   - These could be due to large, heavy, or long-distance
     shipments.

3. Product Prices
   - The dataset contains high-priced products.
   - No evidence suggests these values are invalid.

4. Product Weights
   - Heavy products were identified.
   - These are likely legitimate products from categories such
     as furniture or appliances.

Cleaning Decision:
No outlier records were modified or removed because there is no
business rule indicating that these values are invalid. The
identified outliers are considered legitimate observations and
will be retained for further analysis.
*/