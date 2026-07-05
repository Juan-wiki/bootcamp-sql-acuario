-- =====================================================
-- Ejercicio 01 — SOLUCIÓN
-- =====================================================

SELECT name, ROW_NUMBER() OVER (ORDER BY name) AS numero
FROM fish;

SELECT
    f.name,
    SUM(fd.amount_grams) AS total_gramos,
    RANK() OVER (ORDER BY SUM(fd.amount_grams) DESC) AS posicion
FROM fish AS f
INNER JOIN feedings AS fd ON f.id = fd.fish_id
GROUP BY f.id, f.name;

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
GROUP BY f.id, f.name, f.tank_id;