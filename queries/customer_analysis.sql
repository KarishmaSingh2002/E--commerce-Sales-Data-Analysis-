-- Customer segment analysis
SELECT
    customer_segment,
    COUNT(DISTINCT customer_id) AS total_customers,
    SUM(sales) AS total_revenue,
    SUM(profit) AS total_profit
FROM ecommerce_sales
GROUP BY customer_segment
ORDER BY total_revenue DESC;
