SELECT g.name AS genre, COUNT(r.record_id) AS records_count
FROM records r
RIGHT JOIN genres g ON g.genre_id = r.genre_id
GROUP BY g.name
ORDER BY records_count DESC;