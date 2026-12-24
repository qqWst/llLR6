SELECT r.title, a.name AS artist, 'main' AS role
FROM records r
JOIN artists a ON a.artist_id = r.artist_id
WHERE a.name = $1
UNION
SELECT r.title, a.name AS artist, ra.role
FROM record_artists ra
JOIN records r ON r.record_id = ra.record_id
JOIN artists a ON a.artist_id = ra.artist_id
WHERE a.name = $1;