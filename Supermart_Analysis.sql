use bala;

-- Check missing values (NULL count per column)
SELECT
	SUM(CASE WHEN Order_Date IS NULL THEN 1 END) AS OrderDate_nulls,
    SUM(CASE WHEN Sales IS NULL THEN 1 END) AS Sales_nulls,
    SUM(CASE WHEN Profit IS NULL THEN 1 END) AS Profit_nulls
FROM supermart;


-- Sales & Profit Performance
-- Total Sales & Profit
SELECT 
    SUM(Sales) AS total_sales,
    SUM(Profit) AS total_profit
FROM supermart;


-- Average Sales & Profit per Order
SELECT 
    AVG(Sales) AS avg_sales,
    AVG(Profit) AS avg_profit
FROM supermart;


-- Category & Sub-category Analysis
-- Sales by Category
SELECT 
    Category,
    SUM(Sales) AS total_sales,
    SUM(Profit) AS total_profit
FROM supermart
GROUP BY Category
ORDER BY total_sales DESC;


-- Sales by Sub-category
SELECT 
    Sub_Category,
    SUM(Sales) AS total_sales,
    SUM(Profit) AS total_profit
FROM supermart
GROUP BY Sub_Category
ORDER BY total_sales DESC;


-- Most Profitable Sub-category
SELECT 
    Sub_Category,
    SUM(Profit) AS total_profit
FROM supermart
GROUP BY Sub_Category
ORDER BY total_profit DESC
LIMIT 5;


-- Customer Insights
-- Top 10 Customers (Sales)
SELECT 
    Customer_Name,
    SUM(Sales) AS total_sales
FROM supermart
GROUP BY Customer_Name
ORDER BY total_sales DESC
LIMIT 10;


-- Top 10 Customers (Profit)
SELECT 
    Customer_Name,
    SUM(Profit) AS total_profit
FROM supermart
GROUP BY Customer_Name
ORDER BY total_profit DESC
LIMIT 10;


-- Regional Analysis
-- Sales by Region
SELECT 
    Region,
    SUM(Sales) AS total_sales,
    SUM(Profit) AS total_profit
FROM supermart
GROUP BY Region
ORDER BY total_sales DESC;


-- Sales by State
SELECT 
    State,
    SUM(Sales) AS total_sales
FROM supermart
GROUP BY State
ORDER BY total_sales DESC;


-- Time-Series Analysis
-- Monthly Sales Trend
SELECT 
    DATE_FORMAT(Order_Date, '%Y-%m') AS month,
    SUM(Sales) AS monthly_sales
FROM supermart
GROUP BY month
ORDER BY month;


-- Yearly Sales Summary
SELECT 
    YEAR(Order_Date) AS year,
    SUM(Sales) AS total_sales,
    SUM(Profit) AS total_profit
FROM supermart
GROUP BY year
ORDER BY year;


-- Best Month for Sales
SELECT 
    DATE_FORMAT(Order_Date, '%Y-%m') AS month,
    SUM(Sales) AS monthly_sales
FROM supermart
GROUP BY month
ORDER BY monthly_sales DESC
LIMIT 1;


-- Discount Impact Analysis
-- Does discount reduce profit?
SELECT 
    Discount,
    AVG(Profit) AS avg_profit
FROM supermart
GROUP BY Discount
ORDER BY Discount;


-- Orders with high discount but low profit
SELECT 
    Sales,
    Profit,
    Discount
FROM supermart
WHERE Discount > 0.3 AND Profit < 0
ORDER BY Discount DESC;


-- Full Business Report Query
SELECT
    (SELECT SUM(Sales) FROM supermart) AS total_sales,
    (SELECT SUM(Profit) FROM supermart) AS total_profit,
    (SELECT COUNT(*) FROM supermart) AS total_orders,
    (SELECT COUNT(DISTINCT Customer_Name) FROM supermart) AS unique_customers,
    (SELECT Category FROM supermart GROUP BY Category ORDER BY SUM(Sales) DESC LIMIT 1) AS best_category,
    (SELECT Region FROM supermart GROUP BY Region ORDER BY SUM(Sales) DESC LIMIT 1) AS best_region;









