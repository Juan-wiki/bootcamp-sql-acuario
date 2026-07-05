# Hoja de trucos — Etapa 0 (Fundamentos de SQL)

## DDL — Definir estructura

```sql
CREATE TABLE tabla (
    id INTEGER PRIMARY KEY,
    columna TEXT NOT NULL UNIQUE,
    numero INTEGER CHECK (numero > 0),
    ref_id INTEGER,
    FOREIGN KEY (ref_id) REFERENCES otra_tabla(id)
);

ALTER TABLE tabla ADD COLUMN nueva_columna TEXT;
DROP TABLE IF EXISTS tabla;
```

## DML — Manipular datos

```sql
INSERT INTO tabla (columna, numero) VALUES ('valor', 10);

UPDATE tabla SET numero = 20 WHERE id = 1;

DELETE FROM tabla WHERE id = 1;
```

## Consultas — SELECT completo

```sql
SELECT columna1, columna2
FROM tabla
WHERE condicion
GROUP BY columna1
HAVING COUNT(*) > 1
ORDER BY columna1 DESC
LIMIT 10 OFFSET 0;
```

## Operadores de filtro

```sql
WHERE columna BETWEEN 1 AND 10
WHERE columna IN ('a', 'b', 'c')
WHERE columna LIKE 'A%'
WHERE columna IS NULL
```

## Funciones de agregación

```sql
COUNT(*), COUNT(columna), SUM(columna), AVG(columna), MIN(columna), MAX(columna)
```

## Manejo de NULL

```sql
COALESCE(columna, 'valor_por_defecto')
NULLIF(columna, 0)
```

## Orden lógico de ejecución de una consulta

```
FROM → WHERE → GROUP BY → HAVING → SELECT → ORDER BY → LIMIT
```
