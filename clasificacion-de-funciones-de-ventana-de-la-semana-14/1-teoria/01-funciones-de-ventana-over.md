# 01 — Funciones de ventana: la cláusula OVER()

Una **función de ventana** calcula un valor para cada fila, mirando un
conjunto ("ventana") de filas relacionadas — pero **sin colapsar** el
resultado en menos filas, como sí hace `GROUP BY`.

## Diferencia clave con GROUP BY

```sql
-- GROUP BY: colapsa filas, una fila por tanque
SELECT tank_id, COUNT(*) FROM fish GROUP BY tank_id;

-- Función de ventana: mantiene todas las filas originales
SELECT name, tank_id, COUNT(*) OVER (PARTITION BY tank_id) AS peces_en_tanque
FROM fish;
```

La segunda consulta muestra **cada pez individualmente**, pero le
agrega una columna con el conteo de peces de su mismo tanque — sin
perder el detalle de cada fila.

## Sintaxis básica de OVER()

```sql
funcion() OVER (
    PARTITION BY columna_de_agrupacion
    ORDER BY columna_de_orden
)
```

- `PARTITION BY`: divide las filas en grupos independientes (como un
  `GROUP BY`, pero sin colapsar).
- `ORDER BY`: define el orden dentro de cada partición (necesario para
  funciones de ranking).
- Si omites `PARTITION BY`, la "ventana" es toda la tabla.

## Ejemplo — número de fila dentro de cada tanque

```sql
SELECT
    name,
    tank_id,
    ROW_NUMBER() OVER (PARTITION BY tank_id ORDER BY name) AS posicion
FROM fish;
```

Esto numera los peces del 1 en adelante, **reiniciando el conteo en
cada tanque**.
