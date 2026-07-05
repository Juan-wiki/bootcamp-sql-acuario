# 01 — BETWEEN e IN

## BETWEEN — filtrar por rango

```sql
SELECT * FROM tanks
WHERE capacity_liters BETWEEN 100 AND 250;
```

Es equivalente a escribir:

```sql
SELECT * FROM tanks
WHERE capacity_liters >= 100 AND capacity_liters <= 250;
```

`BETWEEN` **incluye** ambos extremos (100 y 250 también cuentan).

## BETWEEN con fechas

```sql
SELECT * FROM feedings
WHERE fed_at BETWEEN '2026-07-01' AND '2026-07-03';
```

## IN — filtrar por una lista de valores

```sql
SELECT * FROM species
WHERE common_name IN ('Guppy', 'Betta', 'Molly');
```

Es equivalente (pero más corto y claro) a:

```sql
SELECT * FROM species
WHERE common_name = 'Guppy' OR common_name = 'Betta' OR common_name = 'Molly';
```

## NOT IN — excluir una lista de valores

```sql
SELECT * FROM species
WHERE common_name NOT IN ('Guppy', 'Betta');
```

Muestra todas las especies **excepto** esas dos.

## IN con subconsultas (adelanto)

Más adelante en el bootcamp verás que `IN` también puede recibir el
resultado de otra consulta, no solo una lista escrita a mano:

```sql
SELECT * FROM fish
WHERE tank_id IN (SELECT id FROM tanks WHERE capacity_liters > 200);
```