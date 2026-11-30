USE Retail_Sales_Analytics;
GO

CREATE TABLE Payments
(
    order_id VARCHAR(32) NOT NULL,

    payment_sequential INT NOT NULL,

    payment_type VARCHAR(20) NOT NULL,

    payment_installments INT NOT NULL,

    payment_value DECIMAL(10,2) NOT NULL,

    CONSTRAINT PK_Payments
        PRIMARY KEY (order_id, payment_sequential),

    CONSTRAINT FK_Payments_Orders
        FOREIGN KEY (order_id)
        REFERENCES Orders(order_id)
);
GO


USE Retail_Sales_Analytics;
GO

SELECT * 
FROM Payments;