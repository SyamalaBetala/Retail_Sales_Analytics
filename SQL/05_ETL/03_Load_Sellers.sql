USE Retail_Sales_Analytics;
GO

/*=========================================================
                    LOAD SELLERS
=========================================================*/

INSERT INTO Sellers
(
    seller_id,
    seller_zip_code_prefix,
    seller_city,
    seller_state
)
SELECT
    seller_id,
    seller_zip_code_prefix,
    seller_city,
    seller_state
FROM Sellers_Raw;
GO

SELECT COUNT(*) AS Total_Sellers
FROM Sellers;

SELECT *
FROM Sellers;
