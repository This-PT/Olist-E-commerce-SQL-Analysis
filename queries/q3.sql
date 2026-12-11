SELECT c.customer_state as state ,ROUND(AVG(date_diff('day', o.order_purchase_timestamp, o.order_delivered_customer_date)),1) as avg_days
FROM orders o
JOIN customers c
    ON o.customer_id = c.customer_id
WHERE o.order_delivered_customer_date IS NOT NULL AND o.order_status = 'delivered'
GROUP BY c.customer_state
ORDER BY avg_days DESC