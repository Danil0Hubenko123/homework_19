-- ДЗ7 — Тема 7: Додаткові вбудовані SQL функції. Робота з часом
-- База даних: northwind, таблиця: orders
-- Колонка з датою: order_date (тип DATETIME)

USE northwind;

-- =============================================================
-- Завдання 1
-- Витягти з order_date рік, місяць і число
-- Вивести: id, order_date, year, month, day
-- =============================================================
SELECT
    id,
    order_date,
    YEAR(order_date)  AS year,
    MONTH(order_date) AS month,
    DAY(order_date)   AS day
FROM orders;


-- =============================================================
-- Завдання 2
-- Додати до order_date один день
-- =============================================================
SELECT
    id,
    order_date,
    DATE_ADD(order_date, INTERVAL 1 DAY) AS date_plus_one_day
FROM orders;


-- =============================================================
-- Завдання 3
-- Кількість секунд з початку відліку (UNIX timestamp)
-- =============================================================
SELECT
    id,
    order_date,
    UNIX_TIMESTAMP(order_date) AS timestamp
FROM orders;


-- =============================================================
-- Завдання 4
-- Рядки з order_date між 1996-07-10 00:00:00 та 1996-10-08 00:00:00
-- =============================================================
SELECT COUNT(*) AS row_count
FROM orders
WHERE order_date BETWEEN '1996-07-10 00:00:00' AND '1996-10-08 00:00:00';


-- =============================================================
-- Завдання 5
-- Вивести id, order_date та JSON-об'єкт {"id": ..., "date": ...}
-- =============================================================
SELECT
    id,
    order_date,
    JSON_OBJECT('id', id, 'date', order_date) AS json_object
FROM orders;
