# 03 — RIGHT JOIN y FULL OUTER JOIN

## RIGHT JOIN — el espejo de LEFT JOIN

Muestra todas las filas de la tabla **derecha**, tengan o no
coincidencia en la izquierda.

```sql
SELECT s.common_name, f.name
FROM fish AS f
RIGHT JOIN species AS s ON f.species_id = s.id;
```

Esto muestra **todas las especies**, incluso las que no tienen ningún
pez registrado todavía (en ese caso, `f.name` sale `NULL`).

> ⚠️ **Nota importante**: versiones antiguas de SQLite **no soportan**
> `RIGHT JOIN` directamente. Se puede lograr el mismo resultado
> invirtiendo el orden y usando `LEFT JOIN`:
> ```sql
> SELECT s.common_name, f.name
> FROM species AS s
> LEFT JOIN fish AS f ON f.species_id = s.id;
> ```

## FULL OUTER JOIN — combina LEFT y RIGHT

Muestra **todas las filas de ambas tablas**, con o sin coincidencia.

```sql
SELECT f.name, s.common_name
FROM fish AS f
FULL OUTER JOIN species AS s ON f.species_id = s.id;
```

> ⚠️ SQLite históricamente no soportaba `FULL OUTER JOIN` (se agregó
> en versiones recientes). Si tu versión no lo soporta, se simula
> combinando un `LEFT JOIN` y un `RIGHT JOIN` con `UNION`.

## Resumen visual (tipo Venn)

```
INNER JOIN:      A ∩ B (solo la intersección)
LEFT JOIN:       A completo + intersección
RIGHT JOIN:      B completo + intersección
FULL OUTER JOIN: A ∪ B (todo de ambas tablas)
```
