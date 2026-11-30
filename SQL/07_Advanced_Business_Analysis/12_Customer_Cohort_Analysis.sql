USE Retail_Sales_Analytics;
GO

/*=========================================================
        12. CUSTOMER COHORT ANALYSIS
=========================================================*/

---------------------------------------------------------
-- Query 1
-- First Purchase Month (Customer Cohort)
---------------------------------------------------------

SELECT

    c.customer_unique_id,

    DATEFROMPARTS
    (
        YEAR(MIN(o.order_purchase_timestamp)),
        MONTH(MIN(o.order_purchase_timestamp)),
        1
    ) AS Cohort_Month

FROM Customers c

INNER JOIN Orders o
    ON c.customer_id = o.customer_id

GROUP BY
    c.customer_unique_id

ORDER BY
    Cohort_Month,
    customer_unique_id;

---------------------------------------------------------
-- Query 2
-- Customer Activity Month
---------------------------------------------------------

SELECT

    c.customer_unique_id,

    DATEFROMPARTS
    (
        YEAR(o.order_purchase_timestamp),
        MONTH(o.order_purchase_timestamp),
        1
    ) AS Activity_Month

FROM Customers c

INNER JOIN Orders o
    ON c.customer_id = o.customer_id

ORDER BY
    customer_unique_id,
    Activity_Month;

    ---------------------------------------------------------
-- Query 3
-- Cohort Index
---------------------------------------------------------

WITH Customer_Cohort AS
(
    SELECT
        c.customer_unique_id,

        DATEFROMPARTS
        (
            YEAR(MIN(o.order_purchase_timestamp)),
            MONTH(MIN(o.order_purchase_timestamp)),
            1
        ) AS Cohort_Month

    FROM Customers c

    INNER JOIN Orders o
        ON c.customer_id = o.customer_id

    GROUP BY
        c.customer_unique_id
),

Customer_Activity AS
(
    SELECT

        c.customer_unique_id,

        DATEFROMPARTS
        (
            YEAR(o.order_purchase_timestamp),
            MONTH(o.order_purchase_timestamp),
            1
        ) AS Activity_Month

    FROM Customers c

    INNER JOIN Orders o
        ON c.customer_id = o.customer_id
)

SELECT

    cc.customer_unique_id,

    cc.Cohort_Month,

    ca.Activity_Month,

    DATEDIFF
    (
        MONTH,
        cc.Cohort_Month,
        ca.Activity_Month
    ) + 1 AS Cohort_Index

FROM Customer_Cohort cc

INNER JOIN Customer_Activity ca
    ON cc.customer_unique_id = ca.customer_unique_id

ORDER BY
    cc.customer_unique_id,
    Cohort_Index;

    ---------------------------------------------------------
-- Query 4
-- Cohort Size
---------------------------------------------------------

WITH Customer_Cohort AS
(
    SELECT

        c.customer_unique_id,

        DATEFROMPARTS
        (
            YEAR(MIN(o.order_purchase_timestamp)),
            MONTH(MIN(o.order_purchase_timestamp)),
            1
        ) AS Cohort_Month

    FROM Customers c

    INNER JOIN Orders o
        ON c.customer_id = o.customer_id

    GROUP BY
        c.customer_unique_id
)

SELECT

    Cohort_Month,

    COUNT(*) AS Total_Customers

FROM Customer_Cohort

GROUP BY
    Cohort_Month

ORDER BY
    Cohort_Month;

    ---------------------------------------------------------
-- Query 5
-- Cohort Retention Table
---------------------------------------------------------

WITH Customer_Cohort AS
(
    SELECT
        c.customer_unique_id,

        DATEFROMPARTS
        (
            YEAR(MIN(o.order_purchase_timestamp)),
            MONTH(MIN(o.order_purchase_timestamp)),
            1
        ) AS Cohort_Month

    FROM Customers c
    INNER JOIN Orders o
        ON c.customer_id = o.customer_id

    GROUP BY c.customer_unique_id
),

