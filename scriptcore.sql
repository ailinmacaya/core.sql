SELECT database();
SHOW TABLES;

INSERT INTO clientes (nombre, direccion, telefono)
VALUES
('Ailin Macaya','Mar Egeo Norte 1032','912345678'),
('Joao Nunez','Santo Domingo 1161','923456789'),
('Carol Orellana','Santa Fernanda 1386','912345679'),
('Edilia Vera','Mercedes fontecilla 1396','932345678'),
('Maria Salcedo','Carrion 1319','912356678');

SELECT * FROM clientes;

INSERT INTO pedidos (Clientes_idClientes, Fecha, Total)
VALUES
(1,'2026-06-03', 13000.00),
(1,'2026-06-05', 15000.00),
(1,'2026-06-06', 18000.00),
(2,'2026-06-12', 27000.00),
(2,'2026-06-15', 30000.00),
(2,'2026-06-17', 28000.00),
(3,'2026-06-20', 50000.00),
(3,'2026-06-27', 12500.00),
(5,'2026-06-04', 19000.00),
(5,'2026-06-11', 55000.00);

SELECT * FROM pedidos;

//Proyecta todos los clientes y pedidios
SELECT clientes.idClientes,
       clientes.nombre,
       clientes.direccion,
       clientes.telefono,
       pedidos.idPedidos,
       pedidos.Fecha,
       pedidos.Total
FROM CLIENTES
LEFT JOIN pedidos
ON Clientes_idClientes = pedidos.Clientes_idClientes;

//proyectar todos los pedidios reallizadfos x un solo cliente
SELECT  
       clientes.idClientes,
       clientes.nombre,
       pedidos.idPedidos,
       pedidos.Fecha,
       pedidos.Total
FROM clientes
INNER JOIN pedidos
ON clientes.idClientes = pedidos.Clientes_idClientes
WHERE clientes.idClientes = 1

//calcular el total de todos los clientes
SELECT 
     clientes.idClientes,
     clientes.nombre,
     SUM(pedidos.Total) AS total_pedidos
FROM clientes
LEFT JOIN pedidos
ON clientes.idClientes = pedidos.Clientes_idClientes
GROUP BY clientes.idClientes,
         clientes.nombre;

//eliminar un cliente y su pedido
DELETE FROM pedidos
WHERE Clientes_idClientes = 3;
DELETE FROM clientes
WHERE idClientes = 3;

//Proyecta los tres clientes que han realizado más pedidos, ordenados de forma descendente por el número de pedidos.
SELECT clientes.idClientes,
	   clientes.nombre,
COUNT(pedidos.idPedidos) AS cantidad_pedidos
FROM clientes
INNER JOIN pedidos
ON clientes.idClientes = pedidos.Clientes_idClientes
GROUP BY clientes.idClientes,
         clientes.nombre
ORDER BY cantidad_pedidos DESC
LIMIT 3;


