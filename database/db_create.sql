-- schema.sql: создание таблиц магазина виниловых пластинок

-- Удаляем старые таблицы (нужно только при повторном запуске)
DROP TABLE IF EXISTS order_items, orders, customers, record_artists,
                     records, suppliers, labels, artists, genres CASCADE;

-- 1. Жанры
CREATE TABLE genres (
    genre_id  SERIAL PRIMARY KEY,                 -- первичный ключ, номер подставляется автоматически
    name      VARCHAR(50) NOT NULL UNIQUE         -- название жанра, не может повторяться
);

-- 2. Исполнители
CREATE TABLE artists (
    artist_id SERIAL PRIMARY KEY,
    name      VARCHAR(100) NOT NULL,
    country   VARCHAR(50)
);

-- 3. Лейблы
CREATE TABLE labels (
    label_id  SERIAL PRIMARY KEY,
    name      VARCHAR(100) NOT NULL,
    country   VARCHAR(50)
);

-- 4. Поставщики
CREATE TABLE suppliers (
    supplier_id SERIAL PRIMARY KEY,
    name        VARCHAR(100) NOT NULL,
    phone       VARCHAR(20)
);

-- 5. Пластинки
CREATE TABLE records (
    record_id    SERIAL PRIMARY KEY,
    title        VARCHAR(150) NOT NULL,
    release_year INT CHECK (release_year BETWEEN 1900 AND 2100),
    price        NUMERIC(10,2) NOT NULL CHECK (price >= 0),
    stock        INT NOT NULL DEFAULT 0 CHECK (stock >= 0),
    artist_id    INT NOT NULL REFERENCES artists(artist_id),    -- FK: основной исполнитель
    label_id     INT NOT NULL REFERENCES labels(label_id),      -- FK: лейбл
    genre_id     INT NOT NULL REFERENCES genres(genre_id),      -- FK: жанр
    supplier_id  INT REFERENCES suppliers(supplier_id)          -- FK: поставщик (может быть NULL)
);

-- 6. Доп. участники пластинок (связь N:M между records и artists)
CREATE TABLE record_artists (
    record_id INT REFERENCES records(record_id) ON DELETE CASCADE,
    artist_id INT REFERENCES artists(artist_id) ON DELETE CASCADE,
    role      VARCHAR(30) NOT NULL DEFAULT 'featuring',
    PRIMARY KEY (record_id, artist_id)                          -- составной ключ: пара не повторяется
);

-- 7. Клиенты
CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    full_name   VARCHAR(100) NOT NULL,
    email       VARCHAR(100) NOT NULL UNIQUE,
    phone       VARCHAR(20)
);

-- 8. Заказы
CREATE TABLE orders (
    order_id    SERIAL PRIMARY KEY,
    order_date  DATE NOT NULL DEFAULT CURRENT_DATE,
    status      VARCHAR(20) NOT NULL DEFAULT 'new'
                CHECK (status IN ('new', 'paid', 'shipped', 'cancelled')),
    customer_id INT NOT NULL REFERENCES customers(customer_id)  -- FK: клиент
);

-- 9. Позиции заказов (какие пластинки и сколько в каждом заказе)
CREATE TABLE order_items (
    item_id    SERIAL PRIMARY KEY,
    quantity   INT NOT NULL CHECK (quantity > 0),
    unit_price NUMERIC(10,2) NOT NULL,                          -- цена на момент покупки
    order_id   INT NOT NULL REFERENCES orders(order_id) ON DELETE CASCADE,
    record_id  INT NOT NULL REFERENCES records(record_id)
);