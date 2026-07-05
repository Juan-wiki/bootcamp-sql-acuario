-- =====================================================
-- Ejercicio 01 — SOLUCIÓN
-- =====================================================

SELECT
    fish_id, fed_at, amount_grams,
    LAG(amount_grams) OVER (PARTITION BY fish_id ORDER BY fed_at) AS anterior
FROM feedings;

SELECT
    fish_id, fed_at, amount_grams,
    LEAD(amount_grams) OVER (PARTITION BY fish_id ORDER BY fed_at) AS siguiente
FROM feedings;

SELECT
    fish_id, fed_at, amount_grams,
    amount_grams - LAG(amount_grams) OVER (
        PARTITION BY fish_id ORDER BY fed_at
    ) AS diferencia
FROM feedings;
