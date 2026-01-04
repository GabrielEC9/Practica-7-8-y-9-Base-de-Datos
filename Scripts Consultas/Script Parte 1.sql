-- Ejercicio 1.2

-- Consulta 1
SELECT * FROM Productos
WHERE id_producto = 3;

-- Consulta 2
SELECT * FROM pagos
WHERE metodo <> 'Transferencia';

-- Consulta 3
SELECT * FROM Productos
WHERE precio > 500;

-- Consulta 4
SELECT * FROM productos
WHERE precio > 200 AND id_producto = 2;

-- Consulta 5
SELECT * FROM clientes
WHERE fecha_registro = '2024-01-10' OR nombre = 'María García';

-- Consulta 6
SELECT * FROM pedidos
WHERE estado <> 'Enviado';

-- Consulta 7
SELECT * FROM productos
WHERE precio > 200 AND (id_producto = 1 OR id_producto = 3);

-- Consulta 8
SELECT * FROM productos
WHERE nombre LIKE '%Sony%';

-- Consulta 9
SELECT * FROM Clientes
WHERE telefono IS NULL;

-- Consulta 10
SELECT * FROM productos
WHERE precio BETWEEN 200 AND 800;


-- Ejercicio 1.3

-- Consulta 1
SELECT DISTINCT nombre FROM clientes;

-- Consulta 2
SELECT DISTINCT nombre, telefono FROM clientes;

-- Consulta 3
SELECT DISTINCT nombre AS cliente_nombre,
       telefono AS numero_celular
FROM clientes;

-- Consulta 4
SELECT DISTINCT categoria FROM productos;

-- Consulta 5
SELECT nombre,
       precio * 1.16 AS precio_con_iva
FROM productos;

-- Consulta 6
SELECT DISTINCT id_pedido FROM pedidos;

-- Consulta 7
SELECT id_producto, nombre, categoria, precio
FROM productos;

-- Consulta 8
SELECT DISTINCT precio
FROM productos
WHERE categoria = 'Tecnología';

-- Consulta 9
SELECT DISTINCT c.nombre, p.total
FROM clientes c
JOIN pedidos p ON c.id_cliente = p.id_cliente;

-- Consulta 10
SELECT DISTINCT nombre
FROM productos
WHERE precio < 0;


-- Ejercicio 1.4

-- Unión 1
SELECT nombre, correo
FROM clientes
WHERE nombre LIKE 'A%'
UNION
SELECT nombre, correo
FROM clientes
WHERE nombre LIKE 'M%';

-- Unión 2
SELECT * FROM pedidos
WHERE estado = 'Pagado'
UNION
SELECT * FROM pedidos
WHERE estado = 'Pendiente';

-- Unión 3
SELECT nombre FROM clientes
UNION
SELECT nombre FROM productos;

-- Unión 4
SELECT nombre FROM productos
WHERE precio > 1000000
UNION
SELECT nombre FROM productos;


-- Intersección 1
SELECT nombre FROM clientes
WHERE nombre LIKE '%a%'
INTERSECT
SELECT nombre FROM clientes
WHERE nombre LIKE '%o%';

-- Intersección 2
SELECT nombre FROM productos
WHERE precio > 500
INTERSECT
SELECT nombre FROM productos
WHERE categoria = 'Tecnología';

-- Intersección 3
SELECT nombre FROM clientes
WHERE nombre = 'Luis'
INTERSECT
SELECT nombre FROM clientes
WHERE nombre = 'Ana';

-- Intersección 4
SELECT categoria FROM productos
INTERSECT
SELECT metodo FROM pagos;


-- Ejercicio 1.5

-- Consulta 1
SELECT *
FROM clientes, productos;

-- Consulta 2
SELECT *
FROM clientes, pedidos
WHERE clientes.id_cliente = pedidos.id_cliente;

-- Consulta 3
SELECT *
FROM clientes, pedidos, pagos;

-- Consulta 4
SELECT clientes.nombre, pedidos.id_pedido
FROM clientes, pedidos;

-- Consulta 5
SELECT C.nombre AS nombre_cliente,
       P.nombre AS nombre_producto
FROM clientes AS C, productos AS P;
