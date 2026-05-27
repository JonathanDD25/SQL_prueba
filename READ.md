1. Caso de Estudio
Una tienda tecnológica necesita almacenar información relacionada con:

productos
categorías
subcategorías
proveedores
clientes
ventas
administradores

La empresa desea organizar correctamente la información para evitar redundancia, mantener integridad de
datos y facilitar consultas SQL complejas.

2. Reglas de Negocio
Analice cuidadosamente las siguientes reglas:

Un cliente puede realizar múltiples compras.
Una venta puede contener múltiples productos.
Un producto puede aparecer en múltiples ventas.
Cada producto pertenece a una única subcategoría.
Cada subcategoría pertenece a una única categoría.
Un proveedor puede suministrar muchos productos.
Un administrador registra las ventas realizadas.

Cada venta debe almacenar:
cliente
administrador
fecha
total

3. Instrucciones
A partir del caso de estudio y las reglas de negocio, el aprendiz deberá:

1. Identificar las entidades del sistema.
2. Identificar atributos principales y claves primarias.
3. Identificar relaciones y cardinalidades.
4. Diseñar el modelo entidad-relación (ER).
5. Aplicar normalización hasta 3FN.
6. Construir el script SQL de creación de tablas.
7. Insertar datos de prueba coherentes.
8. Resolver las consultas SQL solicitadas utilizando INNER JOIN.

4. Requisitos Técnicos
Las consultas deben cumplir obligatoriamente con las siguientes reglas:

Prohibido usar SELECT *
Todas las consultas deben usar alias
Debe utilizar INNER JOIN explícito
Las columnas deben estar correctamente nombradas
Debe usar ORDER BY cuando se solicite
Debe usar funciones agregadas cuando se solicite
El resultado debe coincidir exactamente con lo solicitado