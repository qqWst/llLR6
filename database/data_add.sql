-- data.sql: тестовые данные

INSERT INTO genres (name) VALUES
 ('Rock'), ('Jazz'), ('Hip-Hop'), ('Electronic'), ('Soul'), ('Ambient');

INSERT INTO artists (name, country) VALUES
 ('Pink Floyd', 'UK'), ('Miles Davis', 'USA'), ('Daft Punk', 'France'),
 ('Nas', 'USA'), ('Aretha Franklin', 'USA'), ('Radiohead', 'UK'),
 ('Brian Eno', 'UK'), ('Pharrell Williams', 'USA');

INSERT INTO labels (name, country) VALUES
 ('Harvest', 'UK'), ('Columbia', 'USA'), ('Parlophone', 'UK'),
 ('Atlantic', 'USA'), ('Def Jam', 'USA');

INSERT INTO suppliers (name, phone) VALUES
 ('VinylPro Distribution', '+7 495 111-22-33'),
 ('Retro Records Import',  '+7 812 222-33-44'),
 ('Global Vinyl Supply',   '+7 800 333-44-55');

INSERT INTO records (title, release_year, price, stock, artist_id, label_id, genre_id, supplier_id) VALUES
 ('The Dark Side of the Moon',             1973, 2500.00, 5, 1, 1, 1, 1),
 ('Kind of Blue',                          1959, 3200.00, 3, 2, 2, 2, 2),
 ('Random Access Memories',                2013, 2900.00, 4, 3, 2, 4, 1),
 ('Illmatic',                              1994, 2200.00, 6, 4, 5, 3, NULL),
 ('I Never Loved a Man the Way I Love You',1967, 1800.00, 2, 5, 4, 5, 2),
 ('OK Computer',                           1997, 2700.00, 0, 6, 3, 1, 1),
 ('OK Computer',                           1997, 2700.00, 1, 6, 3, 1, 2);  -- намеренный дубликат для запроса 8

INSERT INTO record_artists (record_id, artist_id, role) VALUES
 (3, 8, 'featuring');   -- Pharrell Williams участвует в Random Access Memories

INSERT INTO customers (full_name, email, phone) VALUES
 ('Иван Петров',      'ivan.petrov@mail.ru', '+7 900 100-20-30'),
 ('Мария Соколова',   'maria.s@mail.ru',     '+7 900 200-30-40'),
 ('Алексей Кузнецов', 'alex.k@mail.ru',      NULL),
 ('Ольга Смирнова',   'olga.s@mail.ru',      '+7 900 400-50-60'),
 ('Дмитрий Новиков',  'dmitry.n@mail.ru',    '+7 900 500-60-70');

INSERT INTO orders (order_date, status, customer_id) VALUES
 ('2025-01-10', 'paid',      1),
 ('2025-02-03', 'shipped',   2),
 ('2025-02-15', 'paid',      1),
 ('2025-03-01', 'cancelled', 3),
 ('2025-03-12', 'new',       5),
 ('2025-03-20', 'paid',      2);

INSERT INTO order_items (quantity, unit_price, order_id, record_id) VALUES
 (1, 2500.00, 1, 1),
 (1, 2200.00, 1, 4),
 (1, 3200.00, 2, 2),
 (2, 1800.00, 3, 5),
 (1, 2700.00, 4, 6),
 (1, 2900.00, 5, 3),
 (1, 3200.00, 6, 2),
 (1, 2700.00, 6, 6);