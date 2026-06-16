-- ============================================================
-- ONLINE RETAIL SALES: DATA CLEANING & EXPLORATORY ANALYSIS
-- Author: Patricia Fagbola | AnalystLab Internship
-- ============================================================


-- ONLINE RETAIL SALES ANALYSIS
-- ------------------------------------------------------------

-- 1. Understanding the data
-- ------------------------------------------------------------
SELECT *
FROM online_retail
LIMIT 10;

SELECT COUNT(*)
FROM online_retail;


-- 2.DATA CLEANING
-- ------------------------------------------------------------

-- Handling duplicates
-- ------------------------------------------------------------
CREATE TABLE online_retail_1
LIKE online_retail;

INSERT online_retail_1
SELECT*
FROM online_retail;

SELECT*,
ROW_NUMBER() OVER(
  PARTITION BY  InvoiceNo,StockCode,Description,Quantity,InvoiceDate,UnitPrice,CustomerID,Country)AS row_num
FROM online_retail_1;

WITH duplicate_cte AS 
(
  SELECT*,
ROW_NUMBER() OVER(
  PARTITION BY  InvoiceNo,StockCode,Description,Quantity,InvoiceDate,UnitPrice,CustomerID,Country)AS row_num
FROM online_retail_1
)
SELECT *
FROM duplicate_cte
WHERE row_num > 1;

CREATE TABLE online_retail_2 (
  InvoiceNo VARCHAR(20),
  StockCode VARCHAR(20),
  `Description` TEXT,
  Quantity INT,
  InvoiceDate VARCHAR(30),
  UnitPrice DECIMAL(10,2),
  CustomerID VARCHAR(20),
  Country VARCHAR(100),
  row_num INT
  );

INSERT INTO online_retail_2
SELECT*,
ROW_NUMBER() OVER(
  PARTITION BY  InvoiceNo,StockCode,Description,Quantity,InvoiceDate,UnitPrice,CustomerID,Country)AS row_num
FROM online_retail_1;

SELECT *
FROM online_retail_2
WHERE row_num > 1
LIMIT 100;

DELETE
FROM online_retail_2
WHERE row_num > 1;

SELECT *
FROM online_retail_2
WHERE row_num > 1;


-- 5268 rows of duplicates values was found and properly handled.
-- ------------------------------------------------------------

-- Standardizing
-- ------------------------------------------------------------
SELECT *
FROM online_retail_2;

SELECT DISTINCT (country)
FROM online_retail_2;

SELECT TRIM(country)
FROM online_retail_2
LIMIT 10;

UPDATE online_retail_2
SET country = TRIM(country);

SELECT InvoiceDate,
STR_TO_DATE(InvoiceDate, '%m/%d/%Y  %H:%i')
FROM online_retail_2
LIMIT 10;

UPDATE online_retail_2
SET InvoiceDate = STR_TO_DATE(InvoiceDate, '%m/%d/%Y  %H:%i');

ALTER TABLE online_retail_2
MODIFY COLUMN InvoiceDate DATETIME;


-- Handling missing values
-- ------------------------------------------------------------
SELECT 
  SUM(CASE WHEN InvoiceNo IS NULL THEN 1 ELSE 0 END) AS InvoiceNo_nulls,	
  SUM(CASE WHEN StockCode IS NULL THEN 1 ELSE 0 END) AS StockCode_nulls,
  SUM(CASE WHEN Description IS NULL THEN 1 ELSE 0 END) AS Description_nulls,
  SUM(CASE WHEN Quantity IS NULL THEN 1 ELSE 0 END) AS Quantity_nulls,
  SUM(CASE WHEN InvoiceDate IS NULL THEN 1 ELSE 0 END) AS InvoiceDate_nulls,
  SUM(CASE WHEN UnitPrice IS NULL THEN 1 ELSE 0 END) AS UnitPrice_nulls,
  SUM(CASE WHEN CustomerID IS NULL THEN 1 ELSE 0 END) AS CustomerID_nulls,
  SUM(CASE WHEN Country IS NULL THEN 1 ELSE 0 END) AS Country_nulls
