SELECT t.product_category_name_english as category ,SUM(price) AS revenue
FROM order_items a
JOIN products b  
    ON a.product_id = b.product_id
JOIN orders o 
    ON a.order_id = o.order_id
JOIN category_translation t
    ON b.product_category_name = t.product_category_name
WHERE o.order_status = 'delivered'
GROUP BY category
ORDER BY revenue DESC
LIMIT 10