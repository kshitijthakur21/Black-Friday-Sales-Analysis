-- STEP 1 creating database
CREATE DATABASE BlackFriday;

-- Step 2 creating table
CREATE TABLE black_friday_data(
User_ID BIGINT,
Product_ID VARCHAR(20),
Gender VARCHAR(2),
Age VARCHAR(20),
Occupation INT,
City_Category VARCHAR(2),
Stay_In_Current_City_Years VARCHAR(5),
Marital_Status INT,
Product_Category_1 INT,
Product_Category_2 INT,
Product_Category_3 INT,
Purchase INT
);

-- Step 3 Importing CSV files using import wizard
-- Step 4 Checking if all rows imported
SELECT COUNT(*) FROM black_friday_data;

-- Step 5 Checking unique customers
SELECT COUNT(DISTINCT User_ID) FROM black_friday_data;

-- Step 6 Unique products
SELECT COUNT(DISTINCT Product_ID) FROM black_friday_data;

-- Missing value check table
SELECT SUM(Product_Category_2 IS NULL) AS Missing_PC2, SUM(Product_Category_3 IS NULL) AS Missing_PC3 FROM black_friday_data;

-- Checking gender distribution
SELECT Gender, COUNT(*) AS Total FROM black_friday_data GROUP BY Gender;

-- 
