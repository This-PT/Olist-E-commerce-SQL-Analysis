SELECT typ as delivery_status , ROUND(AVG(score),2) as avg_score
FROM (
    SELECT  CASE WHEN o.order_delivered_customer_date > o.order_estimated_delivery_date THEN 'late' ELSE 'on_time' END as typ , 
            r.review_score as score
    FROM orders o 
    JOIN reviews r
        ON o.order_id = r.order_id
    WHERE o.order_status = 'delivered' AND o.order_delivered_customer_date IS NOT NULL
) as new_format
GROUP BY delivery_status
