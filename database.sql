CREATE DATABASE IF NOT EXISTS tienda_tec;
use tienda_tec;

CREATE TABLE administradores (
    id_administrador INT PRIMARY KEY AUTO_INCREMENT,
    nombre VARCHAR(50),
    usuario VARCHAR(50)
);

CREATE TABLE clientes (
    id_cliente INT PRIMARY KEY AUTO_INCREMENT,
    nombre VARCHAR(50),
    correo VARCHAR(60),
    telefono VARCHAR(20)
);

CREATE TABLE proveedores (
    id_proveedor INT PRIMARY KEY AUTO_INCREMENT,
    nombre_proveedor VARCHAR(50),
    nit VARCHAR(20),
    telefono VARCHAR(20)
);

CREATE TABLE categorias (
    id_categoria INT PRIMARY KEY AUTO_INCREMENT,
    nombre_categoria VARCHAR(50)
);

CREATE TABLE subcategorias (
    id_subcategoria INT PRIMARY KEY AUTO_INCREMENT,
    nombre_subcategoria VARCHAR(50),
    id_categoria INT,
    FOREIGN KEY (id_categoria) REFERENCES categorias(id_categoria)
);

CREATE TABLE productos (
    id_producto INT PRIMARY KEY AUTO_INCREMENT,
    nombre_producto VARCHAR(50),
    precio DECIMAL(10,2),
    fecha_registro DATETIME DEFAULT CURRENT_TIMESTAMP,
    id_subcategoria INT,
    id_proveedor INT,
    FOREIGN KEY (id_subcategoria) REFERENCES subcategorias(id_subcategoria),
    FOREIGN KEY (id_proveedor) REFERENCES proveedores(id_proveedor)
);

CREATE TABLE ventas (
    id_venta INT PRIMARY KEY AUTO_INCREMENT,
    fecha_venta DATETIME DEFAULT CURRENT_TIMESTAMP,
    total DECIMAL(10,2),
    id_cliente INT,
    id_administrador INT,
    FOREIGN KEY (id_cliente) REFERENCES clientes(id_cliente),
    FOREIGN KEY (id_administrador) REFERENCES administradores(id_administrador)
    );
    
CREATE TABLE detalle_venta (
    id_detalle INT PRIMARY KEY AUTO_INCREMENT,
    cantidad INT,
    precio_unitario DECIMAL(10,2),
    subtotal DECIMAL(10,2),
	id_venta INT,
    id_producto INT,
    FOREIGN KEY (id_venta) REFERENCES ventas(id_venta),
    FOREIGN KEY (id_producto) REFERENCES productos(id_producto)
);


INSERT INTO categorias(nombre_categoria) VALUES
('Tecnología'),
('Hogar'),
('Gaming');

INSERT INTO subcategorias(nombre_subcategoria, id_categoria) VALUES
('Audio', 1),
('Cocina', 2),
('Controles', 3);

INSERT INTO proveedores(nombre_proveedor, nit, telefono) VALUES
('Sony Colombia', '9000000', '3034441177'),
('Oster SAS', '8000000', '3014556677'),
('Xbox Tech', '7000000', '3044442222');

INSERT INTO productos (nombre_producto, precio, fecha_registro, id_subcategoria, id_proveedor) VALUES
('Microfono sony', 400000, '2026-05-01', 1, 1),
('Lava vajillas', 600000, '2026-05-10', 2, 2),
('Xbox series', 3500000, '2026-05-15', 3, 3);

INSERT INTO clientes(nombre, correo, telefono) VALUES
('Edwin perez', 'edwin@m.com', '3001111111'),
('Maria Cepedes', 'maria@m.com', '3044445556'),
('Juan Martillo', 'juan@m.com', '3032777888');

INSERT INTO administradores(nombre, usuario) VALUES
('Karen Peña', 'karenp'),
('Jose Carmen', 'jcarmen'),
('Sofia mendez', 'sofiam');

INSERT INTO ventas
(fecha_venta, total, id_cliente, id_administrador) VALUES
('2026-05-20', 400000, 1, 1),
('2026-05-20', 600000, 2, 2),
('2026-05-22', 250000, 3, 3);

INSERT INTO detalle_venta
(id_venta, id_producto, cantidad, precio_unitario, subtotal) VALUES
(1, 1, 1, 400000, 400000),
(1, 2, 1, 600000, 600000),
(2, 3, 1, 3500000, 3500000);