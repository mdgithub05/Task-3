-- Task-3: SQL Basics on Superstore Dataset

-- Step 1: Check first 10 rows
SELECT * FROM superstore
LIMIT 10;

-- Step 2: Filter Technology category
SELECT *
FROM superstore
WHERE Category = 'Technology';

-- Step 3: Filter West region
SELECT *
FROM superstore
WHERE Region = 'West';

-- Step 4: Sort by Sales descending
SELECT *
FROM superstore
ORDER BY Sales DESC;

-- Step 5: Top 10 highest sales
SELECT *
FROM superstore
ORDER BY Sales DESC
LIMIT 10;

-- Step 6: Category-wise total sales
SELECT Category, SUM(Sales) AS Total_Sales
FROM superstore
GROUP BY Category;

-- Step 7: Region-wise average profit
SELECT Region, AVG(Profit) AS Avg_Profit
FROM superstore
GROUP BY Region;

-- Step 8: Category-wise total orders
SELECT Category, COUNT(*) AS Total_Orders
FROM superstore
GROUP BY Category;

-- Step 9: Categories with total sales > 100000 (HAVING)
SELECT Category, SUM(Sales) AS Total_Sales
FROM superstore
GROUP BY Category
HAVING SUM(Sales) > 100000;

-- Step 10: Orders between date range
SELECT *
FROM superstore
WHERE Order_Date BETWEEN '2017-01-01' AND '2017-12-31';

-- Step 11: Customers whose name starts with 'A'
SELECT *
FROM superstore
WHERE Customer_Name LIKE 'A%';
