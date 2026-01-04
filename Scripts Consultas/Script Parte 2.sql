-- Parte 2: Operadores Avanzados del Álgebra Relacional

-- Ejercicio 2.1 JOIN

-- Consulta 1
SELECT *
FROM clientes
NATURAL JOIN pedidos;

-- Consulta 2
SELECT *
FROM clientes
NATURAL JOIN pedidos
NATURAL JOIN detalle_pedido;

-- Consulta 3
SELECT nombre, fecha, total
FROM clientes
NATURAL JOIN pedidos;

-- Consulta 4
SELECT c.nombre, p.id_pedido, p.total
FROM clientes c
JOIN pedidos p
ON c.id_cliente = p.id_cliente;

-- Consulta 5
SELECT c.nombre, p.total
FROM clientes c
JOIN pedidos p
ON c.id_cliente = p.id_cliente
WHERE p.total > 1000;

-- Consulta 6
SELECT c.nombre, p.fecha, p.total
FROM clientes c
JOIN pedidos p
ON c.id_cliente = p.id_cliente
AND p.total > 500
AND p.fecha > '2024-01-10';

-- Consulta 7
SELECT c.nombre, p.id_pedido
FROM clientes c
LEFT JOIN pedidos p
ON c.id_cliente = p.id_cliente;

-- Consulta 8
SELECT c.nombre, p.id_pedido
FROM clientes c
RIGHT JOIN pedidos p
ON c.id_cliente = p.id_cliente;

-- Consulta 9
SELECT c.nombre, p.id_pedido
FROM clientes c
LEFT JOIN pedidos p
ON c.id_cliente = p.id_cliente
UNION
SELECT c.nombre, p.id_pedido
FROM clientes c
RIGHT JOIN pedidos p
ON c.id_cliente = p.id_cliente;

-- Consulta 10
SELECT DISTINCT c.*
FROM clientes c
WHERE EXISTS (
    SELECT 1
    FROM pedidos p
    WHERE p.id_cliente = c.id_cliente
);

-- Consulta 11
SELECT c.*
FROM clientes c
WHERE NOT EXISTS (
    SELECT 1
    FROM pedidos p
    WHERE p.id_cliente = c.id_cliente
);

-- Consulta 12
SELECT DISTINCT c.nombre
FROM clientes c
WHERE EXISTS (
    SELECT 1
    FROM pedidos p
    JOIN detalle_pedido d ON p.id_pedido = d.id_pedido
    JOIN productos pr ON d.id_producto = pr.id_producto
    WHERE p.id_cliente = c.id_cliente
      AND pr.nombre = 'Laptop Lenovo'
);

-- Consulta 13
SELECT c1.nombre, c2.nombre, c1.correo, c2.correo
FROM clientes c1
JOIN clientes c2
ON split_part(c1.correo, '@', 2) = split_part(c2.correo, '@', 2)
AND c1.id_cliente <> c2.id_cliente;

-- Consulta 14
SELECT p1.id_cliente, p1.id_pedido, p2.id_pedido
FROM pedidos p1
JOIN pedidos p2
ON p1.id_cliente = p2.id_cliente
AND p1.id_pedido <> p2.id_pedido;

-- Consulta 15
SELECT p1.nombre, p2.nombre, p1.precio
FROM productos p1
JOIN productos p2
ON p1.precio = p2.precio
AND p1.id_producto <> p2.id_producto;


-- Ejercicio 2.2 Funciones de Agregación

-- Consulta 16
SELECT COUNT(*) AS total_clientes
FROM clientes;

-- Consulta 17
SELECT COUNT(DISTINCT categoria)
FROM productos;

-- Consulta 18
SELECT SUM(stock)
FROM productos;

-- Consulta 19
SELECT AVG(precio)
FROM productos;

-- Consulta 20
SELECT MAX(precio)
FROM productos;

-- Consulta 21
SELECT MIN(precio)
FROM productos;

-- Consulta 22
SELECT MIN(precio), MAX(precio), AVG(precio)
FROM productos;

-- Consulta 23
SELECT SUM(stock)
FROM productos
WHERE categoria = 'Tecnología';

-- Consulta 24
SELECT categoria, SUM(stock)
FROM productos
GROUP BY categoria
HAVING SUM(stock) > 50;

