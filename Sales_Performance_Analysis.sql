
CREATE DATABASE IF NOT EXISTS sales_performance;

USE sales_performance;

SELECT DATABASE();
---
CREATE TABLE IF NOT EXISTS sales (
    Order_ID VARCHAR(20) PRIMARY KEY,
    Order_Date DATE,
    Customer_ID VARCHAR(20),
    Customer_Segment VARCHAR(50),
    Region VARCHAR(30),
    City VARCHAR(50),
    Sales_Channel VARCHAR(30),
    Product VARCHAR(50),
    Category VARCHAR(50),
    Quantity INT,
    Unit_Price DECIMAL(12,2),
    Discount DECIMAL(5,2),
    Revenue DECIMAL(14,2),
    Cost DECIMAL(14,2),
    Profit DECIMAL(14,2),
    Payment_Method VARCHAR(30)
);
---
USE sales_performance;

SHOW TABLES;

DESCRIBE sales;
---
SELECT * FROM sales_performance.sales;
USE sales_performance;

SELECT COUNT(*) FROM sales;
---

SELECT
    SUM(Revenue) AS Total_Revenue,
    SUM(Cost) AS Total_Cost,
    SUM(Profit) AS Total_Profit,
    SUM(Quantity) AS Total_Quantity
FROM sales;

SELECT
    Region,
    SUM(Revenue) AS Total_Revenue,
    SUM(Profit) AS Total_Profit
FROM sales
GROUP BY Region
ORDER BY Total_Revenue DESC;

-- SECTION 5: PRODUCT ANALYSIS
SELECT
    Product,
    SUM(Quantity) AS Total_Quantity_Sold,
    SUM(Revenue) AS Total_Revenue,
    SUM(Profit) AS Total_Profit
FROM sales
GROUP BY Product
ORDER BY Total_Revenue DESC;
-- =========================================
-- MONTHLY SALES ANALYSIS
-- Analyse monthly revenue and profit
-- =========================================

SELECT
    MONTH(Order_Date) AS Month_Number,
    MONTHNAME(Order_Date) AS Month_Name,
    SUM(Revenue) AS Total_Revenue,
    SUM(Profit) AS Total_Profit
FROM sales
GROUP BY
    MONTH(Order_Date),
    MONTHNAME(Order_Date)
ORDER BY Month_Number;
-- =========================================
-- CUSTOMER ANALYSIS
-- Identify top revenue-generating customers
-- =========================================

SELECT
    Customer_ID,
    COUNT(Order_ID) AS Total_Orders,
    SUM(Revenue) AS Total_Revenue,
    SUM(Profit) AS Total_Profit
FROM sales
GROUP BY Customer_ID
ORDER BY Total_Revenue DESC;
-- =========================================
-- DISCOUNT ANALYSIS
-- Analyse the impact of discounts on profit
-- =========================================

SELECT
    Discount,
    COUNT(Order_ID) AS Total_Orders,
    SUM(Revenue) AS Total_Revenue,
    SUM(Profit) AS Total_Profit,
    AVG(Profit) AS Average_Profit
FROM sales
GROUP BY Discount
ORDER BY Discount;
-- =========================================
-- LOSS-MAKING ORDERS ANALYSIS
-- Identify orders with negative profit
-- =========================================

SELECT
    Order_ID,
    Order_Date,
    Customer_ID,
    Product,
    Region,
    Revenue,
    Cost,
    Profit
FROM sales
WHERE Profit < 0
ORDER BY Profit ASC;
-- Count the number of loss-making orders

SELECT
    COUNT(*) AS Loss_Making_Orders
FROM sales
WHERE Profit < 0;
-- =========================================
-- PROFIT MARGIN ANALYSIS
-- Calculate overall profit margin
-- =========================================

SELECT
    SUM(Revenue) AS Total_Revenue,
    SUM(Profit) AS Total_Profit,
    ROUND(
        (SUM(Profit) / NULLIF(SUM(Revenue), 0)) * 100,
        2
    ) AS Profit_Margin_Percentage
FROM sales;
-- =========================================
-- TOP 5 PRODUCTS ANALYSIS
-- Find the top 5 products by revenue
-- =========================================

SELECT
    Product,
    SUM(Quantity) AS Total_Quantity_Sold,
    SUM(Revenue) AS Total_Revenue,
    SUM(Profit) AS Total_Profit
