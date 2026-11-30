USE Retail_Sales_Analytics;
GO

CREATE OR ALTER VIEW vw_OrderSummary
AS

SELECT

    order_status,

    COUNT(*) AS TotalOrders

FROM Orders

GROUP BY order_status;
GO


SELECT *
FROM vw_OrderSummary;

/* OBSERVATIONS:
==========================================================
1.Delivered is by far the most common order status (96,478 orders), indicating successful order fulfillment.
2.Shipped is the second most common active status, representing orders currently in transit.
3.Canceled and Unavailable orders form only a small portion of total orders.
4.Very few orders remain in Created or Approved status, suggesting orders move quickly through the processing pipeline.
5.Overall, the marketplace maintains a very high successful delivery rate.