-- Consulta 25
SELECT c.nombre, SUM(p.total)
FROM clientes c
JOIN pedidos p ON c.id_cliente = p.id_cliente
GROUP BY c.nombre;


-- Ejercicio 2.3 Operador de Agrupación

-- Consulta 26
SELECT id_cliente, COUNT(id_pedido)
FROM pedidos
GROUP BY id_cliente;

-- Consulta 27
SELECT id_cliente, SUM(total)
FROM pedidos
GROUP BY id_cliente;

-- Consulta 28
SELECT categoria, AVG(precio)
FROM productos
GROUP BY categoria;

-- Consulta 29
SELECT categoria, MAX(precio), MIN(precio)
FROM productos
GROUP BY categoria;

-- Consulta 30
SELECT id_cliente, estado, SUM(total)
FROM pedidos
GROUP BY id_cliente, estado;

-- Consulta 31
SELECT id_cliente, SUM(total)
FROM pedidos
WHERE estado = 'Pagado'
GROUP BY id_cliente;

-- Consulta 32
SELECT id_cliente, SUM(total)
FROM pedidos
GROUP BY id_cliente
HAVING SUM(total) > 5000;

-- Consulta 33
SELECT c.nombre, SUM(p.total)
FROM clientes c
JOIN pedidos p ON c.id_cliente = p.id_cliente
GROUP BY c.nombre;

-- Consulta 34
SELECT categoria, SUM(stock), AVG(stock), MAX(stock)
FROM productos
GROUP BY categoria;

-- Consulta 35
SELECT id_cliente, SUM(total)
FROM pedidos
GROUP BY id_cliente
HAVING SUM(total) > (
    SELECT AVG(total) FROM pedidos
);


-- Ejercicio 2.4 Operador de División

-- Consulta 36
SELECT c.id_cliente, c.nombre
FROM clientes c
WHERE NOT EXISTS (
    SELECT p.id_producto
    FROM productos p
    WHERE p.categoria = 'Audio'
      AND NOT EXISTS (
          SELECT 1
          FROM pedidos pe
          JOIN detalle_pedido d ON pe.id_pedido = d.id_pedido
          WHERE pe.id_cliente = c.id_cliente
            AND d.id_producto = p.id_producto
      )
);

-- Consulta 37
SELECT c.id_cliente, c.nombre
FROM clientes c
WHERE NOT EXISTS (
    SELECT p.id_producto
    FROM productos p
    WHERE NOT EXISTS (
        SELECT 1
        FROM pedidos pe
        JOIN detalle_pedido d ON pe.id_pedido = d.id_pedido
        WHERE pe.id_cliente = c.id_cliente
          AND d.id_producto = p.id_producto
    )
);

-- Consulta 38
SELECT c.id_cliente, c.nombre
FROM clientes c
WHERE NOT EXISTS (
    SELECT p.id_producto
    FROM productos p
    WHERE p.categoria = 'Tecnología'
      AND NOT EXISTS (
          SELECT 1
          FROM pedidos pe
          JOIN detalle_pedido d ON pe.id_pedido = d.id_pedido
          WHERE pe.id_cliente = c.id_cliente
            AND d.id_producto = p.id_producto
      )
);

-- Consulta 39
SELECT c.id_cliente, c.nombre
FROM clientes c
WHERE NOT EXISTS (
    SELECT p.id_producto
    FROM productos p
    WHERE p.precio > 2000
      AND NOT EXISTS (
          SELECT 1
          FROM pedidos pe
          JOIN detalle_pedido d ON pe.id_pedido = d.id_pedido
          WHERE pe.id_cliente = c.id_cliente
            AND d.id_producto = p.id_producto
      )
);

-- Consulta 40
SELECT c.id_cliente, c.nombre
FROM clientes c
WHERE NOT EXISTS (
    SELECT DISTINCT d.id_producto
    FROM detalle_pedido d
    WHERE NOT EXISTS (
        SELECT 1
        FROM pedidos pe
        JOIN detalle_pedido d2 ON pe.id_pedido = d2.id_pedido
        WHERE pe.id_cliente = c.id_cliente
          AND d2.id_producto = d.id_producto
    )
);
