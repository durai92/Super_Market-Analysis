CREATE DATABASE SupermarketDB;
GO

USE SupermarketDB;

CREATE TABLE supermarket_sales (
    Invoice_ID VARCHAR(30),
    Branch CHAR(1),
    City VARCHAR(50),
    Customer_type VARCHAR(20),
    Gender VARCHAR(10),
    Product_line VARCHAR(100),
    Unit_price DECIMAL(10,2),
    Quantity INT,
    Tax_5 DECIMAL(10,4),
    Total DECIMAL(10,4),
    Date DATE,
    Time TIME,
    Payment VARCHAR(20),
    cogs DECIMAL(10,2),
    gross_margin_percentage DECIMAL(10,6),
    gross_income DECIMAL(10,4),
    Rating DECIMAL(3,1)
);
 select * from supermarket_sales;

SELECT SUM(Total) AS Total_Revenue
FROM supermarket_sales;

SELECT SUM(gross_income) AS Total_Profit
FROM supermarket_sales;

SELECT Branch,
       ROUND(SUM(Total),2) AS Revenue
FROM supermarket_sales
GROUP BY Branch
ORDER BY Revenue DESC;

SELECT Product_line,
       ROUND(SUM(Total),2) AS Sales
FROM supermarket_sales
GROUP BY Product_line
ORDER BY Sales DESC;

SELECT Gender,
       ROUND(SUM(Total),2) AS Revenue
FROM supermarket_sales
GROUP BY Gender;

SELECT Payment,
       COUNT(*) AS Total_Transactions
FROM supermarket_sales
GROUP BY Payment
ORDER BY Total_Transactions DESC;

SELECT ROUND(AVG(Rating),2) AS Avg_Rating
FROM supermarket_sales;

SELECT MONTH(Date) AS Month_No,
       DATENAME(MONTH, Date) AS Month_Name,
       ROUND(SUM(Total),2) AS Revenue
FROM supermarket_sales
GROUP BY MONTH(Date), DATENAME(MONTH, Date)
ORDER BY Month_No;

SELECT City,
       ROUND(SUM(Total),2) AS Revenue
FROM supermarket_sales
GROUP BY City
ORDER BY Revenue DESC;

SELECT DATEPART(HOUR, Time) AS Sales_Hour,
       COUNT(*) AS Transactions
FROM supermarket_sales
GROUP BY DATEPART(HOUR, Time)
ORDER BY Transactions DESC;

SELECT Customer_type,
       ROUND(SUM(Total),2) AS Revenue,
       ROUND(
           SUM(Total) * 100.0 /
           (SELECT SUM(Total) FROM supermarket_sales),2
       ) AS Revenue_Percentage
FROM supermarket_sales
GROUP BY Customer_type;

SELECT TOP 1
       Product_line,
       ROUND(AVG(Rating),2) AS Avg_Rating
FROM supermarket_sales
GROUP BY Product_line
ORDER BY Avg_Rating DESC;


SELECT Branch,
       ROUND(SUM(gross_income),2) AS Profit
FROM supermarket_sales
GROUP BY Branch
ORDER BY Profit DESC;