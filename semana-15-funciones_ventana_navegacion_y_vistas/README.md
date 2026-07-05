# Semana 15 — Funciones de Ventana: Navegación y Vistas

## Descripción

Explora las funciones de ventana de navegación (`LEAD`, `LAG`,
`FIRST_VALUE`, `LAST_VALUE`) y crea vistas (`CREATE VIEW`) para
encapsular consultas reutilizables.

## Motor de base de datos

PostgreSQL 16 vía Docker.

```powershell
docker compose -f scripts/docker-compose.yml up -d
```

## Objetivos

- Calcular diferencias entre filas consecutivas con `LEAD()` y `LAG()`.
- Obtener el primer y último valor de una partición con `FIRST_VALUE()`/`LAST_VALUE()`.
- Crear vistas para encapsular funciones de ventana y simplificar consultas.
- Combinar vistas con CTE para análisis complejos.

## Dominio asignado: Acuario 🐠

Usaremos `LAG` para comparar el alimento de una alimentación con la
anterior del mismo pez, y vistas para encapsular reportes recurrentes
del acuario.

## Distribución del tiempo (8h)

| Actividad                    | Tiempo estimado |
|---------------------------------|-------------------|
| Teoría                             | 2 h                |
| Ejercicio 01 (LEAD/LAG)             | 1.5 h              |
| Ejercicio 02 (FIRST/LAST + VIEW)     | 1.5 h              |
| Proyecto                             | 2 h                |
| Recursos y repaso                      | 1 h                |

## Contenido

### Teoría
- [01 — LEAD y LAG: desplazamiento entre filas](1-teoria/01-lead-lag.md)
- [02 — FIRST_VALUE y LAST_VALUE](1-teoria/02-first-value-last-value.md)
- [03 — CREATE VIEW: vistas en PostgreSQL](1-teoria/03-create-view.md)

### Prácticas
- [Ejercicio 01 — LEAD y LAG para comparar filas](2-practicas/ejercicio-01/)
- [Ejercicio 02 — FIRST_VALUE, LAST_VALUE y CREATE VIEW](2-practicas/ejercicio-02/)

### Proyecto
- [Proyecto Semana 15](3-proyecto/)

---
← [Semana 14](../clasificacion-de-funciones-de-ventana-de-la-semana-14/) | [Semana 16 →](../semana-16-indices_y_funciones_integradas/)