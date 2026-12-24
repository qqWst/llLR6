SELECT c.full_name,
       c.email,
       COUNT(DISTINCT o.order_id)       AS orders_count,
       SUM(oi.quantity * oi.unit_price) AS total_spent
FROM customers c
JOIN orders      o  ON o.customer_id = c.customer_id
JOIN order_items oi ON oi.order_id   = o.order_id
JOIN records     r  ON r.record_id   = oi.record_id
JOIN genres      g  ON g.genre_id    = r.genre_id
WHERE g.name = $1
  AND o.status <> 'cancelled'
GROUP BY c.customer_id, c.full_name, c.email
ORDER BY total_spent DESC;