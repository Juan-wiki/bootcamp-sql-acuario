-- =====================================================
-- Ejercicio 01 — SOLUCIÓN
-- =====================================================

SELECT * FROM fish WHERE parent_fish_id IS NULL;

WITH RECURSIVE arbol_genealogico AS (
    SELECT id, name, parent_fish_id, 1 AS generacion
    FROM fish
    WHERE parent_fish_id IS NULL

    UNION ALL

    SELECT f.id, f.name, f.parent_fish_id, ag.generacion + 1
    FROM fish AS f
    INNER JOIN arbol_genealogico AS ag ON f.parent_fish_id = ag.id
)
SELECT * FROM arbol_genealogico
ORDER BY generacion, name;

WITH RECURSIVE arbol_genealogico AS (
    SELECT id, name, parent_fish_id, 1 AS generacion
    FROM fish
    WHERE parent_fish_id IS NULL

    UNION ALL

    SELECT f.id, f.name, f.parent_fish_id, ag.generacion + 1
    FROM fish AS f
    INNER JOIN arbol_genealogico AS ag ON f.parent_fish_id = ag.id
)
SELECT * FROM arbol_genealogico
WHERE generacion >= 3;
