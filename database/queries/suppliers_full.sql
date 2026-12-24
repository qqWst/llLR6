SELECT s.name AS supplier, r.title
FROM suppliers s
FULL JOIN records r ON r.supplier_id = s.supplier_id
ORDER BY s.name, r.title;