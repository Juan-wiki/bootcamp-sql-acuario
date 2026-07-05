# Glosario — Semana 07

- **NULL**: representa un valor desconocido o ausente; no equivale a 0 ni a texto vacío.
- **IS NULL / IS NOT NULL**: operadores correctos para comparar con NULL (nunca usar `=`).
- **COALESCE**: devuelve el primer valor no-NULL de una lista de expresiones.
- **IFNULL**: versión de SQLite de COALESCE con exactamente 2 argumentos.
- **NULLIF**: devuelve NULL si dos valores son iguales; útil para evitar divisiones entre cero.
- **PRAGMA**: comando especial de SQLite para consultar o configurar metadatos (ej. estructura de tablas, claves foráneas).
- **Integridad referencial**: garantía de que una FOREIGN KEY siempre apunta a un registro que existe.
