USE Retail_Sales_Analytics;
GO

/*=========================================================
Performance Indexes
=========================================================*/

-- Customers
-- Already Exists:
-- IX_Customers_CustomerID

---------------------------------------------------------

-- Orders
-- Already Exists:
-- IX_Orders_Customer
-- IX_OrderStatus_Date

---------------------------------------------------------

-- Products
CREATE INDEX IX_Products_Category
ON Products_Raw(product_category_name);

---------------------------------------------------------

-- Payments
CREATE INDEX IX_Payments_Order
ON Payments_Raw(order_id);

---------------------------------------------------------

-- Order Reviews
CREATE INDEX IX_Reviews_Order
ON Order_Reviews_Raw(order_id);

---------------------------------------------------------

-- Order Items
CREATE INDEX IX_OrderItems_Product
ON Order_Items_Raw(product_id);

CREATE INDEX IX_OrderItems_Seller
ON Order_Items_Raw(seller_id);

CREATE INDEX IX_OrderItems_Order
ON Order_Items_Raw(order_id);

---------------------------------------------------------

PRINT 'Indexes Created Successfully';


