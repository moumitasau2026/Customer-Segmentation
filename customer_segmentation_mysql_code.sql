-- Create Database
CREATE DATABASE customer_segmentation1;

-- Select Database
USE customer_segmentation1;

-- View Customer Data
SELECT *
FROM customer_segmentation_cleaned1
LIMIT 10;

-- Total Number of Records
SELECT COUNT(*) AS Total_Records
FROM customer_segmentation_cleaned1;

-- Category-wise Sales
SELECT
    Category,
    SUM(PurchaseAmountUSD) AS Total_Sales
FROM customer_segmentation_cleaned1
GROUP BY Category
ORDER BY Total_Sales DESC;

-- Discount Distribution
SELECT
    DiscountApplied,
    COUNT(*) AS Total_Purchases
FROM customer_segmentation_cleaned1
GROUP BY DiscountApplied;

-- Season-wise Sales
SELECT
    Season,
    SUM(PurchaseAmountUSD) AS Total_Sales
FROM customer_segmentation_cleaned1
GROUP BY Season
ORDER BY Total_Sales DESC;

-- Location-wise Sales
SELECT
    Location,
    SUM(PurchaseAmountUSD) AS Total_Sales
FROM customer_segmentation_cleaned1
GROUP BY Location
ORDER BY Total_Sales DESC;

-- Payment Method Analysis
SELECT
    PaymentMethod,
    COUNT(*) AS Total_Purchases,
    SUM(PurchaseAmountUSD) AS Total_Spending
FROM customer_segmentation_cleaned1
GROUP BY PaymentMethod
ORDER BY Total_Spending DESC;