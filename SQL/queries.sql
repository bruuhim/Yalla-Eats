-- Niveau 1 — Lire
-- Afficher tous les plats.
SELECT
    *
FROM
    plats;

-- Afficher le nom et le prix des plats.
SELECT
    name,
    price
FROM
    plats;

-- Afficher les restaurants et leur type de cuisine.
SELECT
    name,
    cuisine_type
FROM
    restaurants;

-- Afficher les catégories sans doublons.
SELECT DISTINCT
    category
FROM
    plats;

-- Niveau 2 — Filtrer
-- Afficher les desserts.
SELECT
    name
FROM
    plats
WHERE
    category = 'Dessert';

-- Afficher les plats du restaurant n°2.
SELECT
    name
FROM
    plats
WHERE
    restaurant_id = 2;

--  Afficher les plats nécessitant plus de 45 minutes.
SELECT
    name
FROM
    plats
WHERE
    preparation_time > 45;

-- Afficher les plats entre 30 et 80 DH.
SELECT
    name
FROM
    plats
WHERE
    price BETWEEN 30 AND 80;

-- Rechercher les plats contenant « poulet » dans leur nom.
SELECT
    name
FROM
    plats
WHERE
    name ILIKE '%poulet%';

-- Afficher les Tajines, Couscous et Pastillas en une requête.
SELECT
    name
FROM
    plats
WHERE
    category IN ('Tajine', 'Couscous', 'Pastilla');

--  Afficher les restaurants fermés de type healthy.
SELECT
    name
FROM
    restaurants
WHERE
    cuisine_type = 'healthy'
    AND is_open = FALSE;

-- Niveau 3 — Trier et limiter
-- Trier les plats du plus récent au plus ancien.
SELECT
    *
FROM
    plats
ORDER BY
    date_added DESC;

--  Afficher le Top 5 des plats les plus commandés.
SELECT
    name,
    order_count
FROM
    plats
ORDER BY
    order_count DESC
LIMIT
    5;

-- Afficher les 3 plats les moins chers.
SELECT
    name,
    price
FROM
    plats
ORDER BY
    price
LIMIT
    3;

-- Trier par catégorie, puis par nom.
SELECT
    name,
    category
FROM
    plats
ORDER BY
    category,
    name;

-- Afficher les 10 derniers plats ajoutés.
SELECT
    name,
    date_added
FROM
    plats
ORDER BY
    date_added DESC
LIMIT
    10;

-- Niveau 4 — Calcule
-- Compter le nombre total de plats.
SELECT
    COUNT(*)
FROM
    plats;

--  Calculer le prix moyen avec 2 décimales.
SELECT
    ROUND(AVG(price), 2)
FROM
    plats;

-- Afficher le prix minimum et maximum.
SELECT
    MIN(price),
    MAX(price)
FROM
    plats;

-- Calculer le nombre total de commandes.
SELECT
    SUM(order_count)
FROM
    plats;

--  Calculer le temps total de préparation en heures.
SELECT
    SUM(preparation_time) / 60.0 -- 60
FROM
    plats;

-- Compter les plats du restaurant n°1.
SELECT
    COUNT(*)
FROM
    plats
WHERE
    restaurant_id = 1;

-- Niveau 5 — Regrouper
-- Compter les plats par catégorie.
SELECT
    category,
    COUNT(*)
FROM
    plats
GROUP BY
    category;

-- Calculer les commandes par catégorie, de la plus à la moins commandée.
SELECT
    category,
    SUM(order_count)
FROM
    plats
GROUP BY
    category
ORDER BY
    SUM(order_count) DESC;

--  Afficher les catégories contenant au moins 3 plats.
SELECT
    category,
    COUNT(*)
FROM
    plats
GROUP BY
    category
HAVING
    COUNT(*) >= 3;

-- Compter les plats par restaurant.
SELECT
    restaurant_id,
    COUNT(*)
FROM
    plats
GROUP BY
    restaurant_id;

-- Afficher les restaurants proposant au moins 5 plats.
SELECT
    restaurant_id,
    COUNT(*)
FROM
    plats
GROUP BY
    restaurant_id
HAVING
    COUNT(*) >= 5;