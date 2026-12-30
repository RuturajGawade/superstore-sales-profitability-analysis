-- ============================================================
-- PROJECT: SUPERSTORE SALES & PROFITABILITY ANALYSIS
-- DATABASE: PostgreSQL
-- TABLE: public.superstore
-- AUTHOR: Ruturaj Gawade
-- ============================================================


-- 1. OVERALL SALES AND PROFITABILITY
-- Business Question:
-- What is the overall sales and profitability performance?

SELECT
    COUNT(*) AS total_records,
    COUNT(DISTINCT order_id) AS total_orders,
    COUNT(DISTINCT customer_id) AS total_customers,
    ROUND(SUM(sales)::NUMERIC, 2) AS total_sales,
    ROUND(SUM(profit)::NUMERIC, 2) AS total_profit,
    ROUND(
        SUM(profit) * 100.0 / NULLIF(SUM(sales), 0),
        2
    ) AS profit_margin_percentage
FROM superstore;


-- 2. REGION-WISE PERFORMANCE
-- Business Question:
-- Which regions generate the highest sales and profit?

SELECT
    region,
    ROUND(SUM(sales)::NUMERIC, 2) AS total_sales,
    ROUND(SUM(profit)::NUMERIC, 2) AS total_profit,
    ROUND(
        SUM(profit) * 100.0 / NULLIF(SUM(sales), 0),
        2
    ) AS profit_margin
FROM superstore
GROUP BY region
ORDER BY total_sales DESC;


-- 3. CATEGORY-WISE PERFORMANCE
-- Business Question:
-- Which product categories perform best?

SELECT
    category,
    ROUND(SUM(sales)::NUMERIC, 2) AS total_sales,
    SUM(quantity) AS total_quantity,
    ROUND(SUM(profit)::NUMERIC, 2) AS total_profit,
    ROUND(
        SUM(profit) * 100.0 / NULLIF(SUM(sales), 0),
        2
    ) AS profit_margin
FROM superstore
GROUP BY category
ORDER BY total_sales DESC;


-- 4. SUB-CATEGORY PROFITABILITY
-- Business Question:
-- Which sub-categories generate the highest and lowest profit?

SELECT
    sub_category,
    ROUND(SUM(sales)::NUMERIC, 2) AS total_sales,
    ROUND(SUM(profit)::NUMERIC, 2) AS total_profit,
    ROUND(AVG(discount)::NUMERIC, 2) AS average_discount,
    ROUND(
        SUM(profit) * 100.0 / NULLIF(SUM(sales), 0),
        2
    ) AS profit_margin
FROM superstore
GROUP BY sub_category
ORDER BY total_profit DESC;


-- 5. MONTHLY SALES TRENDS
-- Business Question:
-- How do sales and profit change month by month?

SELECT
    EXTRACT(MONTH FROM order_date) AS month_number,
    TO_CHAR(order_date, 'Month') AS month_name,
    ROUND(SUM(sales)::NUMERIC, 2) AS total_sales,
    ROUND(SUM(profit)::NUMERIC, 2) AS total_profit
FROM superstore
GROUP BY
    EXTRACT(MONTH FROM order_date),
    TO_CHAR(order_date, 'Month')
ORDER BY month_number;


-- 6. YEARLY SALES PERFORMANCE
-- Business Question:
-- How does business performance change each year?

SELECT
    EXTRACT(YEAR FROM order_date) AS order_year,
    ROUND(SUM(sales)::NUMERIC, 2) AS total_sales,
    ROUND(SUM(profit)::NUMERIC, 2) AS total_profit,
    COUNT(DISTINCT order_id) AS total_orders
FROM superstore
GROUP BY EXTRACT(YEAR FROM order_date)
ORDER BY order_year;


-- 7. CUSTOMER SEGMENT ANALYSIS
-- Business Question:
-- Which customer segments contribute most to sales?

SELECT
    segment,
    COUNT(DISTINCT customer_id) AS total_customers,
    COUNT(DISTINCT order_id) AS total_orders,
    ROUND(SUM(sales)::NUMERIC, 2) AS total_sales,
    ROUND(SUM(profit)::NUMERIC, 2) AS total_profit
FROM superstore
GROUP BY segment
ORDER BY total_sales DESC;


-- 8. TOP 10 CUSTOMERS BY SALES
-- Business Question:
-- Who are the top 10 customers based on sales?

SELECT
    customer_id,
    customer_name,
    ROUND(SUM(sales)::NUMERIC, 2) AS total_sales,
    ROUND(SUM(profit)::NUMERIC, 2) AS total_profit,
    COUNT(DISTINCT order_id) AS total_orders
FROM superstore
GROUP BY customer_id, customer_name
ORDER BY total_sales DESC
LIMIT 10;


-- 9. DISCOUNT IMPACT ON PROFITABILITY
-- Business Question:
-- How does discounting affect sales and profit?

SELECT
    discount,
    COUNT(*) AS transaction_count,
    ROUND(SUM(sales)::NUMERIC, 2) AS total_sales,
    ROUND(SUM(profit)::NUMERIC, 2) AS total_profit,
    ROUND(AVG(profit)::NUMERIC, 2) AS average_profit
FROM superstore
GROUP BY discount
ORDER BY discount;


-- 10. LOSS-MAKING PRODUCTS
-- Business Question:
-- Which products generate an overall loss?

SELECT
    product_id,
    product_name,
    category,
    sub_category,
    ROUND(SUM(sales)::NUMERIC, 2) AS total_sales,
    ROUND(SUM(profit)::NUMERIC, 2) AS total_profit
FROM superstore
GROUP BY
    product_id,
    product_name,
    category,
    sub_category
HAVING SUM(profit) < 0
ORDER BY total_profit ASC;


-- ============================================================
-- END OF ANALYSIS
-- ============================================================
