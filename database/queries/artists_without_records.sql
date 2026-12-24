SELECT a.name AS artist, a.country
FROM artists a
LEFT JOIN records r ON r.artist_id = a.artist_id
WHERE r.record_id IS NULL;