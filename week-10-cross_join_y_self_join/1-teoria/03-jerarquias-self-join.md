# 03 — Jerarquías con SELF JOIN

## Ejemplo completo — árbol de 2 niveles: progenitor y cría

```sql
SELECT
    padre.name AS progenitor,
    cria.name AS cria
FROM fish AS padre
INNER JOIN fish AS cria ON cria.parent_fish_id = padre.id;
```

Esta consulta muestra solo los pares donde **sí existe** una relación
progenitor-cría (por eso usamos `INNER JOIN` en este caso: queremos
solo relaciones confirmadas).

## Contar cuántas crías tiene cada progenitor

```sql
SELECT
    padre.name AS progenitor,
    COUNT(cria.id) AS total_crias
FROM fish AS padre
LEFT JOIN fish AS cria ON cria.parent_fish_id = padre.id
GROUP BY padre.id, padre.name;
```

Con `LEFT JOIN`, los peces sin crías también aparecen, con
`total_crias = 0`.

## Encontrar peces sin progenitor registrado (generación fundadora)

```sql
SELECT name
FROM fish
WHERE parent_fish_id IS NULL;
```

## Analogía con el ejemplo clásico "jefe → empleado"

| Concepto genérico | Equivalente en el Acuario |
|--------------------|------------------------------|
| Empleado           | Pez (cría)                    |
| Jefe               | Pez progenitor                |
| `manager_id`        | `parent_fish_id`               |

El patrón SQL es idéntico — solo cambian los nombres de columnas y el
significado de negocio.