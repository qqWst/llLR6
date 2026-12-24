SELECT r.title, a.name AS artist, l.name AS label, g.name AS genre, r.price
FROM records r
JOIN artists a ON a.artist_id = r.artist_id
JOIN labels  l ON l.label_id  = r.label_id
JOIN genres  g ON g.genre_id  = r.genre_id
ORDER BY r.release_year;