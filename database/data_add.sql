-- data.sql: тестовые данные

-- Жанры
INSERT INTO genres (name) VALUES
 ('Rock'), ('Jazz'), ('Hip-Hop'), ('Electronic'), ('Soul'), ('Ambient'), ('Classical');

-- Исполнители 
INSERT INTO artists (name, country) VALUES
 ('Pink Floyd', 'UK'), ('Daft Punk', 'France'), ('Radiohead', 'UK'),
 ('Pharrell Williams', 'USA'), ('Twenty One Pilots', 'USA'), ('Kanye West', 'USA'),
 ('Johann Sebastian Bach', 'Germany'), ('Wolfgang Amadeus Mozart', 'Austria'),
 ('Mikhail Glinka', 'Russia'),
 ('Jay Rock', 'USA'), ('Rihanna', 'USA'), ('Nicki Minaj', 'USA');

-- Лейблы
INSERT INTO labels (name, country) VALUES
 ('Harvest', 'UK'), ('Columbia', 'USA'), ('Parlophone', 'UK'),
 ('Atlantic', 'USA'), ('Def Jam', 'USA'),
 ('Fueled by Ramen', 'USA'), ('Deutsche Grammophon', 'Germany'), ('Melodiya', 'Russia');

-- Поставщики
INSERT INTO suppliers (name, phone) VALUES
 ('VinylPro Distribution', '+7 495 111-22-33'),
 ('Retro Records Import',  '+7 812 222-33-44'),
 ('Global Vinyl Supply',   '+7 800 333-44-55');

-- Пластинки
INSERT INTO records (title, release_year, price, stock, artist_id, label_id, genre_id, supplier_id) VALUES
 ('The Dark Side of the Moon',            1973, 2500.00, 5, 1, 1, 1, 1),
 ('Random Access Memories',               2013, 2900.00, 4, 2, 2, 4, 1),
 ('OK Computer',                          1997, 2700.00, 0, 3, 3, 1, 1),
 ('OK Computer',                          1997, 2700.00, 1, 3, 3, 1, 2),  -- duplicate
 ('Blurryface',                           2015, 2300.00, 4, 5, 6, 1, 3),
 ('My Beautiful Dark Twisted Fantasy',    2010, 2800.00, 3, 6, 5, 3, NULL),
 ('Brandenburg Concertos',                1965, 3100.00, 2, 7, 7, 7, 2),
 ('Requiem',                              1971, 2900.00, 3, 8, 7, 7, 2),
 ('Ruslan and Lyudmila',                  1978, 2600.00, 2, 9, 8, 7, 3);

-- Доп. участники (фиты): Pharrell Williams участвует в Random Access Memories
INSERT INTO record_artists (record_id, artist_id, role) VALUES
 (2, 4, 'featuring'), (6, 10, 'featuring'), (6, 11, 'featuring'), (6, 12, 'featuring');

-- Клиенты
INSERT INTO customers (full_name, email, phone) VALUES
 ('Иван Петров',      'ivan.petrov@mail.ru', '+7 900 100-20-30'),
 ('Мария Соколова',   'maria.s@mail.ru',     '+7 900 200-30-40'),
 ('Алексей Кузнецов', 'alex.k@mail.ru',      NULL),
 ('Ольга Смирнова',   'olga.s@mail.ru',      '+7 900 400-50-60'),
 ('Дмитрий Новиков',  'dmitry.n@mail.ru',    '+7 900 500-60-70');

-- Заказы
INSERT INTO orders (order_date, status, customer_id) VALUES
 ('2025-01-10', 'paid',      1),   -- заказ 1
 ('2025-02-03', 'shipped',   2),   -- заказ 2
 ('2025-02-15', 'paid',      1),   -- заказ 3
 ('2025-03-01', 'cancelled', 3),   -- заказ 4
 ('2025-03-12', 'new',       5),   -- заказ 5
 ('2025-03-20', 'paid',      2);   -- заказ 6

-- Позиции заказов
INSERT INTO order_items (quantity, unit_price, order_id, record_id) VALUES
 (1, 2500.00, 1, 1),   -- Dark Side of the Moon
 (1, 2300.00, 1, 5),   -- Blurryface
 (1, 3100.00, 2, 7),   -- Brandenburg Concertos
 (2, 2800.00, 3, 6),   -- My Beautiful Dark Twisted Fantasy, 2 шт.
 (1, 2700.00, 4, 3),   -- OK Computer (отменённый заказ)
 (1, 2900.00, 5, 2),   -- Random Access Memories
 (1, 2600.00, 6, 9),   -- Ruslan and Lyudmila
 (1, 2700.00, 6, 4);   -- OK Computer (дубликат)