FROM online_retail_2;

SELECT
  SUM(CASE WHEN CustomerID IS NULL OR TRIM(CustomerID) = ''             
          THEN 1 ELSE 0 END) AS CustomerID_missing,
   SUM(CASE WHEN Description IS NULL OR TRIM(Description) = ''
   THEN 1 ELSE 0 END) AS Description_missing
FROM online_retail_2;

SELECT
  COUNT(*) AS total_rows,
  SUM(CASE WHEN CustomerID IS NULL OR TRIM(CustomerID) = ''             
          THEN 1 ELSE 0 END)/COUNT(*) *100 AS CustomerID_missing_pct,
   SUM(CASE WHEN Description IS NULL OR TRIM(Description) = ''
   THEN 1 ELSE 0 END)/COUNT(*) *100 AS Description_missing_pct
FROM online_retail_2;

UPDATE online_retail_2
SET Description ='Unknown product'
WHERE Description IS NULL 
OR TRIM(Description)= '';

SELECT
  SUM(CASE WHEN InvoiceDate IS NULL OR TRIM(InvoiceDate) = ''             
          THEN 1 ELSE 0 END)  AS InvoiceDate_missing,
   SUM(CASE WHEN Country IS NULL OR TRIM(Country) = ''
   THEN 1 ELSE 0 END) AS Country_missing
FROM online_retail_2;


-- Data validation
-- ------------------------------------------------------------
SELECT *
FROM online_retail_2
WHERE Quantity < 0
LIMIT 5;

SELECT COUNT(*)
 FROM online_retail_2
 WHERE Quantity	< 0
 AND UnitPrice = 0.00
 AND Description ='Unknown product'
 AND TRIM(CustomerID)='';

SELECT *
FROM online_retail_2
WHERE UnitPrice < 0
LIMIT 20;

SELECT *
FROM online_retail_2
WHERE Quantity = 0
LIMIT 20;

CREATE TABLE online_retail_clean AS
SELECT *
FROM online_retail_2
WHERE NOT (
     Quantity	< 0
 AND UnitPrice = 0.00
 AND Description ='Unknown product' OR Description = 'Adjust bad debt'
 AND TRIM(CustomerID)=''
);

SHOW TABLES;

ALTER TABLE online_retail_clean
 DROP COLUMN row_num;


-- 3. Exploratory Data Analysis
-- ------------------------------------------------------------
SELECT *
FROM online_retail_clean
LIMIT 10;


-- what is the life span of the dataset
-- ------------------------------------------------------------
SELECT
  MAX(InvoiceDate),
  MIN(InvoiceDate)
FROM online_retail_clean;


-- How many countries are served.
-- ------------------------------------------------------------
SELECT
  COUNT(DISTINCT Country)
FROM online_retail_clean;


-- what is the total number of unique customers
-- ------------------------------------------------------------
SELECT
  COUNT(DISTINCT CustomerID)
FROM online_retail_clean;


-- What is the sum of unique products sold
-- ------------------------------------------------------------
SELECT
  COUNT(DISTINCT Description)
FROM online_retail_clean;


-- REVENUE ANALYSIS
-- ------------------------------------------------------------

-- Total revenue
-- ------------------------------------------------------------
SELECT
 SUM(Quantity*UnitPrice) AS Revenue
FROM online_retail_clean;


-- What are the top 5 countries with the highest revenue.
-- ------------------------------------------------------------
SELECT
 Country,
 SUM(Quantity*UnitPrice) AS Revenue
FROM online_retail_clean
GROUP BY Country
ORDER BY Revenue DESC 
LIMIT 5;


-- What are the least 5 countries with the lowest revenue.
-- ------------------------------------------------------------
SELECT
 Country,
 SUM(Quantity*UnitPrice) AS Revenue
FROM online_retail_clean
GROUP BY Country
ORDER BY Revenue ASC 
LIMIT 5;


