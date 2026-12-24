SELECT r.title,
       a.name AS artist,
       COUNT(*) AS copies,
       STRING_AGG(r.record_id::text, ', ') AS record_ids
FROM records r
JOIN artists a ON a.artist_id = r.artist_id
GROUP BY r.title, a.name
HAVING COUNT(*) > 1;