FROM sales
GROUP BY Product
ORDER BY Total_Revenue DESC
LIMIT 5;
-- =========================================
-- SALES CHANNEL ANALYSIS
-- Compare revenue and profit by sales channel
-- =========================================

SELECT
    Sales_Channel,
    COUNT(Order_ID) AS Total_Orders,
    SUM(Quantity) AS Total_Quantity_Sold,
    SUM(Revenue) AS Total_Revenue,
    SUM(Profit) AS Total_Profit
FROM sales
GROUP BY Sales_Channel
ORDER BY Total_Revenue DESC;
-- =========================================
-- CUSTOMER SEGMENT ANALYSIS
-- Compare business performance by customer segment
-- =========================================

SELECT
    Customer_Segment,
    COUNT(DISTINCT Customer_ID) AS Total_Customers,
    COUNT(Order_ID) AS Total_Orders,
    SUM(Revenue) AS Total_Revenue,
    SUM(Profit) AS Total_Profit
FROM sales
GROUP BY Customer_Segment
ORDER BY Total_Revenue DESC;
-- =========================================
-- CITY-WISE SALES ANALYSIS
-- Compare sales performance across cities
-- =========================================

SELECT
    City,
    Region,
    COUNT(Order_ID) AS Total_Orders,
    SUM(Revenue) AS Total_Revenue,
    SUM(Profit) AS Total_Profit
FROM sales
GROUP BY City, Region
ORDER BY Total_Revenue DESC;
-- =========================================
-- SECTION 15: PAYMENT METHOD ANALYSIS
-- Objective: Analyse revenue by payment method
-- =========================================

SELECT
    Payment_Method,
    COUNT(Order_ID) AS Total_Orders,
    SUM(Revenue) AS Total_Revenue,
    SUM(Profit) AS Total_Profit,
    ROUND(AVG(Revenue), 2) AS Average_Order_Revenue
FROM sales
GROUP BY Payment_Method
ORDER BY Total_Revenue DESC;
-- =========================================
-- AVERAGE ORDER VALUE ANALYSIS
-- Calculate average revenue per order
-- =========================================

SELECT
    COUNT(Order_ID) AS Total_Orders,
    SUM(Revenue) AS Total_Revenue,
    ROUND(
        SUM(Revenue) / NULLIF(COUNT(Order_ID), 0),
        2
    ) AS Average_Order_Value
FROM sales;
-- =========================================
-- QUARTER-WISE SALES ANALYSIS
-- Compare revenue and profit across quarters
-- =========================================


-- Quarterly Sales Analysis

SELECT
    QUARTER(Order_Date) AS Quarter_Number,

    CONCAT('Q', QUARTER(Order_Date)) AS Quarter_Name,

    SUM(Revenue) AS Total_Revenue,

    SUM(Profit) AS Total_Profit,

    COUNT(Order_ID) AS Total_Orders

FROM sales

GROUP BY
    QUARTER(Order_Date),
    CONCAT('Q', QUARTER(Order_Date))

ORDER BY Quarter_Number;

-- =========================================
-- CATEGORY-WISE SALES ANALYSIS
-- Compare revenue and profit by category
-- =========================================

SELECT
    Category,
    COUNT(Order_ID) AS Total_Orders,
    SUM(Quantity) AS Total_Quantity_Sold,
    SUM(Revenue) AS Total_Revenue,
    SUM(Profit) AS Total_Profit,
    ROUND(AVG(Profit), 2) AS Average_Profit
FROM sales
GROUP BY Category
ORDER BY Total_Revenue DESC;


-- =========================================
-- REVENUE CLASSIFICATION
-- Categorize orders based on revenue
-- =========================================

SELECT
    Order_ID,
    Product,
    Revenue,

    CASE
        WHEN Revenue >= 50000 THEN 'High Revenue'
        WHEN Revenue >= 20000 THEN 'Medium Revenue'
        ELSE 'Low Revenue'
    END AS Revenue_Category

FROM sales
ORDER BY Revenue DESC;
-- Count orders in each revenue category

SELECT
    CASE
        WHEN Revenue >= 50000 THEN 'High Revenue'
        WHEN Revenue >= 20000 THEN 'Medium Revenue'
        ELSE 'Low Revenue'
    END AS Revenue_Category,

    COUNT(*) AS Total_Orders,
    SUM(Revenue) AS Total_Revenue

FROM sales
GROUP BY Revenue_Category
ORDER BY Total_Revenue DESC;

