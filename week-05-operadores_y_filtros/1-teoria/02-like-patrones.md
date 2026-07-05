# 02 — LIKE y coincidencia de patrones

`LIKE` busca texto que coincida con un **patrón**, usando comodines.

## Comodín `%` — cualquier cantidad de caracteres

```sql
-- Empieza con "N"
SELECT * FROM fish WHERE name LIKE 'N%';

-- Termina con "y"
SELECT * FROM fish WHERE name LIKE '%y';

-- Contiene "ub" en cualquier parte
SELECT * FROM fish WHERE name LIKE '%ub%';
```

## Comodín `_` — exactamente un carácter

```sql
-- Nombres de 4 letras que empiezan con "N"
SELECT * FROM fish WHERE name LIKE 'N___';
```

Cada `_` representa una sola letra.

## LIKE sin distinguir mayúsculas/minúsculas

Por defecto, en SQLite `LIKE` **no distingue** mayúsculas de minúsculas
para caracteres ASCII, así que `'nemo'` y `'NEMO'` coinciden igual con
`LIKE 'N%'`.

## NOT LIKE — excluir un patrón

```sql
SELECT * FROM species
WHERE common_name NOT LIKE '%pez%';
```