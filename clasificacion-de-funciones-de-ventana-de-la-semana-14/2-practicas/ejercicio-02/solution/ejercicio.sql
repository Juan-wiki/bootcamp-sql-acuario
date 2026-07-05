-- =====================================================
-- Ejercicio 02 — SOLUCIÓN
-- =====================================================

SELECT
    f.name,
    f.tank_id,
    SUM(fd.amount_grams) AS total_gramos,
    DENSE_RANK() OVER (
        PARTITION BY f.tank_id
        ORDER BY SUM(fd.amount_grams) DESC
    ) AS posicion
FROM fish AS f
INNER JOIN feedings AS fd ON f.id = fd.fish_id
GROUP BY f.id, f.name, f.tank_id;

WITH ranking AS (
    SELECT
        f.name,
        f.tank_id,
        SUM(fd.amount_grams) AS total_gramos,
        ROW_NUMBER() OVER (
            PARTITION BY f.tank_id
            ORDER BY SUM(fd.amount_grams) DESC
        ) AS posicion
    FROM fish AS f
    INNER JOIN feedings AS fd ON f.id = fd.fish_id
    GROUP BY f.id, f.name, f.tank_id
)
SELECT * FROM ranking WHERE posicion = 1;

WITH ranking AS (
    SELECT
        f.name,
        f.tank_id,
        SUM(fd.amount_grams) AS total_gramos,
        RANK() OVER (
            PARTITION BY f.tank_id
            ORDER BY SUM(fd.amount_grams) DESC
        ) AS posicion
    FROM fish AS f
    INNER JOIN feedings AS fd ON f.id = fd.fish_id
    GROUP BY f.id, f.name, f.tank_id
)
SELECT * FROM ranking WHERE posicion <= 2;
