--ventas_tech_db.sql

--SECCIÓN 1 - DROP TABLES
DROP TABLE IF EXISTS ventas;
DROP TABLE IF EXISTS productos;
DROP TABLE IF EXISTS clientes;
DROP TABLE IF EXISTS categorias;

--CREAR LA BASE DE DATOS
CREATE DATABASE Ventas_Tech_DB;

--SECCIÓN 2 - CREATE TABLES
--TABLA CATEGORIAS
CREATE TABLE categorias (
id_categoria int NOT NULL IDENTITY (1,1) PRIMARY KEY,
nombre_categoria varchar(50) NOT NULL,
descripcion varchar(200)
);

--TABLA CLIENTES
CREATE TABLE clientes (
id_cliente int NOT NULL IDENTITY (1,1) PRIMARY KEY,
nombre varchar(100) NOT NULL,
email varchar(100) UNIQUE,
ciudad varchar(50),
fecha_registro date NOT NULL
);

--TABLA PRODUCTOS
CREATE TABLE productos (
id_producto int NOT NULL IDENTITY (1,1) PRIMARY KEY,
nombre_producto varchar(100) NOT NULL,
id_categoria INT,
precio DECIMAL(10,2) NOT NULL, 
stock int default 0,
activo bit default 1,

FOREIGN KEY (id_categoria)
REFERENCES categorias(id_categoria)
);

--TABLA VENTAS
CREATE TABLE ventas (
id_venta int NOT NULL IDENTITY (1,1) PRIMARY KEY,
id_cliente INT,
id_producto INT,
cantidad int NOT NULL, 
precio_unitario DECIMAL(10,2) NOT NULL,
fecha_venta DATE NOT NULL,

FOREIGN KEY(id_cliente)
REFERENCES clientes(id_cliente),

FOREIGN KEY (id_producto)
REFERENCES productos(id_producto),

);

--SECCIÓN 3 INSERT DATA
--en categorias — 4 registros
INSERT INTO categorias 
(nombre_categoria, descripcion) 
VALUES
  ('Computación', 'Laptops, PCs y monitores'),
  ('Accesorios', 'Periféricos y complementos'),
  ('Audio', 'Auriculares y parlantes'),
  ('Almacenamiento', 'Discos y memorias');

 -- en clientes — 5 registros
 INSERT INTO clientes ( nombre, email, ciudad, fecha_registro) VALUES
  ('María López',  'maria@mail.com',  'Buenos Aires', '2024-01-05'),
  ('Carlos Ruiz',  'carlos@mail.com', 'Córdoba',      '2024-01-10'),
  ('Ana Gómez',    'ana@mail.com',    'Rosario',      '2024-02-01'),
  ('Pedro Sanz',   'pedro@mail.com',  'Mendoza',      '2024-02-15'),
  ('Laura Torres', 'laura@mail.com',  'Tucumán',      '2024-03-01');

  --en productos — 6 registros
  INSERT INTO productos (nombre_producto, id_categoria, precio, stock, activo) VALUES
  ('Laptop Pro 15',      1, 1200.00, 15, 1),
  ('Mouse Inalámbrico',  2,   28.00, 80, 1),
  ('Monitor 4K 27',      1,  450.00, 12, 1),
  ('Auriculares BT Pro', 3,  120.00, 35, 1),
  ('SSD Externo 1TB',    4,  130.00, 18, 1),
  ('Teclado Mecánico',   2,   95.00, 40, 1);

  --en ventas — 10 registros
  INSERT INTO ventas (id_cliente, id_producto, cantidad, precio_unitario, fecha_venta) VALUES
  (1, 1, 2, 1200.00, '2024-03-05'),
  (2, 2, 5,   28.00, '2024-03-06'),
  (3, 3, 1,  450.00, '2024-03-07'),
  (1, 4, 2,  120.00, '2024-03-08'),
  (4, 5, 3,  130.00, '2024-03-10'),
  (2, 6, 4,   95.00, '2024-03-11'),
  (5, 1, 1, 1200.00, '2024-03-12'),
  (3, 2, 8,   28.00, '2024-03-13'),
  (4, 4, 1,  120.00, '2024-03-14'),
  (5, 3, 2,  450.00, '2024-03-15');

  --SECCIÓN 4 - VALIDACIÓN
SELECT * FROM categorias;   -- esperado: 4 filas
SELECT * FROM clientes;     -- esperado: 5 filas
SELECT * FROM productos;    -- esperado: 6 filas
SELECT * FROM ventas;       -- esperado: 10 filas

