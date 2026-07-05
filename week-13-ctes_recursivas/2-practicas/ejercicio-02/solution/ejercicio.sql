-- =====================================================
-- Ejercicio 02 — SOLUCIÓN
-- =====================================================

WITH RECURSIVE numeros AS (
    SELECT 1 AS n
    UNION ALL
    SELECT n + 1 FROM numeros WHERE n < 5
)
SELECT * FROM numeros;

WITH RECURSIVE calendario AS (
    SELECT DATE '2026-07-01' AS fecha
    UNION ALL
    SELECT fecha + INTERVAL '1 day'
    FROM calendario
    WHERE fecha < DATE '2026-07-07'
)
SELECT * FROM calendario;

WITH RECURSIVE calendario AS (
    SELECT DATE '2026-07-01' AS fecha
    UNION ALL
    SELECT fecha + INTERVAL '1 day'
    FROM calendario
    WHERE fecha < DATE '2026-07-07'
)
SELECT c.fecha, COUNT(fd.id) AS alimentaciones
FROM calendario AS c
LEFT JOIN feedings AS fd ON fd.fed_at = c.fecha AND fd.fish_id = 2
GROUP BY c.fecha
ORDER BY c.fecha;

WITH RECURSIVE calendario AS (
    SELECT DATE '2026-07-01' AS fecha
    UNION ALL
    SELECT fecha + INTERVAL '1 day'
    FROM calendario
    WHERE fecha < DATE '2026-07-07'
),
conteo_diario AS (
    SELECT c.fecha, COUNT(fd.id) AS alimentaciones
    FROM calendario AS c
    LEFT JOIN feedings AS fd ON fd.fed_at = c.fecha AND fd.fish_id = 2
    GROUP BY c.fecha
)
SELECT fecha FROM conteo_diario WHERE alimentaciones = 0;
