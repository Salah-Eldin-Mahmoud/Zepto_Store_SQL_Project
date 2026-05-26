drop Table if exists Zepto;

create table Zepto (
sku_id SERIAL PRIMARY KEY,
category VARCHAR(120),
name VARCHAR(150) NOT NULL,
mrp NUMERIC(8,2),
discountPercent NUMERIC(5,2),
availableQuantity INTEGER,
discountSpellingPrice NUMERIC(8,2),
wightInGms INTEGER,
outOfStock BOOLEAN,
quantity INTEGER
)

-- Data Exploration

-- Count of rows
SELECT COUNT(*) FROM zepto

-- Sample Data 
SELECT * FROM zepto 
LIMIT 10;

--  Null Values
SELECT * FROM zepto 
WHERE name IS NULL
OR
 category IS NULL
OR
 mrp IS NULL
OR
 discountpercent IS NULL
OR
 availablequantity IS NULL
OR
 discountedsellingprice IS NULL
OR
 weightingms IS NULL
OR
 outofstock IS NULL
OR
 quantity IS NULL;

--  Different product categories
SELECT DISTINCT category
FROM zepto
ORDER BY category;

--  Product out of stock VS in stock
SELECT outOfStock,COUNT(sku_id)
FROM zepto
GROUP BY outOfStock;

-- Product Names present multiple times
SELECT name, COUNT(sku_id) as "Number of SKUs"
FROM zepto
GROUP BY name
HAVING COUNT(sku_id) > 1
ORDER BY COUNT(sku_id) DESC

-- Data Cleaning

--  Product with price = 0 
SELECT * FROM zepto 
WHERE mrp = 0 OR discountedsellingprice = 0;

DELETE FROM zepto 
WHERE mrp = 0 OR discountedsellingprice = 0;

-- Convert paise to rupees
UPDATE zepto
SET mrp = mrp/100.0,
discountedsellingprice = discountedsellingprice/100.0
SELECT mrp,discountedsellingprice FROM zepto

-- Q1. Find the top 10 best-value products based on the discount percentage.
SELECT DISTINCT name, mrp, discountpercent
FROM zepto
ORDER BY discountpercent DESC
LIMIT 10;

--Q2.What are the Products with High MRP but Out of Stock
SELECT DISTINCT name, mrp, outOfStock
FROM zepto
WHERE outOfStock = TRUE and mrp >300
ORDER BY mrp DESC;

--Q3.Calculate Estimated Revenue for each category
SELECT category,
SUM(discountedSellingPrice * availableQuantity) as total_revenue
FROM zepto
GROUP BY category
ORDER BY total_revenue;

-- Q4. Find all products where MRP is greater than ₹500 and discount is less than 10%.
SELECT DISTINCT name,mrp, discountPercent
FROM zepto
WHERE mrp > 500 and discountPercent < 10
ORDER BY mrp DESC, discountPercent DESC;

-- Q5. Identify the top 5 categories offering the highest average discount percentage.
SELECT category, ROUND(AVG(discountPercent),2) as percent_avg
FROM zepto
GROUP BY category
ORDER BY percent_avg DESC
LIMIT 5;

-- Q6. Find the price per gram for products above 100g and sort by best value.
SELECT DISTINCT name, weightInGms, discountedSellingPrice, 
ROUND(discountedSellingPrice/weightInGms,2) as price_per_gram
FROM zepto
WHERE weightingms >= 100
ORDER BY price_per_gram DESC;

--Q7.Group the products into categories like Low, Medium, Bulk.
SELECT DISTINCT name, weightInGms
FROM zepto 
ORDER BY weightInGms DESC

SELECT DISTINCT name, weightInGms,
CASE WHEN  weightInGms < 1000 THEN 'LOW'
	WHEN  weightInGms < 5000 THEN 'MEDIUM'
	ELSE  'BULK'
	END AS weight_category 
FROM zepto;

--Q8.What is the Total Inventory Weight Per Category
SELECT  category,
SUM(weightInGms * availableQuantity) AS total_weight
FROM zepto
GROUP BY category
ORDER BY  total_weight 



