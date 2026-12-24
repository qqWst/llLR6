SELECT title, price
FROM records
WHERE price > (SELECT AVG(price) FROM records)
ORDER BY price DESC;