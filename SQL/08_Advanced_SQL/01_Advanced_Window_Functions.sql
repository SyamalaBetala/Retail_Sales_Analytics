USE Retail_Sales_Analytics;
GO

/*=========================================================
1. Previous Day Sales using LAG()
=========================================================*/

WITH DailySales AS
(
    SELECT
        CAST(o.order_purchase_timestamp AS DATE) AS Sales_Date,
        SUM(p.payment_value) AS Daily_Revenue
    FROM Orders_Raw o
    JOIN Payments_Raw p
        ON o.order_id = p.order_id
    GROUP BY CAST(o.order_purchase_timestamp AS DATE)
)

SELECT
    Sales_Date,
    Daily_Revenue,
    LAG(Daily_Revenue)
        OVER(ORDER BY Sales_Date) AS Previous_Day_Revenue
FROM DailySales
ORDER BY Sales_Date;

/*=========================================================
OBSERVATIONS

1. LAG() retrieves the previous day's revenue, enabling comparison of consecutive daily sales.

2. The first record contains NULL because there is no previous day available for comparison.

3. Daily revenue fluctuates considerably, with several sharp increases and decreases rather than following a steady trend.

4. This analysis serves as the foundation for calculating day-over-day revenue changes, growth percentages, and identifying abnormal sales spikes or declines.

=========================================================*/

USE Retail_Sales_Analytics;
GO

/*=========================================================
2. Daily Revenue Difference
=========================================================*/

WITH DailySales AS
(
    SELECT
        CAST(o.order_purchase_timestamp AS DATE) AS Sales_Date,
        SUM(p.payment_value) AS Daily_Revenue
    FROM Orders_Raw o
    JOIN Payments_Raw p
        ON o.order_id = p.order_id
    GROUP BY CAST(o.order_purchase_timestamp AS DATE)
)

SELECT
    Sales_Date,
    Daily_Revenue,
    LAG(Daily_Revenue)
        OVER(ORDER BY Sales_Date) AS Previous_Day_Revenue,

    Daily_Revenue -
    LAG(Daily_Revenue)
        OVER(ORDER BY Sales_Date) AS Revenue_Difference

FROM DailySales
ORDER BY Sales_Date;

/*=========================================================
OBSERVATIONS

1. Revenue_Difference highlights the absolute increase or decrease in revenue compared to the previous sales day.

2. Positive values indicate revenue growth, while negative values indicate a decline from the previous day.

3. The first record contains NULL because there is no previous day's revenue available for comparison.

4. Several large positive and negative differences reveal that daily sales fluctuate significantly rather than following a consistent trend.

5. This analysis helps identify sudden revenue spikes and drops, making it useful for investigating promotional events, seasonal demand, or operational issues.

=========================================================*/




/*=========================================================
3. Day-over-Day Revenue Growth Percentage
=========================================================*/

WITH DailySales AS
(
    SELECT
        CAST(o.order_purchase_timestamp AS DATE) AS Sales_Date,
        SUM(p.payment_value) AS Daily_Revenue
    FROM Orders_Raw o
    JOIN Payments_Raw p
        ON o.order_id = p.order_id
    GROUP BY CAST(o.order_purchase_timestamp AS DATE)
)

SELECT
    Sales_Date,
    Daily_Revenue,

    LAG(Daily_Revenue)
        OVER(ORDER BY Sales_Date) AS Previous_Day_Revenue,

    ROUND(
        (
            (Daily_Revenue -
             LAG(Daily_Revenue)
                OVER(ORDER BY Sales_Date))
            * 100.0
        ) /
        NULLIF(
            LAG(Daily_Revenue)
                OVER(ORDER BY Sales_Date),
            0
        ),
        2
    ) AS Growth_Percentage

FROM DailySales
ORDER BY Sales_Date;

