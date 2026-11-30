USE Retail_Sales_Analytics;
GO

/*=========================================================
1. Customers Spending Above Average
(Correlated Subquery)
=========================================================*/

WITH CustomerRevenue AS
(
    SELECT
        o.customer_id,
        SUM(p.payment_value) AS Revenue
    FROM Orders_Raw o
    JOIN Payments_Raw p
        ON o.order_id = p.order_id
    GROUP BY o.customer_id
)

SELECT
    customer_id,
    Revenue
FROM CustomerRevenue c1
WHERE Revenue >
(
    SELECT AVG(Revenue)
    FROM CustomerRevenue c2
);

/*=========================================================
2. Customers Who Gave Reviews
=========================================================*/

SELECT DISTINCT
    o.customer_id
FROM Orders_Raw o
WHERE EXISTS
(
    SELECT 1
    FROM Order_Reviews_Raw r
    WHERE r.order_id = o.order_id
);

/*=========================================================
3. Customers Who Never Gave Reviews
=========================================================*/

SELECT DISTINCT
    o.customer_id
FROM Orders_Raw o
WHERE NOT EXISTS
(
    SELECT 1
    FROM Order_Reviews_Raw r
    WHERE r.order_id = o.order_id
);


/*=========================================================
4. Customer Segmentation using CASE
=========================================================*/

WITH CustomerRevenue AS
(
    SELECT
        o.customer_id,
        SUM(p.payment_value) AS Revenue
    FROM Orders_Raw o
    JOIN Payments_Raw p
        ON o.order_id = p.order_id
    GROUP BY o.customer_id
)

SELECT
    customer_id,
    Revenue,

    CASE
        WHEN Revenue >= 5000 THEN 'VIP'
        WHEN Revenue >= 2000 THEN 'Premium'
        WHEN Revenue >= 1000 THEN 'Regular'
        ELSE 'Low Value'
    END AS Customer_Type

FROM CustomerRevenue
ORDER BY Revenue DESC;


/*=========================================================
5. Customer Segment Distribution
=========================================================*/

WITH CustomerRevenue AS
(
    SELECT
        o.customer_id,
        SUM(p.payment_value) AS Revenue
    FROM Orders_Raw o
    JOIN Payments_Raw p
        ON o.order_id = p.order_id
    GROUP BY o.customer_id
)

SELECT

    CASE
        WHEN Revenue >= 5000 THEN 'VIP'
        WHEN Revenue >= 2000 THEN 'Premium'
        WHEN Revenue >= 1000 THEN 'Regular'
        ELSE 'Low Value'
    END AS Customer_Type,

    COUNT(*) AS Customers

FROM CustomerRevenue

GROUP BY

CASE
        WHEN Revenue >= 5000 THEN 'VIP'
        WHEN Revenue >= 2000 THEN 'Premium'
        WHEN Revenue >= 1000 THEN 'Regular'
        ELSE 'Low Value'
END

ORDER BY Customers DESC;


/*=========================================================
6. Highest Revenue Product in Each Category
=========================================================*/

WITH ProductRevenue AS
(
SELECT

    pr.product_category_name,
    oi.product_id,

    SUM(oi.price) AS Revenue

FROM Order_Items_Raw oi

JOIN Products_Raw pr
ON oi.product_id=pr.product_id

GROUP BY
pr.product_category_name,
oi.product_id
)

SELECT *

FROM
(
SELECT *,

ROW_NUMBER() OVER
(
PARTITION BY product_category_name
ORDER BY Revenue DESC
) AS rn

FROM ProductRevenue

)x

WHERE rn=1;


/*=========================================================
7.Customers Who Spent More Than Their State's Average Revenue
=========================================================*/

WITH CustomerRevenue AS
(
    SELECT
        c.customer_state,
        o.customer_id,
        SUM(p.payment_value) AS Revenue
    FROM Customers_Raw c
    JOIN Orders_Raw o
        ON c.customer_id = o.customer_id
    JOIN Payments_Raw p
        ON o.order_id = p.order_id
    GROUP BY c.customer_state, o.customer_id
),
StateAverage AS
(
    SELECT
        customer_state,
        AVG(Revenue) AS Avg_State_Revenue
    FROM CustomerRevenue
    GROUP BY customer_state
)

SELECT
    cr.customer_state,
    cr.customer_id,
    cr.Revenue,
    sa.Avg_State_Revenue
FROM CustomerRevenue cr
JOIN StateAverage sa
    ON cr.customer_state = sa.customer_state
WHERE cr.Revenue > sa.Avg_State_Revenue
ORDER BY cr.customer_state, cr.Revenue DESC;


/*=========================================================
OBSERVATION:
This identifies customers whose total spending exceeds the average customer spending within their respective states. 
Such customers represent high-value regional customers and can be targeted for loyalty programs, premium memberships, 
and personalized marketing campaigns. Comparing customers within the same state 
provides a more meaningful benchmark than comparing all customers across the entire country.

=========================================================*/



/*=========================================================
8. Highest Order handled by Each Seller
=========================================================*/

WITH SellerOrders AS
(
SELECT

seller_id,
order_id,

SUM(price) AS OrderValue

FROM Order_Items_Raw

GROUP BY

seller_id,
order_id
)

SELECT *

FROM
(
SELECT *,

ROW_NUMBER() OVER
(
PARTITION BY seller_id
ORDER BY OrderValue DESC
) rn

FROM SellerOrders

)x

WHERE rn=1;


/*=========================================================
OBSERVATIONS:

1.
--These customers spent more than the average customer revenue.
--Highest customer spent ₹1,218.34 in this subset.
--Average revenue acts as a benchmark to identify high-value customers.
--Useful for loyalty programs and targeted marketing.

2.
--The query returned customers who placed multiple orders.
--Indicates repeat customers, which are valuable because acquiring new customers costs more than retaining existing ones.
--These customers can be targeted with loyalty rewards.

3.
--These are one-time buyers.
--They represent customers who never returned after their first purchase.
--This information helps marketing teams design retention campaigns.
4.
VIP → Revenue > ₹5000
Premium → ₹3000–5000
Regular → ₹1000–3000
Low Value → Below ₹1000

Business Insight:

Only a handful of customers generate a large portion of revenue, while the majority contribute relatively small amounts.

5.
Out of almost 99,500 customers:

98.7% are Low Value customers.
Only 6 customers fall into the VIP category.
Premium customers are extremely rare.

Business Insight:

Revenue is highly concentrated among a very small group of customers.

This resembles the Pareto Principle (80/20 Rule) where a tiny percentage of customers contributes disproportionately to revenue.

6.
--Helps inventory planning.
--Identifies hero products.
--Useful for promotions.
--Helps suppliers understand best-selling items.

8.
--Luxury customer analysis
--Personalized recommendations
--Cross-selling premium products


=========================================================*/



