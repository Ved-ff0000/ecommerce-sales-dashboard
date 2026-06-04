SELECT
    category,
    SUM(price) AS revenue
FROM products
GROUP BY category
ORDER BY revenue DESC;

SELECT
    strftime('%Y-%m', order_date) AS month,
    SUM(price) AS revenue
FROM orders
GROUP BY month
ORDER BY month;

SELECT
    customer_id,
    SUM(price) AS total_spent
FROM orders
GROUP BY customer_id
ORDER BY total_spent DESC
LIMIT 10;