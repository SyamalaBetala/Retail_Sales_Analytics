USE Retail_Sales_Analytics;
GO

CREATE TABLE Orders
(
    order_id VARCHAR(32) NOT NULL PRIMARY KEY,

    customer_id VARCHAR(32) NOT NULL,

    order_status VARCHAR(20) NOT NULL,

    order_purchase_timestamp DATETIME NOT NULL,

    order_approved_at DATETIME NULL,

    order_delivered_carrier_date DATETIME NULL,

    order_delivered_customer_date DATETIME NULL,

    order_estimated_delivery_date DATETIME NOT NULL,

    CONSTRAINT FK_Orders_Customers
        FOREIGN KEY (customer_id)
        REFERENCES Customers(customer_id)
);
GO

USE Retail_Sales_Analytics;
GO

SELECT * 
FROM Orders;