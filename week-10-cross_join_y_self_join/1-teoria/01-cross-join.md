# 01 — CROSS JOIN: producto cartesiano

`CROSS JOIN` combina **cada fila** de una tabla con **cada fila** de
otra tabla — sin ninguna condición de coincidencia. El resultado tiene
`filas_tabla1 × filas_tabla2` filas.

## Sintaxis básica

```sql
SELECT columnas
FROM tabla1
CROSS JOIN tabla2;
```

## Ejemplo — todas las combinaciones posibles de tanque + especie

```sql
SELECT t.name AS tanque, s.common_name AS especie
FROM tanks AS t
CROSS JOIN species AS s;
```

Si tienes 3 tanques y 4 especies, este resultado tendrá **12 filas**
(3 × 4): todas las combinaciones posibles, aunque en la realidad no
todas existan todavía.

## ¿Para qué sirve esto?

- Generar un **calendario de posibilidades**: por ejemplo, qué
  combinaciones tanque-especie *podrían* existir, para planear dónde
  ubicar una nueva especie.
- Crear tablas de referencia cruzada (matrices) para reportes.
- Como base para pruebas o generación de datos de ejemplo.

## ⚠️ Cuidado con tablas grandes

Un `CROSS JOIN` entre una tabla de 1,000 filas y otra de 1,000 filas
genera **1,000,000 filas**. Úsalo con intención, no por accidente
(un `JOIN` sin `ON` ni `USING` en SQL antiguo se comportaba como
`CROSS JOIN` sin querer).
