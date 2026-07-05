# Glosario — Semana 15

- **LAG()**: función de ventana que accede al valor de una fila anterior dentro de la partición.
- **LEAD()**: función de ventana que accede al valor de una fila siguiente dentro de la partición.
- **FIRST_VALUE()**: devuelve el primer valor de la partición, según el orden definido.
- **LAST_VALUE()**: devuelve el último valor de la partición (requiere especificar el marco completo para funcionar correctamente).
- **Marco de ventana (frame)**: rango de filas que una función de ventana considera (ej. `RANGE BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING`).
- **VIEW (vista)**: consulta guardada con un nombre, reutilizable como si fuera una tabla.
- **CREATE OR REPLACE VIEW**: actualiza una vista existente sin necesidad de borrarla primero.