/*=========================================================
OBSERVATIONS

1. Growth_Percentage measures the percentage increase or decrease in daily revenue compared to the previous sales day.

2. Positive percentages indicate revenue growth, while negative percentages indicate a decline from the previous day.

3. The first record contains NULL because there is no previous day's revenue available for comparison.

4. The dataset exhibits substantial day-to-day volatility, with some days recording revenue growth exceeding 100% and others experiencing declines of more than 50%.

5. This analysis helps identify exceptional growth periods, sudden revenue drops, and short-term sales trends for business monitoring and decision-making.

=========================================================*/




/*=========================================================
4. 7-Day Moving Average of Daily Revenue
=========================================================*/

WITH DailySales AS
(
    SELECT
        CAST(o.order_purchase_timestamp AS DATE) AS Sales_Date,
        SUM(p.payment_value) AS Daily_Revenue
    FROM Orders_Raw o
    JOIN Payments_Raw p
        ON o.order_id = p.order_id
    GROUP BY CAST(o.order_purchase_timestamp AS DATE)
)

SELECT
    Sales_Date,
    Daily_Revenue,

    ROUND(
        AVG(Daily_Revenue) OVER
        (
            ORDER BY Sales_Date
            ROWS BETWEEN 6 PRECEDING AND CURRENT ROW
        ),
        2
    ) AS Moving_Average_7_Days

FROM DailySales
ORDER BY Sales_Date;

/*=========================================================
OBSERVATIONS

1. The 7-day moving average smooths daily revenue fluctuations, providing a clearer view of the overall sales trend.

2. During the early months, the moving average increases steadily, indicating consistent business growth over time.

3. Large one-day revenue spikes (such as 11,914.65 on 2016-10-04) have a moderated impact on the moving average, preventing temporary anomalies from distorting long-term trends.

4. The moving average stabilizes between approximately 10,000 and 13,000 during early 2017, suggesting a sustained increase in average daily sales.

5. Rolling averages are widely used in business dashboards to monitor sales performance, identify trends, and support forecasting decisions.

=========================================================*/



/*=========================================================
Query 5: Running Maximum (Highest Revenue Achieved So Far)
=========================================================*/

WITH DailySales AS
(
    SELECT
        CAST(o.order_purchase_timestamp AS DATE) AS Order_Date,
        SUM(p.payment_value) AS Daily_Revenue
    FROM Orders_Raw o
    JOIN Payments_Raw p
        ON o.order_id = p.order_id
    GROUP BY CAST(o.order_purchase_timestamp AS DATE)
)

SELECT
    Order_Date,
    Daily_Revenue,

    MAX(Daily_Revenue) OVER
    (
        ORDER BY Order_Date
        ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
    ) AS Running_Max_Revenue

FROM DailySales
ORDER BY Order_Date;

/*=========================================================
OBSERVATIONS

1. The Running_Max_Revenue column tracks the highest daily revenue achieved up to each sales date.

2. The running maximum remains unchanged until a new daily revenue record exceeds the previous highest value.

3. Revenue records were broken multiple times:
   - 136.23 on 2016-09-04
   - 595.14 on 2016-10-03
   - 11,914.65 on 2016-10-04
   - 15,191.96 on 2017-01-26
   - 15,747.17 on 2017-02-04
   - 16,627.21 on 2017-02-07
   - 16,682.29 on 2017-02-12

4. Running maximum analysis is useful for monitoring record-breaking sales performance, benchmarking business growth, and tracking historical peak revenue over time.

=========================================================*/



/*=========================================================
Query 6: Running Minimum (Lowest Revenue Achieved So Far)
=========================================================*/

WITH DailySales AS
(
    SELECT
        CAST(o.order_purchase_timestamp AS DATE) AS Order_Date,
        SUM(p.payment_value) AS Daily_Revenue
    FROM Orders_Raw o
    JOIN Payments_Raw p
        ON o.order_id = p.order_id
    GROUP BY CAST(o.order_purchase_timestamp AS DATE)
)

