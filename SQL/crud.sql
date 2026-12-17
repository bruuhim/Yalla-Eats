INSERT INTO plats (
    name,
    category,
    price,
    preparation_time,
    restaurant_id,
    date_added,
    calories,
    order_count
)
VALUES (
    'Pizza 4 Fromages',
    'Pizza',
    75,
    25,
    2,
    DEFAULT,
    850,
    0
);

SELECT *
FROM plats
WHERE id = 6;

UPDATE plats
SET order_count = order_count + 1
WHERE id = 6;

SELECT *
FROM plats
WHERE id = 10;

DELETE FROM plats
WHERE id = 10;