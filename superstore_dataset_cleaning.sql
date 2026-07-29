
-- View the original dataset 
SELECT *
FROM superstore;
 
-- Create a duplicate table for data cleaning
CREATE TABLE superstore2
LIKE superstore;

-- Verify the new table was created
SELECT *
FROM superstore2;

-- Copy all data into the duplicate table
INSERT INTO superstore2
SELECT *
FROM superstore;

-- Confirm the data was copied successfully
SELECT *
FROM superstore2;



-- Identify potential duplicate records using ROW_NUMBER()
SELECT * , 
ROW_NUMBER() OVER(PARTITION BY `order id` , `order date` , `ship date` , `ship mode` , `customer id` , `customer name` , `segment` , `country` , `city` , `state` , `postal code` , `region` , `product id` , `category` , `product name` , `sales` , `quantity` , `discount` , `profit` ) AS row_num
FROM superstore2;



-- Create a common Table Expression (CTE) to isolate duplicates
WITH duplicate_cte AS
(
SELECT * ,
ROW_NUMBER() OVER(PARTITION BY `order id` , `order date` , `ship date` , `ship mode` , `customer id` , `customer name` , `segment` , `country` , `city` , `state` , `postal code` , `region` , `product id` , `category` , `product name` , `sales` , `quantity` , `discount` , `profit` ) AS row_num
FROM superstore2
)
SELECT *
FROM duplicate_cte
WHERE row_num > 1;



-- Create a new table with an additional row_num column for duplicate tracking 
CREATE TABLE `superstore3` (
  `Row ID` int DEFAULT NULL,
  `Order ID` text,
  `Order Date` text,
  `Ship Date` text,
  `Ship Mode` text,
  `Customer ID` text,
  `Customer Name` text,
  `Segment` text,
  `Country` text,
  `City` text,
  `State` text,
  `Postal Code` int DEFAULT NULL,
  `Region` text,
  `Product ID` text,
  `Category` text,
  `Sub-Category` text,
  `Product Name` text,
  `Sales` double DEFAULT NULL,
  `Quantity` int DEFAULT NULL,
  `Discount` double DEFAULT NULL,
  `Profit` double DEFAULT NULL,
  `row_num` INT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


-- Verify duplicate record using the row_num column
SELECT *
FROM superstore3
WHERE row_num > 1;


-- populate the new table with data and assign row numbers for duplicate identification
INSERT INTO superstore3
SELECT * ,
ROW_NUMBER() OVER(PARTITION BY `order id` , `order date` , `ship date` , `ship mode` , `customer id` , `customer name` , `segment` , `country` , `city` , `state` , `postal code` , `region` , `product id` , `category` , `product name` , `sales` , `quantity` , `discount` , `profit` ) AS row_num
FROM superstore2;


-- Remove duplicate records, keeping only the first occurrence
DELETE 
FROM superstore3
WHERE row_num > 1;

-- Verify that duplicate records have been removed
SELECT *
FROM superstore3;



-- Preview the conversion of the Order Date column with the converted DATE values
SELECT `order date` , STR_TO_DATE( `order date` , '%m/%d/%Y')
FROM superstore3;

-- Update the Order Date column with the converted DATE values
UPDATE superstore3
SET `order date` = STR_TO_DATE( `order date` , '%m/%d/%Y');



-- Preview the conversion of the Order Date column with the converted DATE values
SELECT `ship date` , STR_TO_DATE( `ship date` , '%m/%d/%Y')
FROM superstore3;

-- Update the Order Date column with the converted DATE values
UPDATE superstore3
SET `ship date` = STR_TO_DATE( `ship date` , '%m/%d/%Y');


-- Check for NULL and blank values
-- No NULL or blank values detected



-- Change the data type of the Order Date column to DATE
ALTER TABLE superstore3
MODIFY COLUMN `order date` DATE;


-- Change the data type of the Order Date column to DATE
ALTER TABLE superstore3
MODIFY COLUMN `ship date` DATE;


-- verify the data columns was converted successfully
SELECT *
FROM superstore3;


-- Remove the temporary row_num column used for duplicate detection
ALTER TABLE superstore3
DROP COLUMN row_num;

-- Review the final cleaned dataset
SELECT *
FROM superstore3;
















