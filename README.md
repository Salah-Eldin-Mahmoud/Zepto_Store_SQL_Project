🛒 Zepto Inventory Data Analysis (SQL Project)
📌 Overview

This project focuses on analyzing an e-commerce inventory dataset from Zepto using SQL. The goal is to explore product data, clean inconsistencies, and extract actionable business insights related to pricing, inventory, discounts, and category performance.

Through structured SQL queries, the dataset is transformed into meaningful insights that can support decision-making in pricing strategy, stock management, and revenue optimization.

📊 Dataset

The dataset used in this project contains detailed information about products including category, pricing, discounts, stock status, and inventory metrics.

It is sourced from Kaggle:
https://www.kaggle.com/datasets/palvinder2006/zepto-inventory-dataset/data

🧱 Database Schema

A relational table named zepto was created with the following structure:

sku_id (Primary Key)
category
name
mrp
discountPercent
availableQuantity
discountedSellingPrice
weightInGms
outOfStock
quantity
🔍 Project Workflow
1. Data Exploration
Checked total number of records
Viewed sample data
Identified null values
Analyzed product categories
Checked stock distribution
Detected duplicate product names
2. Data Cleaning
Removed invalid pricing records (MRP = 0 or selling price = 0)
Standardized currency values (converted from paise to rupees)
Ensured consistency across numeric fields
3. Data Analysis (SQL Insights)

Key business questions answered:

Best discount-based products
High-value products that are out of stock
Estimated revenue per category
High MRP but low discount products
Average discount by category
Price per gram analysis
Product weight segmentation (Low / Medium / Bulk)
Total inventory weight per category
📈 Key Insights
Some categories generate significantly higher estimated revenue than others
High-value products are often out of stock, indicating lost revenue opportunities
Discount strategies vary widely across categories
Weight-based segmentation helps in understanding product logistics and pricing efficiency
🧠 Skills Demonstrated
SQL (Data Analysis & Aggregation)
Data Cleaning & Preprocessing
Business Insight Generation
E-commerce Analytics Thinking
Inventory & Pricing Analysis
🚀 Conclusion

This project demonstrates how raw e-commerce data can be transformed into meaningful business insights using SQL. It highlights analytical thinking and real-world problem-solving skills relevant to data analyst roles.

📁 Dataset Link

https://www.kaggle.com/datasets/palvinder2006/zepto-inventory-dataset/data
