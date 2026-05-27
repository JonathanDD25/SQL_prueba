-- Consulta 1 ordene el producto mas reciente al mas antiguo.

SELECT productos.nombre_producto AS productos,
categoria.nombre_categoria AS categoria, subcategoria.nombre_subcategoria AS subcategoria
FROM productos AS productos INNER JOIN subcategorias AS subcategoria
ON productos.id_subcategoria = subcategoria.id_subcategoria INNER JOIN categorias AS categoria
ON subcategoria.id_categoria = categoria.id_categoria ORDER BY productos.fecha_registro DESC;

-- consulta 2 ordene desde la venta mas reciente hasta la mas antigua.

SELECT clientes.nombre AS clientes, administradores.nombre AS administradores, ventas.total 
AS total_venta, ventas.fecha_venta AS fecha FROM ventas AS ventas
INNER JOIN clientes AS clientes ON ventas.id_cliente = clientes.id_cliente
INNER JOIN administradores AS administradores ON ventas.id_administrador = administradores.id_administrador
ORDER BY ventas.fecha_venta DESC;

-- consulta 3 muestre el detalle de venta 1

SELECT productos.nombre_producto AS productos, detalle_venta.cantidad AS cantidad,
detalle_venta.precio_unitario AS precio_unitario, detalle_venta.subtotal AS subtotal
FROM detalle_venta AS detalle_venta INNER JOIN productos AS productos
ON detalle_venta.id_producto = productos.id_producto
INNER JOIN ventas AS ventas ON detalle_venta.id_venta = ventas.id_venta
WHERE ventas.id_venta = 1;

-- consulta 4 liste producto, proveedor y nit del proveedor

SELECT productos.nombre_producto AS productos, proveedores.nombre_proveedor AS proveedores,
proveedores.nit AS nit FROM productos AS productos INNER JOIN proveedores AS proveedores
ON productos.id_proveedor = proveedores.id_proveedor;

-- consulta 5 muestre el total vendido por categoria utilizando funciones agregadas

SELECT categorias.nombre_categoria AS categorias, SUM(detalle_venta.subtotal) AS total_vendido
FROM detalle_venta AS detalle_venta INNER JOIN productos AS productos
ON detalle_venta.id_producto = productos.id_producto INNER JOIN subcategorias AS subcategorias
ON productos.id_subcategoria = subcategorias.id_subcategoria INNER JOIN categorias AS categorias
ON subcategorias.id_categoria = categorias.id_categoria GROUP BY categorias.nombre_categoria
ORDER BY total_vendido DESC;