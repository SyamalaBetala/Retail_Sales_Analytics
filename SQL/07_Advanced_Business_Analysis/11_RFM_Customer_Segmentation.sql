USE Retail_Sales_Analytics;
GO

/*=========================================================
        11. RFM CUSTOMER SEGMENTATION
=========================================================*/

---------------------------------------------------------
-- Query 1
-- Latest Purchase Date
---------------------------------------------------------

SELECT
    MAX(order_purchase_timestamp) AS Latest_Purchase_Date
FROM Orders;

---------------------------------------------------------
-- Query 2
-- Calculate RFM Metrics
---------------------------------------------------------

WITH RFM AS
(
    SELECT
        c.customer_unique_id,

        DATEDIFF(
            DAY,
            MAX(o.order_purchase_timestamp),
            (SELECT MAX(order_purchase_timestamp) FROM Orders)
        ) AS Recency,

        COUNT(DISTINCT o.order_id) AS Frequency,

        ROUND(SUM(p.payment_value),2) AS Monetary

    FROM Customers c

    INNER JOIN Orders o
        ON c.customer_id = o.customer_id

    INNER JOIN Payments p
        ON o.order_id = p.order_id

    GROUP BY
        c.customer_unique_id
)

SELECT *
FROM RFM
ORDER BY Monetary DESC;

---------------------------------------------------------
-- Query 3
-- Assign R, F and M Scores
---------------------------------------------------------

WITH RFM AS
(
    SELECT
        c.customer_unique_id,

        DATEDIFF(
            DAY,
            MAX(o.order_purchase_timestamp),
            (SELECT MAX(order_purchase_timestamp) FROM Orders)
        ) AS Recency,

        COUNT(DISTINCT o.order_id) AS Frequency,

        ROUND(SUM(p.payment_value),2) AS Monetary

    FROM Customers c
    INNER JOIN Orders o
        ON c.customer_id = o.customer_id
    INNER JOIN Payments p
        ON o.order_id = p.order_id
    GROUP BY c.customer_unique_id
),

RFM_Scores AS
(
    SELECT
        customer_unique_id,
        Recency,
        Frequency,
        Monetary,

        NTILE(5) OVER (ORDER BY Recency ASC) AS R_Score,

        NTILE(5) OVER (ORDER BY Frequency DESC) AS F_Score,

        NTILE(5) OVER (ORDER BY Monetary DESC) AS M_Score

    FROM RFM
)

SELECT *
FROM RFM_Scores
ORDER BY
    R_Score,
    F_Score,
    M_Score;

    ---------------------------------------------------------
-- Query 4
-- Create RFM Score
---------------------------------------------------------

WITH RFM AS
(
    SELECT
        c.customer_unique_id,

        DATEDIFF(
            DAY,
            MAX(o.order_purchase_timestamp),
            (SELECT MAX(order_purchase_timestamp) FROM Orders)
        ) AS Recency,

        COUNT(DISTINCT o.order_id) AS Frequency,

        ROUND(SUM(p.payment_value),2) AS Monetary

    FROM Customers c
    INNER JOIN Orders o
        ON c.customer_id = o.customer_id
    INNER JOIN Payments p
        ON o.order_id = p.order_id
    GROUP BY c.customer_unique_id
),

RFM_Scores AS
(
    SELECT
        customer_unique_id,
        Recency,
        Frequency,
        Monetary,

        NTILE(5) OVER (ORDER BY Recency ASC) AS R_Score,
        NTILE(5) OVER (ORDER BY Frequency DESC) AS F_Score,
        NTILE(5) OVER (ORDER BY Monetary DESC) AS M_Score

    FROM RFM
)

SELECT
    customer_unique_id,
    Recency,
    Frequency,
    Monetary,
    R_Score,
    F_Score,
    M_Score,

    CONCAT(R_Score, F_Score, M_Score) AS RFM_Score

FROM RFM_Scores
ORDER BY RFM_Score;

---------------------------------------------------------
-- Query 5
-- Customer Segmentation
---------------------------------------------------------

WITH RFM AS
(
    SELECT
        c.customer_unique_id,

        DATEDIFF(
            DAY,
            MAX(o.order_purchase_timestamp),
            (SELECT MAX(order_purchase_timestamp) FROM Orders)
        ) AS Recency,

        COUNT(DISTINCT o.order_id) AS Frequency,

        ROUND(SUM(p.payment_value),2) AS Monetary

    FROM Customers c
    INNER JOIN Orders o
        ON c.customer_id = o.customer_id
    INNER JOIN Payments p
        ON o.order_id = p.order_id
    GROUP BY c.customer_unique_id
),

