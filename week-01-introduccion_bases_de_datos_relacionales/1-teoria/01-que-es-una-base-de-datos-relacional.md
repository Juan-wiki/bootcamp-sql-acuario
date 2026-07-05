# 01 — Qué es una base de datos relacional

Una **base de datos relacional** organiza la información en **tablas**
(también llamadas relaciones). Cada tabla representa un tipo de "cosa" del
mundo real, y se relaciona con otras tablas mediante claves.

## Ejemplo con nuestro dominio: Acuario 🐠

En un acuario real necesitamos llevar registro de varias cosas:

- Los **tanques** que tenemos (`tanks`)
- Las **especies** de peces que existen (`species`)
- Los **peces** individuales que viven en cada tanque (`fish`)
- Las **alimentaciones** que se les da (`feedings`)

Cada una de estas "cosas" se convierte en una tabla. Y están relacionadas:
un pez (`fish`) vive en un tanque (`tanks`) y pertenece a una especie
(`species`); una alimentación (`feedings`) se le da a un pez específico.

## ¿Por qué "relacional"?

Porque las tablas se **relacionan** entre sí a través de identificadores
(claves). Por ejemplo, la tabla `fish` tendría una columna `tank_id` que
indica en qué tanque vive ese pez — esa es la relación con la tabla `tanks`.

## Ventajas de este modelo

- Evita repetir la misma información muchas veces (duplicación).
- Permite hacer preguntas complejas combinando varias tablas.
- Garantiza consistencia: si cambias el nombre de una especie en un solo
  lugar, se refleja en todos los peces de esa especie.