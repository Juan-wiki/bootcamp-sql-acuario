# Semana 14 — Funciones de Ventana: Clasificación

## Descripción

Las funciones de ventana operan sobre un conjunto de filas relacionadas
con la fila actual **sin colapsar el resultado** (a diferencia de
`GROUP BY`). Esta semana cubre las funciones de ranking: `ROW_NUMBER()`,
`RANK()` y `DENSE_RANK()`, con la cláusula `OVER(PARTITION BY ... ORDER BY ...)`.

## Objetivos

- Entender qué es una ventana (*window*) y cómo se define con `OVER()`.
- Usar `PARTITION BY` para dividir en grupos independientes.
- Diferenciar `ROW_NUMBER()`, `RANK()` y `DENSE_RANK()` en casos de empate.
- Filtrar los top-N por grupo usando CTE + función de ventana.

## Dominio asignado: Acuario 🐠

Usaremos ranking para responder preguntas como: "¿cuál es el pez más
alimentado de cada tanque?" o "¿qué posición ocupa cada pez según
cuánto se le alimentó?".

## Distribución del tiempo (8h)

| Actividad                  | Tiempo |
|------------------------------|--------|
| Teoría (3 archivos)            | 2 h   |
| Prácticas (2 ejercicios)        | 3 h   |
| Proyecto integrador              | 2 h   |
| Revisión y glosario                | 1 h   |

## Cómo ejecutar

1. Asegúrate de tener Docker corriendo.
2. Levanta el contenedor (desde la raíz `bootcamp-sql-acuario`):
```powershell
   docker compose -f scripts/docker-compose.yml up -d
```
3. Carga el esquema de prueba:
```powershell
   docker compose -f scripts/docker-compose.yml exec -T postgres psql -U bootcamp -d bootcamp_db < "clasificacion-de-funciones-de-ventana-de-la-semana-14/2-practicas/ejercicio-01/starter/setup.sql"
```
4. Conecta e interactúa:
```powershell
   docker compose -f scripts/docker-compose.yml exec postgres psql -U bootcamp -d bootcamp_db
```

## Contenido

### Teoría
- [01 — Funciones de ventana: la cláusula OVER()](1-teoria/01-funciones-de-ventana-over.md)
- [02 — ROW_NUMBER, RANK y DENSE_RANK](1-teoria/02-row-number-rank-dense-rank.md)
- [03 — Filtrar top-N por grupo con CTE](1-teoria/03-top-n-por-grupo.md)

### Prácticas
- [Ejercicio 01 — ROW_NUMBER y RANK básicos](2-practicas/ejercicio-01/)
- [Ejercicio 02 — DENSE_RANK y top-N por grupo](2-practicas/ejercicio-02/)

### Proyecto
- [Proyecto Semana 14 — Ranking en tu dominio](3-proyecto/)

## Motor de base de datos

**PostgreSQL 16 vía Docker** — todos los archivos `.sql` de esta semana.

---
← [Semana 13](../week-13-ctes_recursivas/) | [Semana 15 →](../semana-15-funciones_ventana_navegacion_y_vistas/)
