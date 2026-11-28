-- CREACIÓN DE LA BBDD
create database bd_sab_profesor;

-- LISTA BBDD
show databases like "%sab%";

-- ACCEDER A UNA BASE DE DATOS
use bd_sab_profesor;

-- CREACIÓN DE TABLA
-- Tipos de datos:
-- * character varying o varchar: caracteres
-- alfanuméricos de longitud variable. En
-- la declaración, se debe indicar longitud
-- del campo.
-- * text: caracteres alfanumericos, no se
-- indica longitud. Esta puede alcanzar hasta
-- aproximadamente 65000 caracteres
create table personas(
    nombre varchar(80),
    apellido varchar(80),
    telefono varchar(20),
    direccion text
);

-- Consultar tablas contenidas en 
-- una base de datos
use bd_sab_ana;
show tables;
alter table ana rename to personas;

-- Consultar la estructura de una tabla
-- 1ra. Forma:
describe personas;
-- 2da. Forma:
show create table personas;

-- Modificar estructura de una tabla
-- Añadir campos a la tabla
-- Colocar un campo al principio 
-- de la tabla (por omisión todo
-- campo nuevo se añade al final)
alter table personas add column cedula varchar(10) first;
-- Para verificar el campo añadido
describe personas;

-- Añadir un campo después uno pre
-- existente.
alter table personas add column email text after telefono;
-- Modificar el tipo de dato para un
-- campo de la tabla 
alter table personas alter column email varchar(80);
-- Cambiar nombre de campo y tipo de dato
alter table personas change telefono telfhab varchar(20);
-- Añadir campos
alter table personas add column telfcel varchar(20) after apellido; alter table personas add column telftra varchar(20) after telfhab;
-- Cambiar el nombre de la tabla
alter table personas rename to contactos;

--
-- En una BBDD, se pueden realizar las 
-- siguientes operaciones, sobre tablas:
-- INSERT (Creación de registros)
-- UPDATE (Actualización de registros)
-- DELETE (Eliminación de registros)
-- SELECT (Consulta de registros)
--

-- INSERT

insert into contactos(
    cedula,nombre,apellido,
    telfcel,telfhab,telftra,
    email,direccion
) values
('V1234','Andres','soto',
'4121234567','2129876543','2124567890',
'av@gmail.com','SANTA FE');

-- CONSULTA
-- Todas las columnas (campos) de 
-- la tabla contactos.
select * from contactos;

-- Consulta de las columnas en la
-- lista
select telfhab, telftra, telfcel from contactos;

-- Se añaden 2 nuevos registros
insert into contactos(
    cedula,nombre,apellido,
    telfcel,telfhab,telftra,
    email,direccion
) values
('V5678','YOLANDA','TORTOZA',
'4149234567','2127876543','2129567890',
'ytortoza@gmail.com','CATIA LA MAR'),
('V9012','LIBIA','COLS',
'4145234567','2123876543','2126567890',
'lcols@gmail.com','GUARENAS');

-- CONSULTAR TODAS LAS COLUMNAS DE LA TABLA
select * from contactos;

-- CONSULTA CONDICIONADA 
select nombre, apellido, telfcel from contactos where cedula = 'V1234';

-- ACTUALIZACIÓN DEL CONTENIDO DE UN CAMPO EN LA TABLA CONTACTOS
update contactos set direccion = 'LA TRINIDAD' where cedula = 'V1234';
-- VERIFICACIÓN DEL CAMBIO
select nombre, apellido, direccion from contactos where cedula = 'V1234';


-- ELIMINACIÓN DE REGISTROS
-- PARCIAL
delete from contactos WHERE cedula = 'V1234';
-- verificar
select * from contactos;

-- TOTAL
delete from contactos;
-- verificar
select * from contactos;

-- equivalente
truncate contactos;
-- verificar
select * from contactos;

-- CREACIÓN DE TABLA contactos1
-- INDEXADA CON CLAVE PRIMARIA
-- NUMÉRICA Y AUTO INCREMENTAL
create table contactos1(
    id integer auto_increment,
    cedula varchar(10),
    nombre varchar(80),
    apellido varchar(80),
    telfcel varchar(20),
    telfhab varchar(20),
    telftra varchar(20),
    email varchar(80),
    direccion text,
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