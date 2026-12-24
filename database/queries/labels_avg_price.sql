SELECT l.name AS label,
       COUNT(r.record_id)     AS records,
       ROUND(AVG(r.price), 2) AS avg_price
FROM labels l
JOIN records r ON r.label_id = l.label_id
GROUP BY l.name
HAVING AVG(r.price) > 2000
ORDER BY avg_price DESC;