RFM_Scores AS
(
    SELECT
        customer_unique_id,
        Recency,
        Frequency,
        Monetary,

        NTILE(5) OVER (ORDER BY Recency ASC) AS R_Score,
        NTILE(5) OVER (ORDER BY Frequency DESC) AS F_Score,
        NTILE(5) OVER (ORDER BY Monetary DESC) AS M_Score

    FROM RFM
)

SELECT

    customer_unique_id,

    Recency,

    Frequency,

    Monetary,

    CONCAT(R_Score,F_Score,M_Score) AS RFM_Score,

    CASE

        WHEN R_Score = 1
         AND F_Score = 1
         AND M_Score = 1
            THEN 'Champions'

        WHEN R_Score <= 2
         AND F_Score <= 2
         AND M_Score <= 2
            THEN 'Loyal Customers'

        WHEN R_Score <= 3
         AND F_Score <= 3
            THEN 'Potential Loyalists'

        WHEN R_Score >= 4
         AND F_Score <= 2
            THEN 'At Risk'

        WHEN R_Score >= 4
         AND F_Score >= 4
            THEN 'Lost Customers'

        ELSE 'Others'

    END AS Customer_Segment

FROM RFM_Scores

ORDER BY
    Customer_Segment,
    Monetary DESC;

---------------------------------------------------------
-- Query 6
-- Segment Distribution
---------------------------------------------------------

WITH RFM AS
(
    SELECT
        c.customer_unique_id,

        DATEDIFF(
            DAY,
            MAX(o.order_purchase_timestamp),
            (SELECT MAX(order_purchase_timestamp) FROM Orders)
        ) AS Recency,

        COUNT(DISTINCT o.order_id) AS Frequency,

        ROUND(SUM(p.payment_value),2) AS Monetary

    FROM Customers c
    INNER JOIN Orders o
        ON c.customer_id = o.customer_id
    INNER JOIN Payments p
        ON o.order_id = p.order_id
    GROUP BY c.customer_unique_id
),

RFM_Scores AS
(
    SELECT
        customer_unique_id,
        Recency,
        Frequency,
        Monetary,

        NTILE(5) OVER (ORDER BY Recency ASC) AS R_Score,
        NTILE(5) OVER (ORDER BY Frequency DESC) AS F_Score,
        NTILE(5) OVER (ORDER BY Monetary DESC) AS M_Score

    FROM RFM
),

Customer_Segments AS
(
    SELECT
        customer_unique_id,

        CASE

            WHEN R_Score = 1
             AND F_Score = 1
             AND M_Score = 1
                THEN 'Champions'

            WHEN R_Score <= 2
             AND F_Score <= 2
             AND M_Score <= 2
                THEN 'Loyal Customers'

            WHEN R_Score <= 3
             AND F_Score <= 3
                THEN 'Potential Loyalists'

            WHEN R_Score >= 4
             AND F_Score <= 2
                THEN 'At Risk'

            WHEN R_Score >= 4
             AND F_Score >= 4
                THEN 'Lost Customers'

            ELSE 'Others'

        END AS Customer_Segment

    FROM RFM_Scores
)

SELECT
    Customer_Segment,
    COUNT(*) AS Total_Customers
FROM Customer_Segments
GROUP BY Customer_Segment
ORDER BY Total_Customers DESC;


/*=========================================================
                    OBSERVATIONS
=========================================================

1. Customers were successfully segmented using RFM (Recency, Frequency, Monetary) analysis.

2. The largest customer group falls under "Others" (40,331 customers), indicating many customers do not strongly fit into the predefined high-value segments.

3. A significant number of customers (34,937) are classified as "At Risk", suggesting many previously active customers have not made recent purchases and may benefit from retention campaigns.

4. "Potential Loyalists" represent 18,958 customers who have good purchasing behavior and can be converted into loyal customers through personalized marketing.

5. Only 659 customers are classified as "Loyal Customers" and 406 customers as "Champions", representing the company's highest-value customer base.

6. The "Lost Customers" segment contains 804 customers who have been inactive for a long period with low purchasing activity.

7. RFM segmentation provides valuable insights for customer retention, loyalty programs, targeted promotions, and personalized marketing strategies.
*/