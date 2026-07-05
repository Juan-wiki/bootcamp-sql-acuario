# Semana 13 — CTEs Recursivas

## Descripción

Las CTE recursivas extienden la cláusula `WITH` con un modelo de
consulta que se ejecuta repetidamente hasta alcanzar una condición de
parada. Son la herramienta estándar para recorrer jerarquías y generar
secuencias en SQL. **A partir de esta semana se usa PostgreSQL 16 vía
Docker.**

## Objetivos

- Distinguir el caso base del caso recursivo en un CTE recursivo.
- Recorrer jerarquías (linaje de peces) con `WITH RECURSIVE`.
- Generar secuencias numéricas y de fechas con recursión.
- Detectar ciclos y controlar la profundidad de recursión.

## Dominio asignado: Acuario 🐠

Usaremos la columna `parent_fish_id` (creada en la Semana 10) para
recorrer el **árbol genealógico completo** de un pez, no solo un nivel
como hicimos con SELF JOIN.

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
   docker compose -f scripts/docker-compose.yml exec -T postgres psql -U bootcamp -d bootcamp_db < "week-13-ctes_recursivas/2-practicas/ejercicio-01/starter/setup.sql"
```
4. Conecta e interactúa:
```powershell
   docker compose -f scripts/docker-compose.yml exec postgres psql -U bootcamp -d bootcamp_db
```

## Contenido

### Teoría
- [01 — CTE recursiva: estructura y funcionamiento](1-teoria/01-cte-recursiva-estructura.md)
- [02 — Jerarquías con WITH RECURSIVE](1-teoria/02-jerarquias-with-recursive.md)
- [03 — Generación de secuencias](1-teoria/03-generacion-de-secuencias.md)

### Prácticas
- [Ejercicio 01 — Árbol jerárquico de peces](2-practicas/ejercicio-01/)
- [Ejercicio 02 — Generación de secuencias](2-practicas/ejercicio-02/)

### Proyecto
- [Proyecto Semana 13 — Jerarquías en tu dominio](3-proyecto/)

## Motor de base de datos

**PostgreSQL 16 vía Docker** — todos los archivos `.sql` de esta semana.

---
← [Semana 12](../semana-12-ctes_y_caso_cuando/) | [Semana 14 →](../clasificacion-de-funciones-de-ventana-de-la-semana-14/)
