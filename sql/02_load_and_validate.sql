-- Load the cleaned CSV produced by src/clean_data.py and confirm the control totals.
-- Run the client with local infile enabled:  mysql --local-infile=1 -u <user> -p
USE retail_sales;

LOAD DATA LOCAL INFILE 'data/processed/sales_clean.csv'
INTO TABLE sales_orders
FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 LINES
(row_id, order_id, order_date, ship_date, ship_mode, customer_id, customer_name,
 segment, country, city, state, postal_code, region, product_id, category,
 sub_category, product_name, sales, quantity, discount, profit,
 order_year, order_month, delivery_days, @profit_margin)
SET profit_margin = NULLIF(@profit_margin, '');

-- Validation 1: row count must equal the cleaned file (9,994)
SELECT COUNT(*) AS row_count FROM sales_orders;

-- Validation 2: control totals must match the Python output and Power BI cards
SELECT ROUND(SUM(sales), 2)  AS total_sales,
       ROUND(SUM(profit), 2) AS total_profit,
       ROUND(100 * SUM(profit) / SUM(sales), 2) AS margin_pct
FROM sales_orders;
