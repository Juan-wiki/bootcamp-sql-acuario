-- =====================================================
-- Proyecto Semana 13 — CTEs Recursivas: Acuario 🐠
-- =====================================================
-- Objetivo: recorrer el árbol genealógico completo de tus
-- peces y generar una secuencia útil para tu dominio.

-- Nota: asegúrate de que tu tabla fish tenga la columna
-- parent_fish_id (de la Semana 10) y que al menos 2-3 peces
-- tengan una cadena de varias generaciones para que la
-- recursión se note.

-- TODO 1: Recorre el árbol genealógico completo de tus peces
-- con WITH RECURSIVE, mostrando la generación de cada uno


-- TODO 2: Limita la recursión anterior a un máximo de 4
-- generaciones


-- TODO 3: Genera un calendario de fechas para la próxima
-- semana (7 días) usando WITH RECURSIVE


-- TODO 4: Cruza ese calendario con tu tabla feedings para
-- encontrar días sin ninguna alimentación registrada, para
-- un pez que elijas


-- TODO 5: (Opcional/bonus) Agrega protección contra ciclos
-- usando ARRAY y ANY() en tu consulta del árbol genealógico