Customer_Activity AS
(
    SELECT

        c.customer_unique_id,

        DATEFROMPARTS
        (
            YEAR(o.order_purchase_timestamp),
            MONTH(o.order_purchase_timestamp),
            1
        ) AS Activity_Month

    FROM Customers c
    INNER JOIN Orders o
        ON c.customer_id = o.customer_id
),

Cohort_Data AS
(
    SELECT

        cc.Cohort_Month,

        DATEDIFF
        (
            MONTH,
            cc.Cohort_Month,
            ca.Activity_Month
        ) + 1 AS Cohort_Index,

        cc.customer_unique_id

    FROM Customer_Cohort cc

    INNER JOIN Customer_Activity ca
        ON cc.customer_unique_id = ca.customer_unique_id
)

SELECT

    Cohort_Month,

    Cohort_Index,

    COUNT(DISTINCT customer_unique_id) AS Active_Customers

FROM Cohort_Data

GROUP BY

    Cohort_Month,

    Cohort_Index

ORDER BY

    Cohort_Month,

    Cohort_Index;

    ---------------------------------------------------------
-- Query 6
-- Cohort Retention Percentage
---------------------------------------------------------

WITH Customer_Cohort AS
(
    SELECT
        c.customer_unique_id,

        DATEFROMPARTS
        (
            YEAR(MIN(o.order_purchase_timestamp)),
            MONTH(MIN(o.order_purchase_timestamp)),
            1
        ) AS Cohort_Month

    FROM Customers c
    INNER JOIN Orders o
        ON c.customer_id = o.customer_id

    GROUP BY c.customer_unique_id
),

Customer_Activity AS
(
    SELECT
        c.customer_unique_id,

        DATEFROMPARTS
        (
            YEAR(o.order_purchase_timestamp),
            MONTH(o.order_purchase_timestamp),
            1
        ) AS Activity_Month

    FROM Customers c
    INNER JOIN Orders o
        ON c.customer_id = o.customer_id
),

Cohort_Data AS
(
    SELECT

        cc.Cohort_Month,

        DATEDIFF
        (
            MONTH,
            cc.Cohort_Month,
            ca.Activity_Month
        ) + 1 AS Cohort_Index,

        cc.customer_unique_id

    FROM Customer_Cohort cc

    INNER JOIN Customer_Activity ca
        ON cc.customer_unique_id = ca.customer_unique_id
),

Retention AS
(
    SELECT

        Cohort_Month,

        Cohort_Index,

        COUNT(DISTINCT customer_unique_id) AS Active_Customers

    FROM Cohort_Data

    GROUP BY
        Cohort_Month,
        Cohort_Index
),

Cohort_Size AS
(
    SELECT

        Cohort_Month,

        COUNT(DISTINCT customer_unique_id) AS Total_Customers

    FROM Customer_Cohort

    GROUP BY Cohort_Month
)

SELECT

    r.Cohort_Month,

    r.Cohort_Index,

    r.Active_Customers,

    cs.Total_Customers,

    ROUND
    (
        100.0 * r.Active_Customers / cs.Total_Customers,
        2
    ) AS Retention_Percentage

FROM Retention r

INNER JOIN Cohort_Size cs
ON r.Cohort_Month = cs.Cohort_Month

ORDER BY
    r.Cohort_Month,
    r.Cohort_Index;


    /*=========================================================
                    OBSERVATIONS
=========================================================

1. Customers were grouped into monthly cohorts based on their first purchase month.

2. The first month of every cohort shows 100% retention because all customers are active during their acquisition month.

3. Customer retention declines significantly after the first month, indicating that most customers made only one purchase.

4. Larger cohorts were observed during 2017 and 2018, especially in November 2017, reflecting periods of high customer acquisition.

5. Small cohorts (for example, September 2016 and December 2016) produce unusually high retention percentages because they contain very few customers.

6. Cohort analysis provides valuable insights into customer retention patterns, repeat purchasing behavior, and long-term customer engagement.

7. This analysis can help businesses evaluate the effectiveness of customer retention strategies and identify opportunities to improve repeat purchase rates.

*/