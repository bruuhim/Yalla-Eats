INSERT INTO
    restaurants (name, manager_username, cuisine_type, is_open)
VALUES
    (
        'Atlas Kitchen',
        'atlas_manager',
        'marocaine',
        DEFAULT
    ),
    (
        'Casa Pasta',
        'pasta_manager',
        'italienne',
        DEFAULT
    ),
    (
        'Burger Spot',
        'burger_manager',
        'streetfood',
        DEFAULT
    ),
    ('Green Bowl', 'green_manager', 'healthy', DEFAULT),
    ('Sweet Corner', 'sweet_manager', 'dessert', FALSE);

INSERT INTO
    plats (
        name,
        category,
        price,
        preparation_time,
        restaurant_id,
        date_added
    )
VALUES
    ('Tajine Poulet', 'Tajine', 65, 50, 1, DEFAULT),
    ('Tajine Kefta', 'Tajine', 60, 45, 1, '2026-09-15'),
    (
        'Couscous Poulet',
        'Couscous',
        70,
        60,
        1,
        '2026-09-20'
    ),
    (
        'Couscous Legumes',
        'Couscous',
        55,
        55,
        1,
        '2026-10-05'
    ),
    (
        'Pastilla Poulet',
        'Pastilla',
        80,
        65,
        1,
        '2026-10-12'
    ),
    (
        'Pizza Margherita',
        'Pizza',
        55,
        20,
        2,
        '2026-09-10'
    ),
    ('Pizza Poulet', 'Pizza', 70, 25, 2, '2026-10-03'),
    (
        'Pizza Vegetarienne',
        'Pizza',
        65,
        25,
        2,
        '2026-10-18'
    ),
    (
        'Pasta Bolognaise',
        'Pasta',
        60,
        20,
        2,
        '2026-11-02'
    ),
    (
        'Pasta Carbonara',
        'Pasta',
        65,
        20,
        2,
        '2026-11-15'
    ),
    (
        'Classic Burger',
        'Burger',
        50,
        15,
        3,
        '2026-09-22'
    ),
    (
        'Chicken Burger',
        'Burger',
        55,
        20,
        3,
        '2026-10-08'
    ),
    (
        'Double Burger',
        'Burger',
        75,
        25,
        3,
        '2026-11-05'
    ),
    ('Tacos Poulet', 'Tacos', 45, 15, 3, '2026-11-20'),
    ('Tacos Viande', 'Tacos', 50, 20, 3, '2026-12-01'),
    ('Salade Cesar', 'Salade', 55, 15, 4, '2026-09-25'),
    ('Salade Verte', 'Salade', 40, 10, 4, '2026-10-22'),
    ('Bowl Poulet', 'Bowl', 65, 20, 4, '2026-11-10'),
    (
        'Bowl Vegetarien',
        'Bowl',
        60,
        15,
        4,
        '2026-12-03'
    ),
    (
        'Smoothie Fraise',
        'Boisson',
        30,
        5,
        4,
        '2026-12-10'
    );