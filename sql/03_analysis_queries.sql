-- Module 3: SQL analysis (MySQL 8+). One query per business question.
USE retail_sales;

-- Q1. Overall performance
SELECT ROUND(SUM(sales), 2)  AS total_sales,
       ROUND(SUM(profit), 2) AS total_profit,
       ROUND(100 * SUM(profit) / SUM(sales), 2) AS margin_pct,
       COUNT(DISTINCT order_id) AS orders
FROM sales_orders;

-- Q2. Sales, profit and margin by category
SELECT category,
       ROUND(SUM(sales), 2)  AS sales,
       ROUND(SUM(profit), 2) AS profit,
       ROUND(100 * SUM(profit) / SUM(sales), 2) AS margin_pct
FROM sales_orders
GROUP BY category
ORDER BY profit DESC;

-- Q3. Sales, profit and margin by region
SELECT region,
       ROUND(SUM(sales), 2)  AS sales,
       ROUND(SUM(profit), 2) AS profit,
       ROUND(100 * SUM(profit) / SUM(sales), 2) AS margin_pct
FROM sales_orders
GROUP BY region
ORDER BY margin_pct DESC;

-- Q4. Sales, profit and margin by customer segment
SELECT segment,
       ROUND(SUM(sales), 2)  AS sales,
       ROUND(SUM(profit), 2) AS profit,
       ROUND(100 * SUM(profit) / SUM(sales), 2) AS margin_pct
FROM sales_orders
GROUP BY segment
ORDER BY profit DESC;

-- Q5. Top 10 products by profit
SELECT product_name, ROUND(SUM(profit), 2) AS profit
FROM sales_orders
GROUP BY product_name
ORDER BY profit DESC
LIMIT 10;

-- Q6. Bottom 10 products by profit
SELECT product_name, ROUND(SUM(profit), 2) AS profit
FROM sales_orders
GROUP BY product_name
ORDER BY profit ASC
LIMIT 10;

-- Q7. Monthly sales trend
SELECT order_year, order_month,
       ROUND(SUM(sales), 2)  AS sales,
       ROUND(SUM(profit), 2) AS profit
FROM sales_orders
GROUP BY order_year, order_month
ORDER BY order_year, order_month;

-- Q8. Year-on-year sales growth (window function)
WITH yearly AS (
    SELECT order_year, SUM(sales) AS sales
    FROM sales_orders
    GROUP BY order_year
)
SELECT order_year,
       ROUND(sales, 2) AS sales,
       ROUND(100 * (sales - LAG(sales) OVER (ORDER BY order_year))
             / LAG(sales) OVER (ORDER BY order_year), 2) AS yoy_growth_pct
FROM yearly;

-- Q9. Average discount: profitable vs loss-making order lines (CASE)
SELECT CASE WHEN profit >= 0 THEN 'Profitable' ELSE 'Loss-making' END AS order_type,
       COUNT(*) AS order_lines,
       ROUND(AVG(discount) * 100, 2) AS avg_discount_pct
FROM sales_orders
GROUP BY order_type;

-- Q10. Profit by discount band (shows the loss above ~20% discount)
SELECT CASE
           WHEN discount = 0    THEN '0%'
           WHEN discount <= 0.1 THEN '1-10%'
           WHEN discount <= 0.2 THEN '11-20%'
           WHEN discount <= 0.3 THEN '21-30%'
           ELSE '>30%'
       END AS discount_band,
       COUNT(*) AS order_lines,
       ROUND(SUM(sales), 2)  AS sales,
       ROUND(SUM(profit), 2) AS profit
FROM sales_orders
GROUP BY discount_band
ORDER BY MIN(discount);

-- Q11. Loss-making sub-categories (HAVING)
SELECT sub_category, ROUND(SUM(profit), 2) AS profit
FROM sales_orders
GROUP BY sub_category
HAVING SUM(profit) < 0;

-- Q12. Rank sub-categories by profit within each category (RANK window function)
SELECT category, sub_category, ROUND(SUM(profit), 2) AS profit,
       RANK() OVER (PARTITION BY category ORDER BY SUM(profit) DESC) AS profit_rank
FROM sales_orders
GROUP BY category, sub_category
ORDER BY category, profit_rank;

-- Q13. Seasonality: average sales by calendar month across years
SELECT order_month, ROUND(AVG(monthly_sales), 2) AS avg_monthly_sales
FROM (
    SELECT order_year, order_month, SUM(sales) AS monthly_sales
    FROM sales_orders
    GROUP BY order_year, order_month
) m
GROUP BY order_month
ORDER BY order_month;
