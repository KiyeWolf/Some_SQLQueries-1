CREATE DATABASE ejercicio2
;
USE ejercicio2;

Create table almacen (
nro integer not null,
responsable varchar(10),
primary key(nro)
);
create table articulo(
codArt integer not null,
descripcion varchar(30),
precio float,
primary key(codArt)
);
create table material(
codMat integer not null,
descripcion varchar(30),
primary key(codMat)
);
create table proveedor(
codProv integer not null,
nombre varchar(30),
domicilio varchar(50),
ciudad varchar(50),
primary key(codProv)
);
create table tiene(
nro integer not null,
codArt integer not null,
primary key(nro,codArt),
CONSTRAINT nro foreign key (nro) references almacen(nro),
constraint codArt foreign key (codArt) references articulo(codArt)
);
create table compuesto_por(
codArt integer not null,
codMat integer not null,
primary key(codArt,codMat),
constraint codArt1 foreign key (codArt) references articulo(codArt),
constraint codMat foreign key (codMat) references material(codMat)
);
create table provisto_por(
codMat integer not null,
codProv integer not null,
primary key(codMat,codProv),
constraint codMat1 foreign key (codMat) references material(codMat),
constraint codProv foreign key (codProv) references proveedor(codProv)
);

--Nombres de los proveedores de la Plata
SELECT nombre FROM proveedor where ciudad='La Plata';

--Listar los códigos de los materiales que provea el proveedor 10 y no los provea el proveedor 15
SELECT codMat FROM provisto_por where codProv=10
EXCEPT
SELECT codMat FROM provisto_por where codProv=15;

--Listar los almacenes que contienen los articulos 1 y los articulos 2 (ambos)
SELECT nro FROM tiene WHERE codArt=1
INTERSECT
SELECT nro FROM tiene where codArt=2
;
--Listar códigos y descripciones de los artículos compuestos por al menos un material
--provisto por el proveedor López
SELECT DISTINCT a.codArt,a.descripcion FROM articulo a inner join compuesto_por cp on a.codArt=cp.codArt
INNER JOIN provisto_por pp on cp.codMat=pp.codMat INNER JOIN proveedor p on pp.codProv=p.codProv
WHERE p.nombre='López'
;
--Listar los proveedores de Capital Federal que sean únicos proveedores de algún material.
SELECT p.codProv FROM provisto_por pp INNER JOIN proveedor p ON pp.codProv=p.codProv WHERE p.ciudad='Capital Federal'
GROUP by p.codProv
HAVING COUNT(pp.codMat) = 1;

--. Listar los almacenes que almacenan la mayor cantidad de artículos.
SELECT TOP 3 a.nro FROM tiene a
Group by a.nro
order by count(distinct codArt) desc;

-- Listar los artículos compuestos por todos los materiales.
SELECT codArt from compuesto_por
group by codArt
having count(distinct codMat) = (SELECT count(*) from material);


--Crear un procedure para Insertar un nuevo artículo Parámetros de entrada: @codArt, @descripcion, @precio
--Usar una variable local para almacenar el precio con IVA (21%) antes de insertarlo
--Ejecutar con EXEC
CREATE PROCEDURE p_insertarProducto(@codArt integer, @descripcion varchar(30),@precio float)
AS
BEGIN
	DECLARE @precioIVA float
	set @precioIVA = @precio * 21 /100
	INSERT INTO articulo(codArt,descripcion,precio)
	VALUES (@codArt,@descripcion,@precio+@precioIVA)
END
;
EXEC p_insertarProducto 2,'reda',600;


--Crear  procedure para Listar artículos con precio mayor a un valor dado Parámetro de entrada: @precioMin
--Retornar un SELECT de articulo filtrando por ese valor
--Usar un parámetro de salida que indique cuántos artículos cumplen la condición
CREATE PROCEDURE p_listarArticulosMayores(@precioMin float, @cantidad INTEGER OUTPUT)
AS
BEGIN
	SELECT * from articulo where precio>@precioMin
	SET @cantidad = (SELECT COUNT(*) from articulo where precio>@precioMin)
END;
DECLARE @resultado integer
EXEC p_listarArticulosMayores 100, @resultado
PRINT @resultado

--Eliminar un proveedor y todos sus materiales asociados Parámetro de entrada: @codProv

CREATE PROCEDURE p_eliminarProveedorYMateriales(@codProv INTEGER)
AS
BEGIN 
	delete from provisto_por
	where codProv = @codProv
	delete from proveedor
	where codProv = @codProv
END;
EXEC p_eliminarProveedorYMateriales 4;

--Crear un procedure para registrar un nuevo almacen Parámetro de entrada: @responsable (la clave primaria es autoincrement)
CREATE PROCEDURE p_insertarNuevoAlmacen(@responsable varchar(10))
AS
BEGIN
	DECLARE @ult integer
	set @ult = (select isnull(max(nro),0) from almacen)
	insert into almacen
	values (@ult+1,@responsable)
END
;
EXEC p_insertarNuevoAlmacen 'JO';
--Cambiar el precio de un artículo Parámetros: @codArt, @nuevoPrecio
CREATE PROCEDURE p_cambiarPrecioArt(@codArt integer,@nuevoPrecio float)
AS
BEGIN
	update articulo
	set precio = @nuevoPrecio where codArt=@codArt
END;
EXEC p_cambiarPrecioArt 1,500;
