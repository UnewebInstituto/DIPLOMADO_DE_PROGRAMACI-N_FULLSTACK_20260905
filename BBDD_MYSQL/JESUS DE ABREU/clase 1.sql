//como se tiene que poner los archivos en xampp
xampp
    htdocs  
        miaplicacion
            index.html

create database bd_sab_jesus;
-- lista BBDD
show database like "%sab%";

-- acceder a una base de datos
use bd_sab_jesus;

--creacion de tabla
--tipos de datos
--character varying o varchar: caracteres
--alfanumeriocos de longitud variable
--la declaracion, se debe indicar la longitud de campo.
--* text: caracteres alfanumericos, no se indica longitud. esta pede alcanzar hasta aproximadamente 65000 caracteres
create table personas(
    nombre varchar(80),
    apellido varchar(80),
    telefono varchar(80),
    direccion text
);

--consutar tablas contenidas en bases de datos
use bd_sab_jesus;
show tables;

alter table jesus rename to personas

--consultar la estructura de una tabla
--1er forma
describe personas;
--2da forma
show create table personas;

--modificar estructuras de una tablas
--añadir celdas a una tabla
--colocar un campo al principio de la tablas (por omision todo campo nnuevo de añade al final)
alter table personas add column cedula
varchar(10) first;

--para verificar el campo añadido 
describe personas;
--añadir un campo despues de uno pre-existente.
alter table personas add column email text 
after telefono;
--modificar el tipo de dato para un campo de la tabla
alter table personas modify email
varchar(80);

--cambiar nombre de campo y tipo de datos
alter table personas change telefono telfhab
varchar(20);


--añadir campos
alter table personas add column telfcel 
varchar(20) after apellido; alter table personas add column telftra varchar(20) after telfhab;  
--cambiar el nombre de la tabla
alter table personas rename to contactos;
--
--en una bbdd se puede realizar las siguientes operaciones:
--INSERT (CREACION DE REGISTROS)
--UPDATE (ACTUALIZACION DE REGISTROS)
--DELETE (ELIMINACION DE REGISTROS)
--SELECT (CONSULTA DE REGISTROS)
--
insert into contactos(
    cedula,nombre,apellido,
    telfcel,telfhab,telftra,
    email,direccion
) values
('V1234','ANA','VASQUEZ',
'4121234567','2129876543','2124567890',
'av@gmail.com','SANTA FE');

-- consulta
-- todas las columnas(campos) de la tabla contactos
select * from contactos;

--consulta de las columnas en la lista
select telfhab, telftra, telfcel 
from contactos;

--se añade 2 nuevos registros 
insert into contactos(
    cedula,nombre,apellido,
    telfcel,telfhab,telftra,
    email,direccion
) values
('v7565','maria','VAZ',
'4121656547','363876543','256867890',
'aju@gmail.com','san martin'),
('V5586','vaza','vaso',
'4122654567','369876543','876546390',
'loj@gmail.com','caricuao');

--consultar todas las columnas de las tablas 
select * from contactos;

--consulta condicional
select nombre, apellido, telfcel, from contactos
where cedula = 'v1234';

---- ACTUALIZACIÓN DEL CONTENIDO DE UN CAMPO EN LA TABLA CONTACTOS
update contactos set direccion = 'LA TRINIDAD' where cedula = 'V1234';
-- VERIFICACIÓN DEL CAMBIO
select nombre, apellido, direccion from contactos where cedula = 'V1234';

-- ELIMINACIÓN DE REGISTROS
-- PARCIAL
delete from contactos WHERE cedula = 'V1234';
-- verificar
select * from contactos;

--total
delete from contactos;
-- verificar
select * from contactos;
--equivalente
truncate contactos;
-- verificar
select * from contactos;

--creacion de tabla contactos 1
--indexada con clave primaria 
--numerica y auto incremental

create table contactos1(
    id integer auto_increment,
    cedula varchar(10),
    nombre varchar(80),
    apellido varchar(80),
    telfcel varchar(20),
    telfhab varchar(20),
    telftra varchar(20),
    email varchar(80),
    direccion text
    primary key(id)
);

insert into contactos1(
    cedula,nombre,apellido,
    telfcel,telfhab,telftra,
    email,direccion
) values
('V1234','ANA','VASQUEZ',
'4121234567','2129876543','2124567890',
'av@gmail.com','SANTA FE'),
('V5678','YOLANDA','TORTOZA',
'4149234567','2127876543','2129567890',
'ytortoza@gmail.com','CATIA LA MAR'),
('V9012','LIBIA','COLS',
'4145234567','2123876543','2126567890',
'lcols@gmail.com','GUARENAS');

-- consultar la tabla
select * from contactos1;

select id, nombre, apellido from contactos1;

-- CREACIÓN DE TABLA contactos2
-- INDEXADA CON CLAVE PRIMARIA
-- NUMÉRICA Y AUTO INCREMENTAL
-- UNICAS CEDULA Y EMAIL

create table contactos2(
    id integer auto_increment,
    cedula varchar(10),
    nombre varchar(80),
    apellido varchar(80),
    telfcel varchar(20),
    telfhab varchar(20),
    telftra varchar(20),
    email varchar(80),
    direccion text,
    primary key(id),
    unique(cedula),
    unique(email)
);

insert into contactos2(
    cedula,nombre,apellido,
    telfcel,telfhab,telftra,
    email,direccion
) values
('V1234','ANA','VASQUEZ',
'4121234567','2129876543','2124567890',
'av@gmail.com','SANTA FE'),
('V5678','YOLANDA','TORTOZA',
'4149234567','2127876543','2129567890',
'ytortoza@gmail.com','CATIA LA MAR'),
('V9012','LIBIA','COLS',
'4145234567','2123876543','2126567890',
'lcols@gmail.com','GUARENAS');
