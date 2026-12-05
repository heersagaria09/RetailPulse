CREATE DATABASE retailpulse;

USE retailpulse;

SELECT DATABASE();

USE retailpulse;

SELECT COUNT(*) AS total_records
FROM superstore;

SELECT *
FROM superstore
LIMIT 5;

DESCRIBE superstore
SHOW VARIABLES LIKE 'local_infile';
SET GLOBAL local_infile = 1;

SELECT COUNT(*) AS total_records
FROM retailpulse.superstore;

USE retailpulse;

DESCRIBE superstore;


USE retailpulse;

LOAD DATA LOCAL INFILE
'D:/PROJECTS/DATA ANALYTICS/RetailPulse/dataset/superstore.csv'
INTO TABLE superstore
CHARACTER SET latin1
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS
(
    `Row ID`,
    `Order ID`,
    @order_date,
    @ship_date,
    `Ship Mode`,
    `Customer ID`,
    `Customer Name`,
    Segment,
    Country,
    City,
    State,
    `Postal Code`,
    Region,
    `Product ID`,
    Category,
    `Sub-Category`,
    `Product Name`,
    Sales,
    Quantity,
    Discount,
    Profit
)
SET
    `Order Date` = STR_TO_DATE(@order_date, '%m/%d/%Y'),
    `Ship Date` = STR_TO_DATE(@ship_date, '%m/%d/%Y');

SHOW GLOBAL VARIABLES LIKE 'local_infile';
SHOW SESSION VARIABLES LIKE 'local_infile';

SHOW VARIABLES LIKE 'secure_file_priv';

SELECT COUNT(*) AS total_records
FROM retailpulse.superstore;

USE retailpulse;

LOAD DATA INFILE
'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/superstore.csv'
INTO TABLE superstore
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS
(
    `Row ID`,
    `Order ID`,
    @order_date,
    @ship_date,
    `Ship Mode`,
    `Customer ID`,
    `Customer Name`,
    Segment,
    Country,
    City,
    State,
    `Postal Code`,
    Region,
    `Product ID`,
    Category,
    `Sub-Category`,
    `Product Name`,
    Sales,
    Quantity,
    Discount,
    Profit
)
SET
    `Order Date` = STR_TO_DATE(@order_date, '%Y-%m-%d'),
    `Ship Date` = STR_TO_DATE(@ship_date, '%Y-%m-%d');
    
SELECT COUNT(*) AS total_records
FROM superstore;

SELECT *
FROM superstore
LIMIT 5;

SELECT
    `Order Date`,
    `Ship Date`
FROM superstore
LIMIT 10;

SELECT
    ROUND(SUM(Sales), 2) AS Total_Sales,
    ROUND(SUM(Profit), 2) AS Total_Profit,
    COUNT(DISTINCT `Order ID`) AS Total_Orders
FROM superstore;

SELECT
    Region,
    ROUND(SUM(Sales), 2) AS Total_Sales,
    ROUND(SUM(Profit), 2) AS Total_Profit,
    COUNT(DISTINCT `Order ID`) AS Total_Orders,
    ROUND(
        (SUM(Profit) / SUM(Sales)) * 100, 2
    ) AS Profit_Margin
FROM superstore
GROUP BY Region
ORDER BY Total_Profit DESC;

SELECT
    Category,
    ROUND(SUM(Sales), 2) AS Total_Sales,
    ROUND(SUM(Profit), 2) AS Total_Profit,
    SUM(Quantity) AS Total_Quantity,
    ROUND(
        SUM(Profit) / SUM(Sales) * 100, 2
    ) AS Profit_Margin
FROM superstore
GROUP BY Category
ORDER BY Total_Sales DESC;

SELECT
    YEAR(`Order Date`) AS Sales_Year,
    MONTH(`Order Date`) AS Sales_Month,
    ROUND(SUM(Sales), 2) AS Monthly_Sales,
    ROUND(SUM(Profit), 2) AS Monthly_Profit
FROM superstore
GROUP BY
    YEAR(`Order Date`),
    MONTH(`Order Date`)
ORDER BY
    Sales_Year,
    Sales_Month;
    
SELECT
    YEAR(`Order Date`) AS Sales_Year,
    MONTH(`Order Date`) AS Sales_Month,
    ROUND(SUM(Sales), 2) AS Monthly_Sales
FROM superstore
GROUP BY Sales_Year, Sales_Month
ORDER BY Monthly_Sales DESC
LIMIT 5;

SELECT
    YEAR(`Order Date`) AS Sales_Year,
    MONTH(`Order Date`) AS Sales_Month,
    ROUND(SUM(Profit), 2) AS Monthly_Profit
FROM superstore
GROUP BY Sales_Year, Sales_Month
ORDER BY Monthly_Profit DESC
LIMIT 5;

SELECT
    `Sub-Category`,
    ROUND(SUM(Sales), 2) AS Total_Sales,
    ROUND(SUM(Profit), 2) AS Total_Profit,
    ROUND(
        (SUM(Profit) / SUM(Sales)) * 100, 2
    ) AS Profit_Margin
FROM superstore
GROUP BY `Sub-Category`
ORDER BY Total_Profit DESC;

SELECT
    Discount,
    COUNT(*) AS Total_Records,
    ROUND(SUM(Sales), 2) AS Total_Sales,
    ROUND(SUM(Profit), 2) AS Total_Profit,
    ROUND(AVG(Profit), 2) AS Average_Profit
FROM superstore
GROUP BY Discount
ORDER BY Discount;

SELECT
    `Product Name`,
    ROUND(SUM(Sales), 2) AS Total_Sales,
    ROUND(SUM(Profit), 2) AS Total_Profit,
    SUM(Quantity) AS Total_Quantity
FROM superstore
GROUP BY `Product Name`
ORDER BY Total_Profit ASC
LIMIT 10;

SELECT
    `Product Name`,
    ROUND(SUM(Sales), 2) AS Total_Sales,
    ROUND(SUM(Profit), 2) AS Total_Profit,
    SUM(Quantity) AS Total_Quantity
FROM superstore
GROUP BY `Product Name`
ORDER BY Total_Profit DESC
LIMIT 10;

SELECT
    Segment,
    COUNT(DISTINCT `Customer ID`) AS Total_Customers,
    COUNT(DISTINCT `Order ID`) AS Total_Orders,
    ROUND(SUM(Sales), 2) AS Total_Sales,
    ROUND(SUM(Profit), 2) AS Total_Profit,
    ROUND(
        SUM(Profit) / SUM(Sales) * 100, 2
    ) AS Profit_Margin
FROM superstore
GROUP BY Segment
ORDER BY Total_Sales DESC;

SELECT
    Region,
    Category,
    ROUND(SUM(Sales), 2) AS Total_Sales,
    ROUND(SUM(Profit), 2) AS Total_Profit,
    ROUND(
        SUM(Profit) / SUM(Sales) * 100, 2
    ) AS Profit_Margin
FROM superstore
GROUP BY Region, Category
ORDER BY Region, Total_Profit DESC;

SELECT
    `Product Name`,
    ROUND(SUM(Sales), 2) AS Total_Sales,
    ROUND(SUM(Profit), 2) AS Total_Profit,
    SUM(Quantity) AS Total_Quantity
FROM superstore
GROUP BY `Product Name`
HAVING SUM(Profit) < 0
ORDER BY Total_Profit ASC
LIMIT 10;