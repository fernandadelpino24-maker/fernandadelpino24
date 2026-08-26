-- Genera una consulta que muestre el nombre del cliente, producto comprado y nombre de la tienda, solo para ventas realizadas en julio
SELECT c.nombre, p.nombre_producto, s.nombre_sucursal
FROM ventas 
JOIN clientes c ON ventas.id_cliente = c.id_cliente
JOIN productos p ON ventas.id_producto = p.id_producto
JOIN sucursales s ON ventas.id_sucursal = s.id_sucursal
WHERE ventas.fecha BETWEEN '2024-07-01' AND '2024-07-31'

-- Genera una consulta que indique el total de ventas por ciudad de tienda
SELECT s.ciudad,
SUM (ventas.total) AS total_ventas
FROM ventas
JOIN sucursales s ON ventas.id_sucursal = s.id_sucursal
GROUP BY s.ciudad

-- Consulta que muestre el nombre de producto y cantidad total vendida, pero solo para productos con más de 1 unidad vendida.
SELECT p.nombre_producto,
SUM (v.cantidad) AS total_vendido
FROM ventas v
JOIN productos p ON v.id_producto = p.id_producto
GROUP BY p.nombre_producto
HAVING SUM(v.cantidad) > 1

-- Consulta que indique cuántas ventas realizó cada sucursal y el promedio de total vendido por venta
SELECT s.nombre_sucursal,
COUNT (v.id_venta) AS cantidad_ventas,
AVG (v.total) AS promedio_venta
FROM ventas v 
JOIN sucursales s ON v.id_sucursal = s.id_sucursal
GROUP BY s.nombre_sucursal

--Subconsulta que liste los clientes que han realizado compras mayores al promedio general de ventas
SELECT DISTINCT c.nombre
FROM clientes c 
JOIN ventas v ON c.id_cliente = v.id_cliente
WHERE v.total >(SELECT AVG (total) FROM ventas)

-- Subconsulta que muestre el nombre del producto más caro vendido.
SELECT DISTINCT p.nombre_producto
FROM productos p
JOIN ventas v ON p.id_producto = v.id_producto
WHERE p.precio = (
    SELECT MAX (p2.precio) 
    FROM productos p2
    JOIN ventas v2 ON p2.id_producto = v2.id_producto
);