-- =========================================
-- PROFIT CLASSIFICATION
-- Categorize orders based on profit
-- =========================================

SELECT
    Order_ID,
    Product,
    Revenue,
    Profit,

    CASE
        WHEN Profit > 10000 THEN 'High Profit'
        WHEN Profit > 0 THEN 'Low Profit'
        WHEN Profit = 0 THEN 'No Profit'
        ELSE 'Loss'
    END AS Profit_Category

FROM sales
ORDER BY Profit DESC;

-- Count orders by profit category

SELECT
    CASE
        WHEN Profit > 10000 THEN 'High Profit'
        WHEN Profit > 0 THEN 'Low Profit'
        WHEN Profit = 0 THEN 'No Profit'
        ELSE 'Loss'
    END AS Profit_Category,

    COUNT(*) AS Total_Orders,
    SUM(Profit) AS Total_Profit

FROM sales
GROUP BY Profit_Category
ORDER BY Total_Profit DESC;
-- =========================================
-- PRODUCT RANKING ANALYSIS
-- Rank products based on total revenue
-- =========================================

SELECT
    Product,
    Total_Revenue,

    RANK() OVER (
        ORDER BY Total_Revenue DESC
    ) AS Revenue_Rank

FROM (
    SELECT
        Product,
        SUM(Revenue) AS Total_Revenue
    FROM sales
    GROUP BY Product
) AS Product_Sales;

-- Compare RANK and DENSE_RANK

SELECT
    Product,
    Total_Revenue,

    RANK() OVER (
        ORDER BY Total_Revenue DESC
    ) AS Product_Rank,

    DENSE_RANK() OVER (
        ORDER BY Total_Revenue DESC
    ) AS Dense_Product_Rank

FROM (
    SELECT
        Product,
        SUM(Revenue) AS Total_Revenue
    FROM sales
    GROUP BY Product
) AS Product_Sales;

-- =========================================
-- CATEGORY-WISE PRODUCT RANKING
-- Rank products within each category
-- =========================================

SELECT
    Category,
    Product,
    Total_Revenue,

    RANK() OVER (
        PARTITION BY Category
        ORDER BY Total_Revenue DESC
    ) AS Product_Rank

FROM (
    SELECT
        Category,
        Product,
        SUM(Revenue) AS Total_Revenue
    FROM sales
    GROUP BY Category, Product
) AS Category_Sales

ORDER BY Category, Product_Rank;


-- Monthly Revenue and Month-on-Month Growth

USE sales_performance;
WITH Monthly_Sales AS (
    SELECT
        YEAR(Order_Date) AS Sales_Year,
        MONTH(Order_Date) AS Month_Number,
        MAX(MONTHNAME(Order_Date)) AS Month_Name,
        SUM(Revenue) AS Total_Revenue
    FROM sales
    GROUP BY
        YEAR(Order_Date),
        MONTH(Order_Date)
)

SELECT
    Sales_Year,
    Month_Number,
    Month_Name,
    Total_Revenue,

    LAG(Total_Revenue) OVER (
        PARTITION BY Sales_Year
        ORDER BY Month_Number
    ) AS Previous_Month_Revenue,

    Total_Revenue -
    LAG(Total_Revenue) OVER (
        PARTITION BY Sales_Year
        ORDER BY Month_Number
    ) AS Revenue_Change

FROM Monthly_Sales
ORDER BY Sales_Year, Month_Number;

-- Year-wise Sales Performance Analysis 
USE sales_performance;
SELECT
    YEAR(Order_Date) AS Sales_Year,

    SUM(Revenue) AS Total_Revenue,

    SUM(Profit) AS Total_Profit,

    (SUM(Profit) / SUM(Revenue)) * 100
        AS Profit_Margin_Percentage

FROM sales

GROUP BY YEAR(Order_Date)

ORDER BY Sales_Year;

-- =========================================
-- BEST AND WORST PERFORMING PRODUCTS
-- Rank products based on total revenue
-- =========================================

SELECT
    Product,
    SUM(Quantity) AS Total_Quantity_Sold,
    ROUND(SUM(Revenue), 2) AS Total_Revenue,
    ROUND(SUM(Profit), 2) AS Total_Profit,

    CASE
        WHEN SUM(Revenue) = (
            SELECT MAX(Product_Revenue)
            FROM (
                SELECT SUM(Revenue) AS Product_Revenue
                FROM sales
                GROUP BY Product
            ) AS Product_Totals
        ) THEN 'Best Performing'

        WHEN SUM(Revenue) = (
            SELECT MIN(Product_Revenue)
            FROM (
                SELECT SUM(Revenue) AS Product_Revenue
                FROM sales
                GROUP BY Product
            ) AS Product_Totals
        ) THEN 'Lowest Performing'

        ELSE 'Other Products'
    END AS Product_Performance

