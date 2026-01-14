-- Sales and profit by product category
SELECT
    product_category,
    SUM(sales) AS total_sales,
    SUM(profit) AS total_profit
FROM ecommerce_sales
GROUP BY product_category
ORDER BY total_sales DESC;

-- Monthly sales trend
SELECT
    EXTRACT(YEAR FROM order_date) AS year,
    EXTRACT(MONTH FROM order_date) AS month,
    SUM(sales) AS monthly_sales
FROM ecommerce_sales
GROUP BY year, month
ORDER BY year, month;
