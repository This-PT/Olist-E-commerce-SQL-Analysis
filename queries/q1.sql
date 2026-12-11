SELECT DATE_TRUNC('month', order_purchase_timestamp) AS month,   -- show which month
       SUM(price) AS revenue
FROM orders a
JOIN order_items b  
    ON a.order_id = b.order_id
WHERE a.order_status = 'delivered'
GROUP BY month
ORDER BY month 