-- =====================================================
-- Proyecto Semana 07 — NULL y Restricciones: Acuario 🐠
-- =====================================================
-- Objetivo: reforzar el esquema de tu Acuario con
-- restricciones completas, y practicar el manejo de NULL.

-- TODO 1: Reescribe la tabla `tanks` con: PRIMARY KEY, name
-- (NOT NULL y UNIQUE), capacity_liters (NOT NULL y CHECK > 0)


-- TODO 2: Reescribe la tabla `species` con: PRIMARY KEY, common_name
-- (NOT NULL), scientific_name (UNIQUE, puede ser NULL si no se conoce)


-- TODO 3: Reescribe la tabla `fish` con: PRIMARY KEY, name (NOT NULL),
-- birth_date (puede ser NULL), tank_id y species_id (NOT NULL, FOREIGN KEY)


-- TODO 4: Reescribe la tabla `feedings` con: PRIMARY KEY, fish_id
-- (NOT NULL, FOREIGN KEY), fed_at (NOT NULL), amount_grams (CHECK > 0)


-- TODO 5: Escribe una consulta que muestre los peces sin fecha de
-- nacimiento registrada, usando COALESCE para mostrar 'Sin registrar'
