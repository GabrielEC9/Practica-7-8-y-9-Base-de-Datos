--Tabla clientes
CREATE TABLE clientes (
    id_cliente INT PRIMARY KEY,
    nombre VARCHAR(60),
    correo VARCHAR(80) UNIQUE,
    telefono VARCHAR(20),
    fecha_registro DATE
);

INSERT INTO clientes VALUES
(1,'Ana López','ana@gmail.com','555123001','2024-01-10'),
(2,'Carlos Pérez','carlos@gmail.com','555123002','2024-01-11'),
(3,'María García','maria@gmail.com','555123003','2024-01-12'),
(4,'Luis Hernández','luis@gmail.com','555123004','2024-01-13'),
(5,'José Torres','jose@gmail.com','555123005','2024-01-14'),
(6,'Laura Díaz','laura@gmail.com','555123006','2024-01-15'),
(7,'Pedro Sánchez','pedro@gmail.com','555123007','2024-01-16'),
(8,'Daniela Cruz','daniela@gmail.com','555123008','2024-01-17'),
(9,'Miguel Ángel','miguel@gmail.com','555123009','2024-01-18'),
(10,'Sofía Romero','sofia@gmail.com','555123010','2024-01-19');

--Tabla productos
CREATE TABLE productos (
    id_producto INT PRIMARY KEY,
    nombre VARCHAR(80),
    categoria VARCHAR(40),
    precio DECIMAL(10,2),
    stock INT
);

INSERT INTO productos VALUES
(1,'Laptop Lenovo','Tecnología',14500.00,20),
(2,'Mouse Logitech','Tecnología',450.00,100),
(3,'Teclado Mecánico','Tecnología',1200.00,50),
(4,'Silla Gamer','Mobiliario',3800.00,15),
(5,'Monitor Samsung 27"','Tecnología',5200.00,25),
(6,'USB 64GB Kingston','Accesorios',250.00,200),
(7,'Audífonos Sony','Audio',1600.00,40),
(8,'Smartphone Xiaomi','Telefonía',7800.00,30),
(9,'Impresora HP','Oficina',2900.00,12),
(10,'Bocina Bluetooth JBL','Audio',2100.00,35);

--Tabla pedidos
CREATE TABLE pedidos (
    id_pedido INT PRIMARY KEY,
    fecha DATE,
    total DECIMAL(10,2),
    estado VARCHAR(20),
    id_cliente INT,
    FOREIGN KEY (id_cliente) REFERENCES clientes(id_cliente)
);

INSERT INTO pedidos VALUES
(1,'2024-02-01',5800.00,'Pagado',1),
(2,'2024-02-01',450.00,'Pagado',2),
(3,'2024-02-02',9400.00,'Enviado',3),
(4,'2024-02-03',250.00,'Pagado',4),
(5,'2024-02-03',7400.00,'Pendiente',5),
(6,'2024-02-04',2900.00,'Pagado',6),
(7,'2024-02-04',1600.00,'Enviado',7),
(8,'2024-02-05',2100.00,'Pagado',8),
(9,'2024-02-05',3800.00,'Pagado',9),
(10,'2024-02-05',5200.00,'Enviado',10);

--Tabla pagos
CREATE TABLE pagos (
    id_pago INT PRIMARY KEY,
    metodo VARCHAR(30),
    monto DECIMAL(10,2),
    fecha DATE,
    id_pedido INT,
    FOREIGN KEY (id_pedido) REFERENCES pedidos(id_pedido)
);

INSERT INTO pagos VALUES
(1,'Tarjeta',5800.00,'2024-02-01',1),
(2,'Efectivo',450.00,'2024-02-01',2),
(3,'Transferencia',9400.00,'2024-02-02',3),
(4,'Tarjeta',250.00,'2024-02-03',4),
(5,'Pendiente',0.00,'2024-02-03',5),
(6,'Tarjeta',2900.00,'2024-02-04',6),
(7,'Transferencia',1600.00,'2024-02-04',7),
(8,'Tarjeta',2100.00,'2024-02-05',8),
(9,'Efectivo',3800.00,'2024-02-05',9),
(10,'Transferencia',5200.00,'2024-02-05',10);

--Tabla detalle_pedido
CREATE TABLE detalle_pedido (
    id_detalle INT PRIMARY KEY,
    id_pedido INT,
    id_producto INT,
    cantidad INT,
    subtotal DECIMAL(10,2),
    FOREIGN KEY (id_pedido) REFERENCES pedidos(id_pedido),
    FOREIGN KEY (id_producto) REFERENCES productos(id_producto)
);

INSERT INTO detalle_pedido VALUES
(1,1,5,1,5200.00),
(2,1,6,2,600.00),
(3,2,2,1,450.00),
(4,3,1,1,14500.00),
(5,3,6,4,1000.00),
(6,4,6,1,250.00),
(7,5,8,1,7800.00),
(8,6,9,1,2900.00),
(9,7,7,1,1600.00),
(10,8,10,1,2100.00);