FROM sales
GROUP BY Product
ORDER BY Total_Revenue DESC;


-- =========================================
-- REGION-WISE PRODUCT PERFORMANCE
-- Analyze product sales across regions
-- =========================================

SELECT
    Region,
    Product,
    SUM(Quantity) AS Total_Quantity_Sold,
    ROUND(SUM(Revenue), 2) AS Total_Revenue,
    ROUND(SUM(Profit), 2) AS Total_Profit

FROM sales

GROUP BY Region, Product

ORDER BY Region, Total_Revenue DESC;


-- =========================================
-- HIGH-VALUE CUSTOMER ANALYSIS
-- Identify the top 10 customers by revenue
-- =========================================

SELECT
    Customer_ID,
    Customer_Segment,
    COUNT(Order_ID) AS Total_Orders,
    ROUND(SUM(Revenue), 2) AS Total_Revenue,
    ROUND(SUM(Profit), 2) AS Total_Profit,
    ROUND(AVG(Revenue), 2) AS Average_Order_Revenue

FROM sales

GROUP BY Customer_ID, Customer_Segment

ORDER BY Total_Revenue DESC

LIMIT 10;
-- =========================================
-- REPEAT CUSTOMER ANALYSIS
-- Identify returning customers
-- =========================================

SELECT
    Customer_ID,
    COUNT(Order_ID) AS Total_Orders,
    ROUND(SUM(Revenue), 2) AS Total_Revenue,
    ROUND(SUM(Profit), 2) AS Total_Profit

FROM sales

GROUP BY Customer_ID

HAVING COUNT(Order_ID) > 1

ORDER BY Total_Orders DESC;

-- =========================================
-- TOP 5 CITIES BY REVENUE
-- Identify the strongest sales markets
-- =========================================

SELECT
    City,
    Region,
    COUNT(Order_ID) AS Total_Orders,
    ROUND(SUM(Revenue), 2) AS Total_Revenue,
    ROUND(SUM(Profit), 2) AS Total_Profit

FROM sales

GROUP BY City, Region

ORDER BY Total_Revenue DESC

LIMIT 5;

-- =========================================
-- DATA QUALITY - MISSING VALUES
-- Check for missing important data
-- =========================================

SELECT
    COUNT(*) AS Total_Rows,

    SUM(Order_ID IS NULL) AS Missing_Order_ID,
    SUM(Order_Date IS NULL) AS Missing_Order_Date,
    SUM(Customer_ID IS NULL) AS Missing_Customer_ID,
    SUM(Product IS NULL) AS Missing_Product,
    SUM(Region IS NULL) AS Missing_Region,
    SUM(Revenue IS NULL) AS Missing_Revenue,
    SUM(Profit IS NULL) AS Missing_Profit

FROM sales;

-- =========================================
-- DATA QUALITY - DUPLICATE ORDERS
-- Identify duplicate Order_ID values
-- =========================================

SELECT
    Order_ID,
    COUNT(*) AS Duplicate_Count

FROM sales

GROUP BY Order_ID

HAVING COUNT(*) > 1;


-- =========================================
-- FINAL BUSINESS PERFORMANCE SUMMARY
-- Calculate overall business KPIs
-- =========================================

SELECT

    COUNT(Order_ID) AS Total_Orders,

    COUNT(DISTINCT Customer_ID) AS Total_Customers,

    COUNT(DISTINCT Product) AS Total_Products,

    ROUND(SUM(Revenue), 2) AS Total_Revenue,

    ROUND(SUM(Cost), 2) AS Total_Cost,

    ROUND(SUM(Profit), 2) AS Total_Profit,

    SUM(Quantity) AS Total_Quantity_Sold,

    ROUND(
        SUM(Profit) / NULLIF(SUM(Revenue), 0) * 100,
        2
    ) AS Profit_Margin_Percentage,

    ROUND(
        SUM(Revenue) / NULLIF(COUNT(Order_ID), 0),
        2
    ) AS Average_Order_Value

FROM sales;
