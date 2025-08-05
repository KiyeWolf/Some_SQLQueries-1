CREATE TABLE Almacen (
Nro INTEGER NOT NULL primary key,
Responsable VARCHAR(50)
);
CREATE TABLE Articulo (
CodArt integer not null primary key,
descripcion varchar(100),
precio float
);
Create table Material(
CodMat integer not null primary key,
descripcion varchar(50)
);
CREATE TABLE Proveedor (
CodProv integer not null primary key,
nombre varchar(21),
domicilio varchar(40),
ciudad varchar(30)
);
CREATE TABLE Tiene (
Nro integer,
codArt integer,
foreign key (nro) references Almacen(Nro),
foreign key (codArt) references Articulo(CodArt)
)
create table Compuesto_por (
codArtCompuesto integer,
codMat integer,
foreign key (codArtCompuesto) references Articulo(CodArt),
foreign key (codMat) references Material(CodMat)
);
create table Provisto_por(
codMatProvisto integer,
codProvProvisto integer,
foreign key (codMatProvisto) references Material(CodMat),
foreign key (codProvProvisto) references Proveedor(CodProv)
);