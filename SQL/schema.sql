CREATE TABLE restaurants (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    manager_username VARCHAR(50) NOT NULL,
    cuisine_type VARCHAR(30) NOT NULL CHECK (
        cuisine_type IN (
            'marocaine',
            'italienne',
            'streetfood',
            'healthy',
            'dessert'
        )
    ),
    is_open BOOLEAN DEFAULT TRUE,
    registration_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE plats (
    id SERIAL PRIMARY KEY,
    name VARCHAR(120) NOT NULL,
    category VARCHAR(50) NOT NULL,
    price NUMERIC(8, 2) NOT NULL CHECK (price > 0),
    preparation_time INT NOT NULL CHECK (preparation_time > 0),
    calories INT NULL,
    order_count INT NOT NULL DEFAULT 0 CHECK (order_count >= 0),
    date_added DATE DEFAULT CURRENT_DATE,
    restaurant_id INT NOT NULL REFERENCES restaurants (id) ON DELETE CASCADE
);