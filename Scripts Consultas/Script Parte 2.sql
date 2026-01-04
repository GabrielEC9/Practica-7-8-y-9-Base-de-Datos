-- Ejercicio 2.1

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
    JOIN detalle_pedido d
        ON p.id_pedido = d.id_pedido
    JOIN productos pr
        ON d.id_producto = pr.id_producto
    WHERE p.id_cliente = c.id_cliente
      AND pr.nombre = 'Laptop Lenovo'
);

-- Consulta 13
SELECT 
  c1.nombre AS cliente1,
  c2.nombre AS cliente2,
  c1.correo AS correo1,
  c2.correo AS correo2
FROM clientes c1
JOIN clientes c2
ON split_part(c1.correo, '@', 2) = split_part(c2.correo, '@', 2)
AND c1.id_cliente <> c2.id_cliente;

-- Consulta 14
SELECT 
  p1.id_cliente,
  p1.id_pedido AS pedido1,
  p2.id_pedido AS pedido2
FROM pedidos p1
JOIN pedidos p2
  ON p1.id_cliente = p2.id_cliente
 AND p1.id_pedido <> p2.id_pedido;

-- Consulta 15
SELECT 
  p1.nombre AS producto1,
  p2.nombre AS producto2,
  p1.precio
FROM productos p1
JOIN productos p2
  ON p1.precio = p2.precio
 AND p1.id_producto <> p2.id_producto;
