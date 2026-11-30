USE Retail_Sales_Analytics;
GO

--=================================================
--              OUTLIER DETECTION
--=================================================

--Payment Value Outliers

SELECT
    MIN(payment_value) AS Minimum_Payment,
    MAX(payment_value) AS Maximum_Payment,
    AVG(payment_value) AS Average_Payment,
    STDEV(payment_value) AS Standard_Deviation
FROM Payments_Raw;

--Freight Value Outliers

SELECT
    MIN(freight_value) AS Minimum_Freight,
    MAX(freight_value) AS Maximum_Freight,
    AVG(freight_value) AS Average_Freight,
    STDEV(freight_value) AS Standard_Deviation
FROM Order_Items_Raw;

--Product Weight Outliers

SELECT
    MIN(product_weight_g) AS Minimum_Weight,
    MAX(product_weight_g) AS Maximum_Weight,
    AVG(product_weight_g) AS Average_Weight,
    STDEV(product_weight_g) AS Standard_Deviation
FROM Products_Raw;

--Product Price Outliers

SELECT
    MIN(price) AS Minimum_Price,
    MAX(price) AS Maximum_Price,
    AVG(price) AS Average_Price,
    STDEV(price) AS Standard_Deviation
FROM Order_Items_Raw;

--Orders with Extremely High Payment Values

SELECT TOP 20
    order_id,
    payment_value
FROM Payments_Raw
ORDER BY payment_value DESC;

--Orders with Highest Freight Charges

SELECT TOP 20
    order_id,
    freight_value
FROM Order_Items_Raw
ORDER BY freight_value DESC;

--Most Expensive Products Sold

SELECT TOP 20
    product_id,
    price
FROM Order_Items_Raw
ORDER BY price DESC;

/*
=========================================================
                    OBSERVATIONS
=========================================================

1. Payment values show a wide range, indicating variation in
   customer purchases.

2. Freight charges vary considerably depending on the order
   value, product size, and shipping distance.

3. Product weights range from very light items to heavy
   products, reflecting the diversity of categories.

4. Product prices also show significant variation, with a few
   high-value products appearing among the top records.

5. The highest payment values, freight charges, and product
   prices should be reviewed during the Data Cleaning phase to
   determine whether they are legitimate business transactions
   or potential data anomalies.

Overall Observation:
The dataset contains several extreme values. These are not
necessarily errors; they may represent genuine business cases.
Further investigation is required before deciding whether to
retain or clean these records.
*/

