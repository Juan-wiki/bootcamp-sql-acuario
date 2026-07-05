# 03 — DELETE: eliminar registros de forma segura

`DELETE` elimina filas de una tabla.

## Sintaxis básica

```sql
DELETE FROM nombre_tabla
WHERE condicion;
```

## Ejemplo — eliminar un pez específico

```sql
DELETE FROM fish
WHERE id = 4;
```

## ⚠️ El WHERE es aún más crítico que en UPDATE

Sin `WHERE`, se borran **todas las filas** de la tabla:

```sql
-- ¡PELIGRO! Esto borra TODOS los peces
DELETE FROM fish;
```

## Buenas prácticas para eliminar de forma segura

1. **Verifica primero con SELECT** exactamente qué se va a borrar:
```sql
   SELECT * FROM feedings WHERE fish_id = 3;
```
2. Si está correcto, recién ahí ejecuta el `DELETE` con el mismo `WHERE`:
```sql
   DELETE FROM feedings WHERE fish_id = 3;
```
3. Ten cuidado con el **orden**: si un pez tiene alimentaciones
   registradas (`feedings`), normalmente hay que borrar primero esas
   filas relacionadas antes de borrar el pez (o configurar
   `ON DELETE CASCADE`, que se ve más adelante en el bootcamp).