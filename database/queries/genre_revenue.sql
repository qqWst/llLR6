SELECT g.name AS genre,
       SUM(oi.quantity)                 AS sold,
       SUM(oi.quantity * oi.unit_price) AS revenue
FROM order_items oi
JOIN orders  o ON o.order_id  = oi.order_id
JOIN records r ON r.record_id = oi.record_id
JOIN genres  g ON g.genre_id  = r.genre_id
WHERE o.status <> 'cancelled'
GROUP BY g.name
ORDER BY revenue DESC;