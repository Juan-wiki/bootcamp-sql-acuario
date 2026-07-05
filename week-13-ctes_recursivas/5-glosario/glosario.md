# Glosario — Semana 13

- **CTE recursiva**: CTE que se referencia a sí misma, ejecutándose repetidamente hasta una condición de parada.
- **Caso base (ancla)**: primera parte de una CTE recursiva, que no referencia la CTE misma.
- **Caso recursivo**: parte de la CTE que sí se referencia a sí misma, avanzando un paso en cada iteración.
- **WITH RECURSIVE**: palabra clave que habilita una CTE recursiva.
- **Ciclo**: situación donde la recursión nunca termina porque los datos forman un bucle (ej. un pez que es su propio ancestro).
- **SERIAL**: tipo de columna en PostgreSQL que autoincrementa (equivalente a `INTEGER PRIMARY KEY` autoincremental de SQLite).

## Nota sobre el cambio de motor

Desde esta semana usamos PostgreSQL en vez de SQLite. Diferencias clave:
- `SERIAL` en vez de `INTEGER PRIMARY KEY` para autoincremento.
- `DATE '2026-07-01' + INTERVAL '1 day'` en vez de manipular texto de fechas.
- Tipos `ARRAY` nativos, útiles para detectar ciclos en recursión.
