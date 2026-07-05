# 01 — Funciones de agregación

Las funciones de agregación toman **muchas filas** y devuelven **un
solo valor** resumido.

## COUNT — contar filas

```sql
SELECT COUNT(*) FROM fish;
```

Cuenta cuántos peces hay en total.

```sql
SELECT COUNT(scientific_name) FROM species;
```

`COUNT(columna)` cuenta solo las filas donde esa columna **no** es
`NULL` (a diferencia de `COUNT(*)` que cuenta todas las filas).

## SUM — sumar valores

```sql
SELECT SUM(amount_grams) FROM feedings;
```

Suma la cantidad total de alimento dado, en gramos.

## AVG — promedio

```sql
SELECT AVG(capacity_liters) FROM tanks;
```

Calcula el promedio de capacidad de todos los tanques.

## MIN y MAX — valores extremos

```sql
SELECT MIN(birth_date) AS pez_mas_viejo,
       MAX(birth_date) AS pez_mas_joven
FROM fish;
```

## Combinando varias funciones en una consulta

```sql
SELECT
    COUNT(*) AS total_peces,
    AVG(capacity_liters) AS capacidad_promedio
FROM fish, tanks;
```

> Nota: esta combinación específica no tiene mucho sentido de negocio
> sin relacionar bien las tablas (eso lo resolveremos con JOIN, más
> adelante en el bootcamp). Por ahora, practica cada función por
> separado sobre una sola tabla.