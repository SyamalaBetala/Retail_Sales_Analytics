Use Retail_Sales_Analytics;
GO

--=================================================
--         DATA DISTRIBUITON
--=================================================

--Distribution of Order Status

SELECT
    order_status,
    COUNT(*) AS Total_Orders
FROM Orders_Raw
GROUP BY order_status
ORDER BY Total_Orders DESC;

--Distribution of Review Scores

SELECT
    review_score,
    COUNT(*) AS Total_Reviews
FROM Order_Reviews_Raw
GROUP BY review_score
ORDER BY review_score;

--Distribution of Payment Types

SELECT
    payment_type,
    COUNT(*) AS Total_Payments
FROM Payments_Raw
GROUP BY payment_type
ORDER BY Total_Payments DESC;

--Distribution of Product Categories

SELECT
    product_category_name_english,
    COUNT(*) AS Total_Categories
FROM Category_Translation_Raw
GROUP BY product_category_name_english
ORDER BY Total_Categories DESC;

/*
=========================================================
                    OBSERVATIONS
=========================================================

1. Order Status Distribution
   - The majority of orders are in the 'delivered' status,
     indicating that most orders were successfully completed.
   - Other statuses such as shipped, canceled, unavailable,
     processing, approved, invoiced, and created occur less
     frequently.

2. Review Score Distribution
   - Review scores are distributed between 1 and 5.
   - Higher ratings generally occur more frequently, indicating
     that most customers were satisfied with their purchases.

3. Payment Type Distribution
   - Customers use multiple payment methods.
   - Credit card is the most frequently used payment method,
     followed by boleto, voucher, debit card, and not_defined.

4. Product Category Distribution
   - The dataset contains multiple unique product categories.
   - Category names are available in English through the
     translation table, which will be useful for analysis and
     reporting.

Overall Observation:
The dataset shows a good distribution across orders, reviews,
payments, and product categories. No abnormal or unexpected
categorical values were observed during the distribution analysis.
This confirms that the dataset is suitable for the next phase,
which is Outlier Detection and Data Cleaning.
*/