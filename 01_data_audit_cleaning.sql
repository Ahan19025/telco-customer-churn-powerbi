CREATE DATABASE telco_churn_db;
USE telco_churn_db;

-- 1. Confirm total rows & unique customers (Check for duplicates)
SELECT 
    COUNT(*) AS total_rows,
    COUNT(DISTINCT customerID) AS unique_customers
FROM telco_churn;

-- 2. Find the dirty/blank TotalCharges rows yourself
SELECT customerID, tenure, MonthlyCharges, TotalCharges
FROM telco_churn
WHERE TRIM(TotalCharges) = '' OR TotalCharges IS NULL;

-- 1. Temporarily disable safe update mode (required by MySQL Workbench when updating without a Primary Key)
SET SQL_SAFE_UPDATES = 0;

-- 2. Replace blank spaces in TotalCharges with '0'
UPDATE telco_churn
SET TotalCharges = '0'
WHERE TRIM(TotalCharges) = '';

-- 3. Convert TotalCharges from TEXT to a proper numeric DECIMAL(10,2) column
ALTER TABLE telco_churn
MODIFY COLUMN TotalCharges DECIMAL(10, 2);

-- Check data types of the table
DESCRIBE telco_churn;

-- Confirm SUM works cleanly with 0 blanks left
SELECT 
    COUNT(*) AS total_rows,
    SUM(CASE WHEN TotalCharges IS NULL THEN 1 ELSE 0 END) AS null_count,
    ROUND(SUM(TotalCharges), 2) AS total_revenue
FROM telco_churn;