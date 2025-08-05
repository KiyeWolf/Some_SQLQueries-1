CREATE DATABASE ejercicioFunciones;
USE ejercicioFunciones;
CREATE TABLE Clientes (
    id_cliente INT PRIMARY KEY,
    nombre VARCHAR(100),
    email VARCHAR(100),
    ciudad VARCHAR(50)
);

CREATE TABLE Productos (
    id_producto INT PRIMARY KEY,
    nombre VARCHAR(100),
    precio DECIMAL(10,2),
    stock INT
);

CREATE TABLE Ventas (
    id_venta INT PRIMARY KEY,
    id_cliente INT,
    fecha DATE,
    total DECIMAL(10,2),
    FOREIGN KEY (id_cliente) REFERENCES Clientes(id_cliente)
);

CREATE TABLE DetalleVenta (
    id_detalle INT PRIMARY KEY,
    id_venta INT,
    id_producto INT,
    cantidad INT,
    precio_unitario DECIMAL(10,2),
    FOREIGN KEY (id_venta) REFERENCES Ventas(id_venta),
    FOREIGN KEY (id_producto) REFERENCES Productos(id_producto)
);
DROP TABLE DetalleVenta,Ventas,Productos,Clientes
--Función escalar que devuelve el precio final con IVA (21%)
CREATE FUNCTION fdevolverIVA(@precio FLOAT)
RETURNS FLOAT
AS
BEGIN
    DECLARE @precioNuevo FLOAT
    SET @precioNuevo = @precio * 21 / 100
    RETURN @precioNuevo
END
;
--DROP FUNCTION fdevolverIVA;
--Función que devuelve el estado de stock de un producto como texto
CREATE FUNCTION f_devolverEstadoEnTxt(@cantidad INT)
RETURNS VARCHAR(12)
AS
BEGIN 
    DECLARE @texto VARCHAR(12)
    IF @cantidad = 0
        SET @texto = 'Sin stock'
    ELSE
        if @cantidad < 10
            SET @texto='Stock bajo'
        ELSE
            SET @texto = 'Stock suficiente'
    RETURN @texto
END;
--DROP FUNCTION f_devolverEstadoEnTxt;
--Función que devuelve el total gastado por un cliente (sumatoria de ventas)
CREATE FUNCTION f_totalGastado(@cliente INTEGER)
RETURNS FLOAT
AS
BEGIN
    DECLARE @suma FLOAT
    SET @suma = (SELECT SUM(va.total) FROM  clientes c inner join ventas va ON c.id_cliente=va.id_cliente WHERE c.id_cliente = @cliente)
    RETURN @suma
END;

--drop function f_totalGastado;

--Función que dado un ID de producto, devuelva su precio promedio en ventas (de DetalleVenta)
CREATE FUNCTION f_devolverPromVenta(@id INTEGER)
RETURNS FLOAT
AS
BEGIN 
    DECLARE @prom float
    set @prom = (SELECT avg(v.total) FROM ventas v INNER JOIN detalleVenta dv on v.id_venta=dv.id_venta INNER JOIN
                 productos p ON dv.id_producto=p.id_producto WHERE p.id_producto=@id)
    return @prom
end;
--drop function f_devolverPromVenta;




--prueba
INSERT INTO productos VALUES (1,'Prod1',100,2);
SELECT id_producto,dbo.fdevolverIVA(stock) FROM productos;

SELECT id_producto,dbo.f_devolverEstadoEnTxt(stock) FROM productos

INSERT INTO clientes VALUES (1,'Fede Guelmos','fede@aaa.com','???')
INSERT INTO ventas VALUES (1,1,'2024-10-09',20000)
select * from clientes
SELECT id_cliente,dbo.f_totalGastado(id_cliente) FROM clientes WHERE nombre='Fede Guelmos'

SELECT dbo.f_devolverPromVenta(id_producto) FROM productos