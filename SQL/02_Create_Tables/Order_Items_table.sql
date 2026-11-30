USE Retail_Sales_Analytics;
GO

CREATE TABLE Order_Items
(
    order_id VARCHAR(32) NOT NULL,
    order_item_id INT NOT NULL,
    product_id VARCHAR(32) NOT NULL,
    seller_id VARCHAR(32) NOT NULL,
    shipping_limit_date DATETIME NOT NULL,
    price DECIMAL(10,2) NOT NULL,
    freight_value DECIMAL(10,2) NOT NULL,

    CONSTRAINT PK_Order_Items
        PRIMARY KEY (order_id, order_item_id),

    CONSTRAINT FK_Order_Items_Orders
        FOREIGN KEY (order_id)
        REFERENCES Orders(order_id),

    CONSTRAINT FK_Order_Items_Products
        FOREIGN KEY (product_id)
        REFERENCES Products(product_id)
);
GO

ALTER TABLE Order_Items
ADD CONSTRAINT FK_Order_Items_Sellers
FOREIGN KEY (seller_id)
REFERENCES Sellers(seller_id);
GO


USE Retail_Sales_Analytics;
GO

SELECT * 
FROM Order_Items;