SELECT
    Order_Date,
    Daily_Revenue,

    MIN(Daily_Revenue) OVER
    (
        ORDER BY Order_Date
        ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
    ) AS Running_Min_Revenue

FROM DailySales
ORDER BY Order_Date;


/*=========================================================
OBSERVATIONS

1. The Running_Min_Revenue column tracks the lowest daily revenue recorded up to each sales date.

2. The running minimum decreases only when a new lower daily revenue is observed and remains unchanged otherwise.

3. New minimum revenue records occurred on:
   - 136.23 on 2016-09-04
   - 75.06 on 2016-09-05
   - 40.95 on 2016-09-13
   - 19.62 on 2016-12-23

4. After 2016-12-23, the running minimum remained at 19.62, indicating that no subsequent day's revenue fell below this value.

5. Running minimum analysis helps businesses identify historical low-sales periods, evaluate performance recovery, and detect unusually weak sales days.

=========================================================*/



/*=========================================================
Query 7: FIRST_VALUE()
=========================================================*/

WITH DailySales AS
(
    SELECT
        CAST(o.order_purchase_timestamp AS DATE) AS Order_Date,
        SUM(p.payment_value) AS Daily_Revenue
    FROM Orders_Raw o
    JOIN Payments_Raw p
        ON o.order_id = p.order_id
    GROUP BY CAST(o.order_purchase_timestamp AS DATE)
)

SELECT
    Order_Date,
    Daily_Revenue,

    FIRST_VALUE(Daily_Revenue) OVER
    (
        ORDER BY Order_Date
    ) AS First_Day_Revenue

FROM DailySales
ORDER BY Order_Date;

/*=========================================================
OBSERVATIONS

1. FIRST_VALUE() returns the earliest Daily Revenue in the dataset for every row.

2. The first recorded daily revenue is 136.23 on 2016-09-04.

3. This function is useful when comparing current values against a baseline or starting point.

4. It is commonly used in trend analysis to measure growth from the beginning of a time series.

=========================================================*/



/*=========================================================
Query 8: LAST_VALUE()
=========================================================*/

WITH DailySales AS
(
    SELECT
        CAST(o.order_purchase_timestamp AS DATE) AS Order_Date,
        SUM(p.payment_value) AS Daily_Revenue
    FROM Orders_Raw o
    JOIN Payments_Raw p
        ON o.order_id = p.order_id
    GROUP BY CAST(o.order_purchase_timestamp AS DATE)
)

SELECT
    Order_Date,
    Daily_Revenue,

    LAST_VALUE(Daily_Revenue) OVER
    (
        ORDER BY Order_Date
        ROWS BETWEEN UNBOUNDED PRECEDING
             AND UNBOUNDED FOLLOWING
    ) AS Last_Day_Revenue

FROM DailySales
ORDER BY Order_Date;

/*=========================================================
OBSERVATIONS

1. LAST_VALUE() returns the daily revenue of the final date in the dataset for every row.

2. The last recorded daily revenue is 89.71, which corresponds to the final sales date.

3. Unlike FIRST_VALUE(), LAST_VALUE() requires the window frame
   (ROWS BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING)
   to retrieve the actual last value in the dataset.

4. LAST_VALUE() is useful for comparing historical records against the most recent business performance.

=========================================================*/

USE Retail_Sales_Analytics;
GO

/*=========================================================
Query 9: NTILE() - Revenue Quartiles
=========================================================*/

WITH DailySales AS
(
    SELECT
        CAST(o.order_purchase_timestamp AS DATE) AS Order_Date,
        SUM(p.payment_value) AS Daily_Revenue
    FROM Orders_Raw o
    JOIN Payments_Raw p
        ON o.order_id = p.order_id
    GROUP BY CAST(o.order_purchase_timestamp AS DATE)
)

SELECT
    Order_Date,
    Daily_Revenue,

    NTILE(4) OVER
    (
        ORDER BY Daily_Revenue DESC
    ) AS Revenue_Quartile

