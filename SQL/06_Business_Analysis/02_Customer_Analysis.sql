USE Retail_Sales_Analytics;
GO

/*=========================================================
                CUSTOMER ANALYSIS
=========================================================*/
--1. Total Customer Records
SELECT
    COUNT(*) AS Total_Customer_Records
FROM Customers;


--2. Total Unique Customers
SELECT
    COUNT(DISTINCT customer_unique_id) AS Unique_Customers
FROM Customers;


--3. Top 10 States by Number of Customers
SELECT TOP 10
    customer_state,
    COUNT(*) AS Total_Customers
FROM Customers
GROUP BY customer_state
ORDER BY Total_Customers DESC;


--4. Top 10 Cities by Number of Customers
SELECT TOP 10
    customer_city,
    COUNT(*) AS Total_Customers
FROM Customers
GROUP BY customer_city
ORDER BY Total_Customers DESC;


--5. Customer Distribution by State
SELECT
    customer_state,
    COUNT(*) AS Total_Customers,
    ROUND(
        COUNT(*) * 100.0 /
        (SELECT COUNT(*) FROM Customers),
        2
    ) AS Percentage
FROM Customers
GROUP BY customer_state
ORDER BY Percentage DESC;


--6. States Ranked by Customer Count

SELECT
    customer_state,
    COUNT(*) AS Total_Customers,
    RANK() OVER
    (
        ORDER BY COUNT(*) DESC
    ) AS State_Rank
FROM Customers
GROUP BY customer_state;


--7. Dense Ranking of States
SELECT
    customer_state,
    COUNT(*) AS Total_Customers,
    DENSE_RANK() OVER
    (
        ORDER BY COUNT(*) DESC
    ) AS Dense_State_Rank
FROM Customers
GROUP BY customer_state;


--8. Customers per City (Top 20)
SELECT TOP 20
    customer_city,
    customer_state,
    COUNT(*) AS Total_Customers
FROM Customers
GROUP BY
    customer_city,
    customer_state
ORDER BY Total_Customers DESC;

/*=========================================================
                    OBSERVATIONS
===========================================================

1. The dataset contains 99,441 customer records representing
   96,096 unique customers, indicating that some customers
   placed multiple orders.

2. Customers are distributed across 27 Brazilian states.
   São Paulo (SP) has the highest number of customers,
   followed by Rio de Janeiro (RJ) and Minas Gerais (MG).

3. Customer concentration is highly uneven, with the top
   few states contributing a significant portion of the
   customer base, while states such as RR, AP, AC and AM
   have comparatively fewer customers.

4. São Paulo city is the largest customer hub with 15,540
   customers, followed by Rio de Janeiro and Belo Horizonte.

5. Customer ranking using RANK() and DENSE_RANK() produces
   identical results because no states have the same customer
   count (no ties exist).

*/