USE Retail_Sales_Analytics;
GO

CREATE OR ALTER VIEW vw_ProductRevenue
AS

SELECT

    pr.product_id,

    pr.product_category_name,

    COUNT(*) AS TotalSales,

    SUM(oi.price) AS Revenue

FROM Products pr

JOIN Order_Items oi

ON pr.product_id=oi.product_id

GROUP BY

pr.product_id,
pr.product_category_name;
GO


SELECT TOP 50 *
FROM vw_ProductRevenue
ORDER BY Revenue DESC;


/* OBSERVATIONS:
==========================================================
1.Cama_Mesa_Banho (Bed, Table & Bath) generated the highest overall revenue.
2.Beauty & Health, Computer Accessories, Furniture Decoration, and Watches & Gifts are among the strongest revenue-generating categories.
3.Household and lifestyle products dominate the sales revenue.
4.Categories such as Fashion, Books, Music, and Insurance Services contribute comparatively very little revenue.
5.A small number of records have NULL product categories, indicating missing category information that should ideally be cleaned
