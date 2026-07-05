# 03 — Tu primera consulta SELECT

La instrucción `SELECT` se usa para **consultar** (leer) datos de una tabla.

## Sintaxis básica

```sql
SELECT columna1, columna2
FROM nombre_tabla;
```

## Seleccionar todas las columnas

```sql
SELECT * FROM species;
```

El asterisco `*` significa "todas las columnas".

## Seleccionar columnas específicas

```sql
SELECT common_name, is_freshwater
FROM species;
```

## Ejemplo aplicado al Acuario

Si tenemos la tabla `fish`, para ver solo el nombre y la fecha de
nacimiento de cada pez:

```sql
SELECT name, birth_date
FROM fish;
```

## Usando alias con `AS`

Puedes renombrar una columna en el resultado:

```sql
SELECT common_name AS especie
FROM species;
```

## Punto clave

`SELECT` **nunca modifica** los datos — solo los muestra. Es la
instrucción más usada en SQL porque casi todo el trabajo diario es
consultar información.