-- Total Sales
SELECT SUM(Sales) AS Total_Sales FROM sales;

-- Total Profit
SELECT SUM(Profit) AS Total_Profit FROM sales;

-- Sales by Region
SELECT Region, SUM(Sales) AS Total_Sales
FROM sales
GROUP BY Region
ORDER BY Total_Sales DESC;

-- Monthly Sales Trend
SELECT 
    YEAR(Order_Date) AS Year,
    MONTH(Order_Date) AS Month,
    SUM(Sales) AS Monthly_Sales
FROM sales
GROUP BY Year, Month
ORDER BY Year, Month;

-- Top 10 Customers
SELECT Customer_Name, SUM(Sales) AS Total_Sales
FROM sales
GROUP BY Customer_Name
ORDER BY Total_Sales DESC
LIMIT 10;

-- Top 10 Products
SELECT Product_Name, SUM(Sales) AS Total_Sales
FROM sales
GROUP BY Product_Name
ORDER BY Total_Sales DESC
LIMIT 10;
