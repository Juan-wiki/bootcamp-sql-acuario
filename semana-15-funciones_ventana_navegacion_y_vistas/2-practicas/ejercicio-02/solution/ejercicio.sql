-- =====================================================
-- Ejercicio 02 — SOLUCIÓN
-- =====================================================

SELECT
    fish_id, fed_at, amount_grams,
    FIRST_VALUE(amount_grams) OVER (
        PARTITION BY fish_id ORDER BY fed_at
    ) AS primera_alimentacion
FROM feedings;

SELECT
    fish_id, fed_at, amount_grams,
    LAST_VALUE(amount_grams) OVER (
        PARTITION BY fish_id ORDER BY fed_at
        RANGE BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING
    ) AS ultima_alimentacion
FROM feedings;

CREATE VIEW resumen_alimentacion AS
SELECT
    f.id AS fish_id,
    f.name,
    SUM(fd.amount_grams) AS total_gramos,
    COUNT(fd.id) AS total_alimentaciones
FROM fish AS f
LEFT JOIN feedings AS fd ON f.id = fd.fish_id
GROUP BY f.id, f.name;

SELECT * FROM resumen_alimentacion WHERE total_gramos > 5;
