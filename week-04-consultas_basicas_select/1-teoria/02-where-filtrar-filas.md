# 02 — WHERE: filtrar filas

`WHERE` filtra qué filas se muestran, según una condición.

## Operadores de comparación

| Operador | Significado         |
|----------|----------------------|
| `=`      | igual a               |
| `!=` o `<>` | distinto de         |
| `>`      | mayor que              |
| `<`      | menor que              |
| `>=`     | mayor o igual          |
| `<=`     | menor o igual          |

## Ejemplo — peces de un tanque específico

```sql
SELECT * FROM fish
WHERE tank_id = 1;
```

## Combinar condiciones con AND / OR

```sql
SELECT * FROM species
WHERE is_freshwater = 1 AND common_name != 'Guppy';
```

```sql
SELECT * FROM tanks
WHERE capacity_liters < 100 OR capacity_liters > 250;
```

## Filtrar por rango con BETWEEN

```sql
SELECT * FROM tanks
WHERE capacity_liters BETWEEN 100 AND 250;
```

## Filtrar por lista de valores con IN

```sql
SELECT * FROM species
WHERE common_name IN ('Guppy', 'Betta', 'Molly');
```

## Buscar texto con LIKE

```sql
SELECT * FROM fish
WHERE name LIKE 'N%';
```

El `%` es un comodín: aquí busca nombres que **empiecen** con "N".