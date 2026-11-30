USE Retail_Sales_Analytics;
GO

/*=========================================================
                PAYMENT ANALYSIS
=========================================================*/

--=========================================================
-- 1. Total Revenue
--=========================================================

SELECT
    ROUND(SUM(payment_value), 2) AS Total_Revenue
FROM Payments;


--=========================================================
-- 2. Average Payment Value
--=========================================================

SELECT
    ROUND(AVG(payment_value), 2) AS Average_Payment_Value
FROM Payments;


--=========================================================
-- 3. Highest and Lowest Payment
--=========================================================

SELECT
    MAX(payment_value) AS Highest_Payment,
    MIN(payment_value) AS Lowest_Payment
FROM Payments;


--=========================================================
-- 4. Payment Methods Usage
--=========================================================

SELECT
    payment_type,
    COUNT(*) AS Total_Payments
FROM Payments
GROUP BY payment_type
ORDER BY Total_Payments DESC;


--=========================================================
-- 5. Revenue by Payment Method
--=========================================================

SELECT
    payment_type,
    ROUND(SUM(payment_value),2) AS Total_Revenue
FROM Payments
GROUP BY payment_type
ORDER BY Total_Revenue DESC;


--=========================================================
-- 6. Average Payment by Payment Method
--=========================================================

SELECT
    payment_type,
    ROUND(AVG(payment_value),2) AS Average_Payment
FROM Payments
GROUP BY payment_type
ORDER BY Average_Payment DESC;


--=========================================================
-- 7. Installment Distribution
--=========================================================

SELECT
    payment_installments,
    COUNT(*) AS Total_Payments
FROM Payments
GROUP BY payment_installments
ORDER BY payment_installments;


--=========================================================
-- 8. Revenue by Installments
--=========================================================

SELECT
    payment_installments,
    ROUND(SUM(payment_value),2) AS Total_Revenue
FROM Payments
GROUP BY payment_installments
ORDER BY payment_installments;


--=========================================================
-- 9. Payment Method Contribution (%)
--=========================================================

SELECT
    payment_type,
    ROUND(SUM(payment_value),2) AS Revenue,
    ROUND(
        SUM(payment_value) * 100.0 /
        (SELECT SUM(payment_value) FROM Payments),
        2
    ) AS Revenue_Percentage
FROM Payments
GROUP BY payment_type
ORDER BY Revenue DESC;


--=========================================================
-- 10. Payment Method Ranking
--=========================================================

SELECT
    payment_type,
    ROUND(SUM(payment_value),2) AS Revenue,

    RANK() OVER
    (
        ORDER BY SUM(payment_value) DESC
    ) AS Revenue_Rank
FROM Payments
GROUP BY payment_type
ORDER BY Revenue_Rank;


--=========================================================
-- 11. Dense Ranking
--=========================================================

SELECT
    payment_type,
    ROUND(SUM(payment_value),2) AS Revenue,

    DENSE_RANK() OVER
    (
        ORDER BY SUM(payment_value) DESC
    ) AS Dense_Revenue_Rank
FROM Payments
GROUP BY payment_type
ORDER BY Dense_Revenue_Rank;




/*=========================================================
                    OBSERVATIONS
===========================================================

1. The business generated a total revenue of
   16,008,872.12 across all payment transactions.

2. The average payment value is 154.10, while payment
   values range from 0.00 to 13,664.08.

3. Credit Card is the most preferred payment method,
   accounting for 76,795 transactions.

4. Credit Card contributes approximately 78.34% of the
   total revenue, making it the dominant payment method.

5. Boleto is the second most frequently used payment
   method, contributing 17.92% of the total revenue.

6. Voucher and Debit Card together contribute less than
   4% of the total revenue, indicating limited customer
   preference for these payment methods.

7. Most customers prefer paying in a single installment
   (52,546 transactions), followed by two and three
   installments.

8. Although one installment is the most common payment
   option, higher installment plans also contribute a
   significant share of the total revenue.

9. RANK() and DENSE_RANK() produce identical rankings
   because each payment method has a unique revenue value.

Business Insight:
Customers strongly prefer Credit Card payments, both in
usage and revenue contribution. Offering attractive credit
card promotions and installment options could further
increase sales and customer convenience.

==================================================*/