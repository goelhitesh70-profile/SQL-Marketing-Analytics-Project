========== A marketing firm wants to ===========
Identify high-value customers
Evaluate marketing channel performance
Improve ROI
Track monthly growth
Analyze product & city performance

===== Create Database =========
CREATE DATABASE marketing_project;
USE marketing_project;

====== Create Table ==========
CREATE TABLE marketing_data (
order_id INT,
customer_id INT,
order_date DATE,
city VARCHAR(50),
marketing_channel VARCHAR(50),
product VARCHAR(50),
quantity INT,
price_per_unit DECIMAL(10,2),
discount DECIMAL(10,2),
revenue DECIMAL(10,2),
campaign_spend DECIMAL(10,2)
);

Select * from marketing_data;

======== Analysis queries ======== 
-- Total Revenue & Orders
SELECT 
COUNT(order_id) AS total_orders,
SUM(revenue) AS total_revenue
FROM marketing_data;

--- Top 5 Customers by Revenue
SELECT 
customer_id,
SUM(revenue) AS total_spent
FROM marketing_data
GROUP BY customer_id
ORDER BY total_spent DESC
LIMIT 5;

--- RFM Analysis (Recency, Frequency, Monetary) ---
SELECT 
customer_id,
DATEDIFF(CURDATE(), MAX(order_date)) AS recency,
COUNT(order_id) AS frequency,
SUM(revenue) AS monetary
FROM marketing_data
GROUP BY customer_id
ORDER BY monetary DESC;


--- Marketing Channel performance ---- 
SELECT 
marketing_channel,
COUNT(order_id) AS total_orders,
SUM(revenue) AS total_revenue,
SUM(campaign_spend) AS total_spend,
(SUM(revenue) - SUM(campaign_spend)) AS profit
FROM marketing_data
GROUP BY marketing_channel
ORDER BY total_revenue DESC;

--- ROI % --- 
SELECT 
marketing_channel,
ROUND((SUM(revenue) - SUM(campaign_spend)) / SUM(campaign_spend) * 100,2) AS ROI_percentage
FROM marketing_data
GROUP BY marketing_channel;

--- City-wise Performance ---
SELECT 
city,
SUM(revenue) AS total_revenue,
AVG(revenue) AS avg_order_value
FROM marketing_data
GROUP BY city
ORDER BY total_revenue DESC;

--- Product Analysis ---
SELECT 
product,
SUM(quantity) AS total_units_sold,
SUM(revenue) AS total_revenue
FROM marketing_data
GROUP BY product
ORDER BY total_revenue DESC;

--- Monthly Revenue trend ---
SELECT 
MONTH(order_date) AS month,
SUM(revenue) AS monthly_revenue
FROM marketing_data
GROUP BY MONTH(order_date)
ORDER BY month;

--- Growth Rate Calculation (Advanced) ---
SELECT 
month,
monthly_revenue,
LAG(monthly_revenue) OVER (ORDER BY month) AS prev_month,
ROUND(
    (monthly_revenue - LAG(monthly_revenue) OVER (ORDER BY month)) 
    / LAG(monthly_revenue) OVER (ORDER BY month) * 100,2
) AS growth_percentage
FROM (
    SELECT 
    MONTH(order_date) AS month,
    SUM(revenue) AS monthly_revenue
    FROM marketing_data
    GROUP BY MONTH(order_date)
) AS monthly_data;






