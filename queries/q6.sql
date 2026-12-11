SELECT *
FROM (
    SELECT seller_state, seller_id, s_price,DENSE_RANK() OVER (PARTITION BY seller_state  ORDER BY s_price DESC) as Rank
    FROM (
        SELECT  seller_state , s.seller_id , SUM(o.price) as s_price
        FROM order_items o
        JOIN sellers s 
            ON o.seller_id = s.seller_id
        JOIN orders od 
            ON o.order_id = od.order_id
        WHERE od.order_status = 'delivered'
        GROUP BY seller_state , s.seller_id
) as newFind
) as Ans
WHERE Rank <=3
ORDER BY seller_state, Rank