-- PRODUCT ANALYSIS
-- ------------------------------------------------------------

-- What are the top 10 revenue driving products
-- ------------------------------------------------------------
SELECT
 Description,
 SUM(Quantity*UnitPrice) AS Revenue
FROM online_retail_clean
GROUP BY Description	
ORDER BY Revenue DESC
LIMIT 10;


-- Top 10 most sold products
-- ------------------------------------------------------------
SELECT
 Description,
 SUM(Quantity) AS UnitSold
FROM online_retail_clean
GROUP BY Description	
ORDER BY UnitSold DESC
LIMIT 10;

SELECT
 Description,
 AVG(Quantity) AS Avg_UnitSold
FROM online_retail_clean
GROUP BY Description	
ORDER BY Avg_UnitSold DESC
LIMIT 10;


-- CUSTOMER ANALYSIS
-- ------------------------------------------------------------

-- Which customers contribute the most revenue
-- ------------------------------------------------------------
SELECT
 CustomerID,
 SUM(Quantity*UnitPrice) AS Revenue
FROM online_retail_clean
WHERE TRIM(CustomerID) !=''
GROUP BY CustomerID
ORDER BY Revenue DESC 
LIMIT 10;


-- Is the store retaining customers or not
-- ------------------------------------------------------------
SELECT
    CustomerType,
    COUNT(*) AS NumberOfCustomers
FROM (
    SELECT
        CustomerID,
        CASE
            WHEN COUNT(DISTINCT InvoiceNo) = 1
            THEN 'One-Time Customer'
            ELSE 'Repeat Customer'
        END AS CustomerType
    FROM online_retail
    WHERE CustomerID IS NOT NULL
    GROUP BY CustomerID
) AS customer_groups
GROUP BY CustomerType;


-- PERIODBASED ANALYSIS
-- ------------------------------------------------------------

-- How does revenue change across the year
-- ------------------------------------------------------------
SELECT
  MONTHNAME(InvoiceDate) AS Month,
  SUM(Quantity*UnitPrice) AS Revenue
FROM online_retail_clean
GROUP BY Month
ORDER BY Month;


-- Changes in order volume throughout the year
-- ------------------------------------------------------------
SELECT
  MONTH(InvoiceDate) AS month_no,
  MONTHNAME(InvoiceDate) AS Month,
  COUNT(DISTINCT InvoiceNo) AS Orders
FROM online_retail_clean
GROUP BY MONTH(InvoiceDate) ,
MONTHNAME(InvoiceDate) 
ORDER BY month_no;


-- Which days of the week have the highest sales activity
-- ------------------------------------------------------------
SELECT
  DAYNAME(InvoiceDate) AS Day,
  COUNT(*) AS Sales
FROM online_retail_clean
GROUP BY DAYOFWEEK(InvoiceDate), 
DAYNAME(InvoiceDate)
ORDER BY DAYOFWEEK(InvoiceDate);


-- COUNTRY ANALYSIS
-- ------------------------------------------------------------

-- Which countries place the most orders
-- ------------------------------------------------------------
SELECT Country,
  COUNT(DISTINCT InvoiceNo) AS Orders
FROM online_retail_clean
GROUP BY Country
ORDER BY Orders DESC;


-- What is the average revenue per each country
-- ------------------------------------------------------------
SELECT Country,
   AVG(Quantity*UnitPrice) AS Avg_revenue
FROM online_retail_clean
GROUP BY Country
ORDER BY Avg_revenue DESC;


-- 4. Visualisation
-- ------------------------------------------------------------

-- Monthly sales trend
-- ------------------------------------------------------------

-- Top products by revenue: This visualisation shows top generating products
-- ------------------------------------------------------------

-- Revenue by country: This visualization shows the distribution of revenue in the top 5 countries.
-- ------------------------------------------------------------

-- Repeat vs onetime customer: This shows the percentage of repeat customers vs onetime customers
-- ------------------------------------------------------------