# Semana 10 — CROSS JOIN y SELF JOIN

## Tema

Tipos especiales de JOIN: el producto cartesiano (`CROSS JOIN`) y la
unión de una tabla consigo misma (`SELF JOIN`) para modelar relaciones
jerárquicas.

## Objetivos

- Entender qué produce un `CROSS JOIN` y cuándo usarlo.
- Escribir un `SELF JOIN` con alias distintos para la misma tabla.
- Modelar relaciones padre → cría con una columna auto-referencial.
- Obtener informes de dos niveles jerárquicos en una sola consulta.

## Dominio asignado: Acuario 🐠

En nuestro dominio, el `SELF JOIN` se usa para modelar **linaje de
peces**: un pez puede ser "padre" o "madre" de otro pez nacido en el
acuario (relación jerárquica progenitor → cría), igual que en el
ejemplo clásico de jefe → empleado.

## Distribución del tiempo (8h)

| Actividad  | Tiempo |
|------------|--------|
| Teoría     | 2 h    |
| Ejercicios | 3 h    |
| Proyecto   | 2 h    |
| Revisión   | 1 h    |

## Contenido

### Teoría
- [01 — CROSS JOIN: producto cartesiano](1-teoria/01-cross-join.md)
- [02 — SELF JOIN: unir una tabla consigo misma](1-teoria/02-self-join.md)
- [03 — Jerarquías con SELF JOIN](1-teoria/03-jerarquias-self-join.md)

### Ejercicios
- [Ejercicio 01 — CROSS JOIN para generar combinaciones](2-practicas/ejercicio-01/)
- [Ejercicio 02 — SELF JOIN para relaciones jerárquicas](2-practicas/ejercicio-02/)

### Proyecto
- [Proyecto Semana 10](3-proyecto/)

---
← [Semana 09](../week-09-uniones_union_interna_y_union_izquierda/) | [Semana 11 →](../subconsultas-de-la-semana-11/)
