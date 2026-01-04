-- Parte 3: Cálculo Relacional

-- Ejercicio 3.1 CRT

-- Consulta 1
SELECT nombre FROM clientes;

-- Consulta 2
SELECT nombre
FROM clientes
WHERE fecha_registro > '2024-01-12';

-- Consulta 3
SELECT nombre
FROM productos
WHERE precio > 3000;

-- Consulta 4
SELECT nombre
FROM productos
WHERE categoria = 'Tecnología' AND stock > 20;

-- Consulta 5
SELECT id_pedido
FROM pedidos
WHERE estado = 'Pagado' OR estado = 'Enviado';

-- Consulta 6
SELECT DISTINCT c.nombre
FROM clientes c
JOIN pedidos p ON c.id_cliente = p.id_cliente;

-- Consulta 7
SELECT DISTINCT p.nombre
FROM productos p
JOIN detalle_pedido d ON p.id_producto = d.id_producto;

-- Consulta 8
SELECT c.nombre
FROM clientes c
WHERE NOT EXISTS (
  SELECT 1
  FROM pedidos p
  WHERE p.id_cliente = c.id_cliente
    AND p.estado <> 'Pagado'
);

-- Consulta 9
SELECT DISTINCT p.nombre
FROM productos p
JOIN detalle_pedido d ON p.id_producto = d.id_producto
WHERE d.cantidad > 1;

-- Consulta 10
SELECT p.id_pedido
FROM pedidos p
WHERE NOT EXISTS (
  SELECT 1
  FROM detalle_pedido d
  JOIN productos pr ON d.id_producto = pr.id_producto
  WHERE d.id_pedido = p.id_pedido
    AND pr.categoria <> 'Tecnología'
);

-- Consulta 11
SELECT DISTINCT c.nombre
FROM clientes c
JOIN pedidos pe ON c.id_cliente = pe.id_cliente
JOIN detalle_pedido d ON pe.id_pedido = d.id_pedido
JOIN productos p ON d.id_producto = p.id_producto
WHERE p.categoria = 'Audio';

-- Consulta 12
SELECT p.id_pedido
FROM pedidos p
JOIN pagos pa ON p.id_pedido = pa.id_pedido
WHERE pa.metodo = 'Pendiente';

-- Consulta 13
SELECT nombre
FROM productos
WHERE stock > 10;

-- Consulta 14
SELECT DISTINCT c.nombre
FROM clientes c
JOIN pedidos p ON c.id_cliente = p.id_cliente
WHERE p.total > 5000;

-- Consulta 15
SELECT DISTINCT c.nombre
FROM clientes c
JOIN pedidos pe ON c.id_cliente = pe.id_cliente
JOIN pagos pa ON pe.id_pedido = pa.id_pedido
WHERE pa.metodo = 'Tarjeta';


-- Ejercicio 3.2 CRD

-- Consulta 1
SELECT nombre
FROM clientes;

-- Consulta 2
SELECT nombre, correo
FROM clientes;

-- Consulta 3
SELECT nombre
FROM productos
WHERE precio > 3000;

-- Consulta 4
SELECT DISTINCT c.nombre
FROM clientes c
JOIN pedidos p ON c.id_cliente = p.id_cliente;

-- Consulta 5
SELECT c.nombre
FROM clientes c
WHERE NOT EXISTS (
  SELECT 1
  FROM pedidos p
  WHERE p.id_cliente = c.id_cliente
    AND p.estado <> 'Pagado'
);

-- Consulta 6
SELECT c.nombre, p.total
FROM clientes c
JOIN pedidos p ON c.id_cliente = p.id_cliente;

-- Consulta 7
SELECT DISTINCT c.nombre
FROM clientes c
LEFT JOIN pedidos p ON c.id_cliente = p.id_cliente;

-- Consulta 8
SELECT p.nombre
FROM productos p
WHERE NOT EXISTS (
  SELECT 1
  FROM detalle_pedido d
  WHERE d.id_producto = p.id_producto
);

-- Consulta 9
SELECT DISTINCT c.nombre
FROM clientes c
JOIN pedidos pe ON c.id_cliente = pe.id_cliente
JOIN detalle_pedido d ON pe.id_pedido = d.id_pedido
JOIN productos p ON d.id_producto = p.id_producto
WHERE p.categoria = 'Audio';

-- Consulta 10
SELECT c.nombre
FROM clientes c
WHERE NOT EXISTS (
  SELECT 1
  FROM pedidos pe
  JOIN detalle_pedido d ON pe.id_pedido = d.id_pedido
  JOIN productos p ON d.id_producto = p.id_producto
  WHERE pe.id_cliente = c.id_cliente
    AND p.categoria <> 'Tecnología'
);


-- Ejercicio 3.3 Equivalencia

-- Consulta 1
SELECT *
FROM productos
WHERE stock < 20;

-- Consulta 2
SELECT nombre
FROM productos
WHERE categoria = 'Tecnología';

-- Consulta 3
SELECT c.nombre, p.estado
FROM clientes c
JOIN pedidos p ON c.id_cliente = p.id_cliente;

-- Consulta 4
SELECT c.nombre, pr.nombre
FROM clientes c
JOIN pedidos pe ON c.id_cliente = pe.id_cliente
JOIN detalle_pedido d ON pe.id_pedido = d.id_pedido
JOIN productos pr ON d.id_producto = pr.id_producto;

-- Consulta 5
SELECT COUNT(*) AS total_pedidos
FROM pedidos;

-- Consulta 6
SELECT id_cliente, SUM(total)
FROM pedidos
GROUP BY id_cliente;

-- Consulta 7
SELECT nombre
FROM clientes c
WHERE EXISTS (
  SELECT 1
  FROM pedidos p
  WHERE p.id_cliente = c.id_cliente
);

-- Consulta 8
SELECT nombre
FROM productos p
WHERE NOT EXISTS (
  SELECT 1
  FROM detalle_pedido d
  WHERE d.id_producto = p.id_producto
);

-- Consulta 9
SELECT c.nombre
FROM clientes c
WHERE NOT EXISTS (
  SELECT 1
  FROM pedidos p
  WHERE p.id_cliente = c.id_cliente
    AND p.estado <> 'Pagado'
);

-- Consulta 10
SELECT c.nombre
FROM clientes c
WHERE NOT EXISTS (
  SELECT DISTINCT categoria
  FROM productos pr
  WHERE NOT EXISTS (
    SELECT 1
    FROM pedidos pe
    JOIN detalle_pedido d ON pe.id_pedido = d.id_pedido
    WHERE pe.id_cliente = c.id_cliente
      AND d.id_producto = pr.id_producto
  )
);
