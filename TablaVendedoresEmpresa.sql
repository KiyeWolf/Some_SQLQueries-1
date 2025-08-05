CREATE DATABASE ejercicio3;
USE ejercicio3;

CREATE TABLE producto(
idProducto INTEGER NOT NULL,
nombre VARCHAR(30),
descrip VARCHAR(50),
estado VARCHAR(20),
PRIMARY KEY(idProducto)
);
CREATE TABLE Proveedor(
idProveedor INTEGER NOT NULL,
nombre varchar(30),
respoCivil INTEGER,
cuit INTEGER,
PRIMARY KEY(idProveedor)
);
ALTER TABLE producto
ADD idProveedor INTEGER;
ALTER TABLE producto
DROP COLUMN idProveedor;
ALTER TABLE producto 
ADD CONSTRAINT idProveedor FOREIGN KEY (idProveedor) REFERENCES Proveedor(idProveedor)
;
CREATE TABLE direccion(
idDir INTEGER NOT NULL,
calle VARCHAR(30),
nro integer,
piso integer,
dpto INTEGER,
PRIMARY KEY (idDir)
);
create table cliente(
idCliente INTEGER NOT NULL,
nombre varchar(30),
respIVA float,
cuil INTEGER,
PRIMARY KEY (idCliente)
);
create  table vendedor(
idEmpleado INTEGER not null,
nombre varchar(30),
apellido varchar(30),
dni INTEGER,
PRIMARY KEY (idEmpleado)
);
ALTER TABLE direccion ADD idPers INTEGER,
CONSTRAINT idPers1 FOREIGN KEY (idPers) REFERENCES cliente(idCliente),
CONSTRAINT idPers2 FOREIGN KEY (idPers) REFERENCES vendedor(idEmpleado);

CREATE TABLE venta(
nroFactura INTEGER not null,
idCliente integer,
fecha datetime,
idVendedor integer,
PRIMARY KEY (nroFactura),
CONSTRAINT idCliente FOREIGN KEY (idCliente) REFERENCES cliente(idCliente),
CONSTRAINT idVendedor FOREIGN KEY (idVendedor) REFERENCES vendedor(idEmpleado)
);
CREATE TABLE detalle_venta(
nroFactura integer,
nro integer not null,
idProducto integer,
cantidad integer,
precioUnitario float,
PRIMARY KEY (nro),
CONSTRAINT nroFactura FOREIGN KEY (nroFactura) REFERENCES venta(nroFactura),
CONSTRAINT idProducto FOREIGN KEY (idProducto) REFERENCES producto(idProducto)
);



--Indique la cantidad de productos que tiene la empresa.



--Indique la cantidad de productos en estado 'en stock' que tiene la empresa.
SELECT COUNT(DISTINCT idProducto) as cantidad FROM producto
WHERE estado='en stock';



--Indique los productos que nunca fueron vendidos
SELECT DISTINCT idProducto FROM producto
EXCEPT
SELECT DISTINCT idProducto FROM detalle_venta;
--Indique la cantidad de unidades que fueron vendidas de cada producto.
SELECT p.idProducto,SUM(dv.cantidad) as cantidadVendida FROM 
producto p INNER JOIN detalle_venta dv ON p.idProducto=dv.idProducto
GROUP BY p.idProducto;



--Indique cual es la cantidad promedio de unidades vendidas de cada producto.
SELECT p.idProducto,AVG(dv.cantidad) as promUnidades FROM
producto p INNER JOIN detalle_venta dv ON p.idProducto=dv.idProducto
GROUP BY p.idProducto
--Indique quien es el vendedor con mas ventas realizadas.
SELECT TOP 1 ve.idEmpleado,ve.nombre,ve.apellido,ve.dni
FROM vendedor ve INNER JOIN venta v ON ve.idEmpleado=v.idVendedor
GROUP BY ve.idEmpleado,ve.nombre,ve.apellido,ve.dni
ORDER BY COUNT(nroFactura) DESC

--Indique todos los productos de lo que se hayan vendido más de 15.000 unidades.
SELECT DISTINCT p2.idProducto
FROM (
SELECT p1.idProducto,SUM(dv.cantidad) as cant
FROM producto p1 INNER JOIN detalle_venta dv ON p1.idProducto=dv.idProducto
GROUP BY p1.idProducto
) AS p2
WHERE p2.cant >15000
--Indique quien es el vendedor con mayor volumen de ventas.
SELECT TOP 1 ve1.idEmpleado, SUM(dv.cantidad) as cant
FROM vendedor ve1 INNER JOIN venta v ON ve1.idEmpleado=v.idVendedor 
INNER JOIN detalle_venta dv ON v.nroFactura=dv.nroFactura
GROUP BY ve1.idEmpleado
ORDER BY cant DESC



--PRUEBAS
INSERT INTO producto VALUES (2,'Chupetin','Dulce','fuera',1);
INSERT INTO vendedor VALUES (1,'Roman','Martinez',11111);
INSERT INTO cliente (idCliente,nombre,respIVA,cuil) VALUES (1,'Stefy Torres',9999,11111);
INSERT INTO venta VALUES (1,1,01/02/2025,1);
INSERT INTO detalle_venta values (1,1,2,4,600);