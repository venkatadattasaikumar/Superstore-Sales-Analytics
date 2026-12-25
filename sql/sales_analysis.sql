-- Superstore Sales Analytics | SQLite
-- Prerequisite: import the dataset into the superstore table using the notebook.
-- The orders table contains transaction line items, not unique orders.


-- Query 1
SELECT *
FROM superstore
LIMIT 5;

-- Query 2
SELECT
    Category,
    SUM(Sales) AS Total_Sales
FROM superstore
GROUP BY Category
ORDER BY Total_Sales DESC;

-- Query 3: SQL Analysis
SELECT COUNT(*) AS Total_Records
FROM superstore;

-- Query 4: Total Sales
SELECT SUM(Sales) AS Total_Sales
FROM superstore;

-- Query 5: Total Profit
SELECT SUM(Profit) AS Total_Profit
FROM superstore;

-- Query 6: profit by region
SELECT
    Region,
    SUM(Profit) AS Total_Profit
FROM superstore
GROUP BY Region
ORDER BY Total_Profit DESC;

-- Query 7: Sales by Customer Segment
SELECT
    Segment,
    SUM(Sales) AS Total_Sales
FROM superstore
GROUP BY Segment
ORDER BY Total_Sales DESC;

-- Query 8
SELECT *
FROM superstore
WHERE Sales > 1000
LIMIT 10;

-- Query 9
SELECT
    Category,
    SUM(Sales) AS Total_Sales
FROM superstore
GROUP BY Category
HAVING SUM(Sales) > 1000000;

-- Query 10: SQL Analysis Overall business performance
SELECT
    COUNT(*) AS Total_Records,
    SUM(Sales) AS Total_Sales,
    SUM(Profit) AS Total_Profit,
    AVG(Sales) AS Average_Sales,
    MAX(Sales) AS Highest_Sale,
    MIN(Sales) AS Lowest_Sale
FROM superstore;

-- Query 11: Create customer table
CREATE TABLE IF NOT EXISTS customers AS
SELECT DISTINCT
    "Customer.ID",
    "Customer.Name",
    Segment
FROM superstore;

-- Query 12: Create order table
CREATE TABLE IF NOT EXISTS orders AS
SELECT
    "Order.ID",
    "Customer.ID",
    "Order.Date",
    "Ship.Date",
    Sales,
    Profit,
    Region
FROM superstore;

-- Query 13
SELECT
    c."Customer.Name",
    c.Segment,
    o.Sales,
    o.Profit
FROM customers c
INNER JOIN orders o
ON c."Customer.ID" = o."Customer.ID"
LIMIT 10;

-- Query 14
SELECT
    c.Segment,
    SUM(o.Sales) AS Total_Sales,
    SUM(o.Profit) AS Total_Profit
FROM customers c
INNER JOIN orders o
ON c."Customer.ID" = o."Customer.ID"
GROUP BY c.Segment
ORDER BY Total_Sales DESC;

-- Query 15
SELECT
    "Product.Name",
    Sales
FROM superstore
WHERE Sales > (
    SELECT AVG(Sales)
    FROM superstore
)
ORDER BY Sales DESC
LIMIT 10;

-- Query 16
WITH Category_Profit AS (
    SELECT
        Category,
        SUM(Sales) AS Total_Sales,
        SUM(Profit) AS Total_Profit
    FROM superstore
    GROUP BY Category
)
SELECT
    Category,
    Total_Sales,
    Total_Profit
FROM Category_Profit
WHERE Total_Profit > 0
ORDER BY Total_Profit DESC;

-- Query 17
WITH Product_Sales AS (
    SELECT
        "Product.Name" AS Product_Name,
        SUM(Sales) AS Total_Sales
    FROM superstore
    GROUP BY "Product.Name"
)
SELECT
    Product_Name,
    Total_Sales,
    RANK() OVER (
        ORDER BY Total_Sales DESC
    ) AS Sales_Rank
FROM Product_Sales
LIMIT 10;
