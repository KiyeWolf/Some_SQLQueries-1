create database ejercicio11;
use ejercicio11;

--Realice las sentencias DDL necesarias para crear en SQL una base de datos
--correspondiente al modelo relacional del enunciado.
create table  pelicula(
codPel integer not null,
titulo varchar(50),
duracion integer,
);
CREATE TABLE genero(
id integer,
nombGenero varchar(30),
primary key(id)
);

alter table pelicula
add codGenero integer;
alter table pelicula
add constraint id primary key(codPel);
drop table genero;


alter table pelicula
add constraint codGenero FOREIGN KEY (codGenero) REFERENCES genero(id);

alter table pelicula
add idDirector integer;

create table director(
id integer not null,
Nya varchar(30),
primary key (id)
);

alter table pelicula
add constraint idDirector foreign key (idDirector) REFERENCES director(id);

create table ejemplar(
nroEj integer not null,
codPel integer,
estado integer,
primary key(nroEj),
constraint codPel foreign key (codPel) REFERENCES pelicula(codPel)
);

create table  cliente(
codCli integer not null,
Nya varchar(30),
direccion varchar(30),
tel integer,
email varchar(20),
borrado integer,
primary key(codCli)
);
create table alquiler(
id integer not null,
nroEj integer,
codPel integer,
codCli integer,
fechaAlq datetime,
fechaDev datetime,
primary key(id),
constraint nroEj foreign key (nroEj) references ejemplar(nroEj),
constraint codCli foreign key (codCli) references cliente(codCli),
constraint codPel1 foreign key (codPel) references pelicula(codPel)
);


--Agregue el atributo “año” en la tabla Película
ALTER table pelicula
add año integer;
--Actualice la tabla película para que incluya el año de lanzamiento de las películas en stock.
UPDATE pelicula
SET pelicula.año=1 WHERE EXISTS (select codPel FROM ejemplar p2
							WHERE estado=1 AND p2.codPel=pelicula.codPel)
--Queremos que exista un borrado de lógico y no físico de clientes, realice un
--TRIGGER que usando el atributo “Borrado” haga esta tarea.
CREATE TRIGGER tg_borradoLogico ON cliente
INSTEAD OF DELETE
AS
BEGIN
	UPDATE cliente
	SET borrado=1 WHERE EXISTS (select codCli FROM deleted WHERE deleted.codCli=cliente.codCli)
END
;

--Elimine las películas de las que no se hayan alquilado ninguna copia.

DELETE FROM pelicula where codPel NOT IN (SELECT DISTINCT codPel FROM alquiler);


--Elimine los clientes sin alquileres.
DELETE FROM cliente WHERE codCli NOT IN (select distinct codCli FROM alquiler);



------------------------------------------------------
--prueba
insert into cliente values (1,'Javier Lenay','SiempreViva 234',111110,'jiver@hhh.com',2),
(2,'Jorge Estepa','SiempreMuerta 234',111111,'jeste@hhh.com',2),
(3,'Clara Mente','Nomeria 134',121110,'clarano@hhh.com',2);

delete FROM cliente where borrado=2;
update cliente
set borrado=2;
select * from cliente;

DISABLE TRIGGER tg_borradoLogico on cliente;
ENABLE TRIGGER tg_borradoLogico on cliente;
------------------------------------------------
