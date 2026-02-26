📊 Marketing Analytics SQL Project
🚀 Project Overview

This project analyzes marketing and sales performance using SQL on a dataset of 1000+ transactions.
The objective is to derive actionable business insights related to:

Customer segmentation (RFM Model)
Marketing channel ROI
Product performance
City-wise revenue contribution
Monthly revenue growth trends

This project simulates a real-world marketing analytics use case for consulting and business decision-making.

🗂 Dataset Information

File Name: marketing_analytics_dataset_1000_rows.xlsx
Records: 1000 transactions
Time Period: 2 Years
Cities: 7
Marketing Channels: 6
Products: 5

📌 Columns Description
Column Name	Description
order_id	Unique order identifier
customer_id	Unique customer identifier
order_date	Transaction date
city	Customer city
marketing_channel	Acquisition channel
product	Product purchased
quantity	Units purchased
price_per_unit	Selling price
discount	Discount applied
revenue	Net revenue (after discount)
campaign_spend	Marketing cost associated
🛠 Tools Used

SQL (MySQL / PostgreSQL compatible)
Excel (Data source)
Window Functions
Aggregate Functions
CASE Statements
Subqueries

📈 Business Problems & SQL Solutions
1️ Customer Segmentation – RFM Analysis

Goal: Identify high-value and low-value customers
Recency → Days since last purchase
Frequency → Number of orders
Monetary → Total revenue contribution

Impact:
Helps marketing team target premium customers and reduce churn.

2 Marketing Channel Performance

Goal: Evaluate which channel generates highest ROI
Metrics Calculated:

Total revenue per channel
Total campaign spend
Profit
ROI %

Business Insight:
Budget reallocation toward high-performing channels.

3️ Product Performance Analysis

Top-selling products
Revenue contribution by product
Units sold comparison

Impact:
Inventory & pricing optimization.

4️ City-wise Sales Analysis

Revenue by city
Average order value
Market penetration

Impact:
Geographic expansion strategy.

5️ Monthly Revenue Trend & Growth Rate

Used SQL Window Functions (LAG) to calculate:
Month-over-Month Growth %
Revenue trend pattern

Impact:
Forecasting and campaign timing decisions.

📊 Key Insights (Sample Findings Format)

Top 20% customers contributed majority of revenue.
Google Ads & Instagram generated highest ROI.
Product_C had highest revenue contribution.
Mumbai & Delhi were leading markets.
Revenue showed seasonal spikes during Q4.