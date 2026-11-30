
USE Retail_Sales_Analytics;
GO

CREATE TABLE Order_Reviews
(
    review_id VARCHAR(32) NOT NULL,
    order_id VARCHAR(32) NOT NULL,

    review_score INT,

    review_comment_title NVARCHAR(255),

    review_comment_message NVARCHAR(MAX),

    review_creation_date DATETIME,

    review_answer_timestamp DATETIME,

    CONSTRAINT PK_Order_Reviews
        PRIMARY KEY (review_id, order_id),

    CONSTRAINT FK_OrderReviews_Orders
        FOREIGN KEY (order_id)
        REFERENCES Orders(order_id)
);
GO

USE Retail_Sales_Analytics;
GO

SELECT * 
FROM Order_Reviews;