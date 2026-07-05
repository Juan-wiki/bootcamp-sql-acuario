-- =====================================================
-- Proyecto Semana 10 — CROSS JOIN y SELF JOIN: Acuario 🐠
-- =====================================================
-- Objetivo: aplicar CROSS JOIN y SELF JOIN sobre tu
-- dominio del Acuario.

-- Nota: si tu tabla `fish` aún no tiene la columna
-- `parent_fish_id`, agrégala primero:
-- ALTER TABLE fish ADD COLUMN parent_fish_id INTEGER REFERENCES fish(id);

-- TODO 1: Genera todas las combinaciones posibles entre tus
-- tanques y especies (CROSS JOIN)


-- TODO 2: Actualiza al menos 2 peces para que tengan un
-- parent_fish_id (simulando que nacieron de otro pez del acuario)


-- TODO 3: Muestra cada pez junto con el nombre de su progenitor
-- (LEFT JOIN, para no perder los que no tienen)


-- TODO 4: Cuenta cuántas crías tiene cada pez progenitor
-- (LEFT JOIN + COUNT + GROUP BY)


-- TODO 5: Muestra los peces de la generación fundadora (sin
-- progenitor registrado)
