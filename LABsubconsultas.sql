USE w3schools;
 
SELECT COUNT(DISTINCT o.customer_id) AS clientes_con_shipped
FROM orders o
WHERE o.status = 'Shipped';
 
SELECT c.customer_name, o.order_id, o.order_date, o.status,
       CONCAT(e.first_name, ' ', e.last_name) AS empleado
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
LEFT JOIN employees e ON o.employee_id = e.employee_id;
 
SELECT c.customer_name, COUNT(o.order_id) AS total_pedidos
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id
HAVING COUNT(o.order_id) > 3;
 
SELECT c.customer_name, COUNT(o.order_id) AS total_pedidos
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id;


USE appledb;
 
SELECT nombre

FROM clientes

WHERE cliente_id IN (

    SELECT DISTINCT cliente_id

    FROM ventas

);
 
SELECT c.nombre, t.producto_id, t.total_compras

FROM clientes c

JOIN (

    SELECT cliente_id, producto_id, SUM(cantidad) AS total_compras

    FROM ventas

    WHERE fecha_venta >= DATE_SUB(CURDATE(), INTERVAL 1 MONTH)

    GROUP BY cliente_id, producto_id

) t

ON c.cliente_id = t.cliente_id;
 
SELECT DISTINCT nombre

FROM clientes

WHERE cliente_id IN (

    SELECT v.cliente_id

    FROM ventas v

    JOIN productos p ON v.producto_id = p.producto_id

    WHERE p.categoria = 'Electrónica'

);
 
SELECT DISTINCT v.cliente_id

FROM ventas v

JOIN clientes c ON v.cliente_id = c.cliente_id;
 
SELECT DISTINCT c.nombre

FROM ventas v

JOIN clientes c ON v.cliente_id = c.cliente_id

JOIN productos p ON v.producto_id = p.producto_id;
 
SELECT AVG(precio) AS precio_promedio

FROM productos

WHERE producto_id IN (

    SELECT DISTINCT producto_id

    FROM ventas

);

 