FROM DailySales
ORDER BY Daily_Revenue DESC;

/*=========================================================
OBSERVATIONS

1. NTILE(4) divided all sales days into four equal revenue-based quartiles.

2. Quartile 1 represents the highest 25% of revenue-generating days, with the top revenue day recording 179,200.03 on 2017-11-24.

3. Several of the highest revenue days occurred during late 2017 and mid-2018, indicating periods of exceptionally strong sales performance.

4. Revenue quartiles help classify business performance into high, medium, and low revenue groups for easier analysis.

5. This segmentation can be used to identify peak sales periods, evaluate promotional campaigns, and support resource planning during high-demand periods.

=========================================================*/



/*=========================================================
Query 10: PERCENT_RANK()
=========================================================*/

WITH DailySales AS
(
    SELECT
        CAST(o.order_purchase_timestamp AS DATE) AS Order_Date,
        SUM(p.payment_value) AS Daily_Revenue
    FROM Orders_Raw o
    JOIN Payments_Raw p
        ON o.order_id = p.order_id
    GROUP BY CAST(o.order_purchase_timestamp AS DATE)
)

SELECT
    Order_Date,
    Daily_Revenue,

    PERCENT_RANK() OVER
    (
        ORDER BY Daily_Revenue
    ) AS Percent_Rank

FROM DailySales
ORDER BY Daily_Revenue;


/*=========================================================
OBSERVATIONS

1. PERCENT_RANK() assigns a relative ranking between 0 and 1 based on daily revenue.

2. The lowest revenue day (19.62) has a percent rank of 0, while the highest revenue day will have a percent rank close to 1.

3. Days with identical revenue values receive the same percent rank, indicating tied positions.

4. Percent Rank enables comparison of a day's revenue against the entire dataset rather than using absolute rankings.

5. This metric is useful for identifying top-performing sales days (e.g., top 10% or top 25%) and detecting unusually low-performing days.

=========================================================*/

USE Retail_Sales_Analytics;
GO

/*=========================================================
Query 11: CUME_DIST()
=========================================================*/

WITH DailySales AS
(
    SELECT
        CAST(o.order_purchase_timestamp AS DATE) AS Order_Date,
        SUM(p.payment_value) AS Daily_Revenue
    FROM Orders_Raw o
    JOIN Payments_Raw p
        ON o.order_id = p.order_id
    GROUP BY CAST(o.order_purchase_timestamp AS DATE)
)

SELECT
    Order_Date,
    Daily_Revenue,

    CUME_DIST() OVER
    (
        ORDER BY Daily_Revenue
    ) AS Cumulative_Distribution

FROM DailySales
ORDER BY Daily_Revenue;

/*=========================================================
OBSERVATIONS

1. CUME_DIST() calculates the cumulative distribution of daily revenue values.

2. The lowest revenue day (19.62) represents approximately 0.16% of all observations.

3. Unlike PERCENT_RANK(), CUME_DIST() never starts at 0. The first row begins at 1 / Total Rows and the final row always equals 1.

4. Days with identical revenue values share the same cumulative distribution value.

5. CUME_DIST() is useful for percentile analysis, allowing businesses to determine what percentage of observations fall below or at a given revenue level.

=========================================================*/

/*=========================================================
12. Customer Segmentation using NTILE()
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
    NTILE(4) OVER(ORDER BY Revenue DESC) AS Revenue_Quartile
FROM CustomerRevenue
ORDER BY Revenue DESC;

/*=========================================================
OBSERVATIONS:
1.Customers are divided into 4 equally sized revenue groups (quartiles).

2.The rows you shared all belong to Quartile 1, representing the highest-value 25% of customers.

3.These customers contribute significantly more revenue than the average customer and should be prioritized for loyalty programs, premium services, and personalized marketing campaigns.

4.Businesses commonly use quartile segmentation to identify VIP customers and allocate marketing budgets more effectively.

=========================================================*/