USE Retail_Sales_Analytics;
GO

CREATE TABLE Geolocation
(
    geolocation_zip_code_prefix VARCHAR(5) NOT NULL,

    geolocation_lat DECIMAL(10,8) NOT NULL,

    geolocation_lng DECIMAL(11,8) NOT NULL,

    geolocation_city VARCHAR(100) NOT NULL,

    geolocation_state CHAR(2) NOT NULL
);
GO


USE Retail_Sales_Analytics;
GO

SELECT * 
FROM Geolocation;