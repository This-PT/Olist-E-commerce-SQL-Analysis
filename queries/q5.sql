SELECT  COUNT(*) as total, 
        SUM(n_orders > 1) AS repeat_customers,
        ROUND(SUM(n_orders > 1) * 100.0 / COUNT(*), 2) AS repeat_pct
FROM(
    SELECT  COUNT(customer_unique_id) AS n_orders 
    FROM orders o 
    JOIN customers c
        ON o.customer_id = c.customer_id
    WHERE o.order_status = 'delivered'
    GROUP BY customer_unique_id
) as newfind