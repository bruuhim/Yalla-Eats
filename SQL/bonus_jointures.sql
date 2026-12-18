--  Afficher les plats avec le nom et le type de cuisine de leur restaurant.
SELECT
    plats.name,
    restaurants.name AS restaurant_name,
    restaurants.cuisine_type
FROM
    plats
    INNER JOIN restaurants ON plats.restaurant_id = restaurants.id;

-- Calculer le prix moyen des plats par restaurant avec son nom.
SELECT
    restaurants.name AS restaurant_name,
    ROUND(AVG(plats.price), 2) AS average_price
FROM
    plats
    INNER JOIN restaurants ON plats.restaurant_id = restaurants.id
GROUP BY
    restaurants.id,
    restaurants.name;