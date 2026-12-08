-- Module 3 (Step 3): create the database and table in MySQL
CREATE DATABASE IF NOT EXISTS retail_sales;
USE retail_sales;

DROP TABLE IF EXISTS sales_orders;

CREATE TABLE sales_orders (
    row_id         INT PRIMARY KEY,
    order_id       VARCHAR(20)  NOT NULL,
    order_date     DATE         NOT NULL,
    ship_date      DATE         NOT NULL,
    ship_mode      VARCHAR(20),
    customer_id    VARCHAR(20),
    customer_name  VARCHAR(100),
    segment        VARCHAR(20),
    country        VARCHAR(50),
    city           VARCHAR(60),
    state          VARCHAR(60),
    postal_code    VARCHAR(10),
    region         VARCHAR(20),
    product_id     VARCHAR(20),
    category       VARCHAR(30),
    sub_category   VARCHAR(30),
    product_name   VARCHAR(255),
    sales          DECIMAL(12,4),
    quantity       INT,
    discount       DECIMAL(4,2),
    profit         DECIMAL(12,4),
    order_year     INT,
    order_month    INT,
    delivery_days  INT,
    profit_margin  DECIMAL(10,6),
    INDEX idx_region (region),
    INDEX idx_category (category, sub_category),
    INDEX idx_order_date (order_date)
);
