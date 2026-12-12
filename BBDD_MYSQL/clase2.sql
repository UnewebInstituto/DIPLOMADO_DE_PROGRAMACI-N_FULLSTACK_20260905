-- Conexión a la BBDD
mysql -u root -p

-- Ver bases de datos en el servidor
show databases like '%bd%';

-- Conexión a la BBDD
use bd_sab_profesor;

-- Ver tablas contenidas en la BBDD
show tables;

-- Consultar el contenido de la tabla
select * from contactos2;

-- Dado que la tabla tiene una clave principal
-- (primary key) id y dos claves únicas cedula
-- y email. No se permitiría la duplicación a
-- través de cualquiera de estos valores.

-- Prueba 1:
-- Nota: Este comando falla, porque el registro ya
-- existe con el id = 1
insert into contactos2(id,cedula,nombre,
apellido,telfcel,telfhab,
telftra,email,direccion) values
(1,'V007','JAMES','BOND','4147777777','2121234567','2129876543','jbond@gmail.com','CHACAITO');

-- Prueba 2:
-- Nota: Este comando falla, a pesar de que se haya 
-- omitido el id, dado que el número de cédula, ya 
-- se encuentra registrado.
insert into contactos2(cedula,nombre,
apellido,telfcel,telfhab,
telftra,email,direccion) values
('V1234','JAMES','BOND','4147777777','2121234567','2129876543','jbond@gmail.com','CHACAITO');

-- Prueba 3:
-- Nota: Este comando falla, a pesar de que se haya 
-- omitido el id, sea un nuevo número de cédula, pero 
-- el correo electrónico ya se encuentra registrado.
insert into contactos2(cedula,nombre,
apellido,telfcel,telfhab,
telftra,email,direccion) values
('V0007','JAMES','BOND','4147777777','2121234567','2129876543','av@gmail.com','CHACAITO');

-- Prueba 4:
-- Nota: Este comando no falla, dado que id, cédula y
-- email, no se encuentran previamente registrados.
insert into contactos2(cedula,nombre,
apellido,telfcel,telfhab,
telftra,email,direccion) values
('V0007','JAMES','BOND','4147777777','2121234567','2129876543','jbond@gmail.com','CHACAITO');

-- Asociación entre tablas
-- Tabla 1
create table proveedores(
    id integer auto_increment,
    nombre varchar(80),
    direccion text,
    telefono varchar(20),
    email varchar(80),
    primary key(id),
    unique(email)
);

create table productos(
    id integer auto_increment,
    proveedor_id integer,
    nombre varchar(80),
    precio numeric(13,2),
    existencia tinyint unsigned,
    primary key(id),
    foreign key(proveedor_id) references proveedores(id)
);

-- Revisar la estructura en ambas tablas
describe proveedores;
describe productos;
show create table productos;

-- Carga de registros para ambas tablas
insert into proveedores(nombre, direccion, telefono, email) values 
('GENERAL ELECTRIC','AV. LECUNA', '+582121234567','info@generalelectric.com'),
('WHIRPOOL','AV. VICTORIA','+582129876543','info@whirpool.com'),
('CONDESA','AV. ANDRES BELLO', '+582127654321','info@condesa.com');

insert into productos(proveedor_id, nombre, precio, existencia) values
(1,'NEVERA',500,12),
(1,'LAVADORA 10KG',750,6),
(1,'SECADORA',520,3),
(1,'COCINA A GAS',330,8),
(1,'COCINA ELECTRICA',530,4),
(2,'NEVERA',515,8),
(2,'LAVADORA 20KG',900,4),
(2,'HORNO A GAS',450,12),
(2,'MICROONDAS',290,24),
(2,'SECADORA',870,6),
(3,'COCINA A GAS',180,12),
(3,'NEVERA',340,24),
(3,'LAVADORA',390,16),
(3,'COCINA ELECTRICA',340,6),
(3,'AIRE ACONDICIONADO',400,3);

-- CONSULTA INDIVIDUAL DE AMBAS TABLAS
select * from proveedores;
select * from productos;

-- Consulta combinada de ambas tablas
-- 1ra. Forma:
select proveedores.nombre,
       proveedores.email,
       productos.nombre,
       productos.precio,
       productos.existencia
       from proveedores, productos
       where productos.proveedor_id = proveedores.id;

-- 2da. Forma, usando alias
-- para nombres de tablas y 
-- nombres de campos
select A.nombre as proveedor,
       A.email,
       B.nombre as producto,
       B.precio,
       B.existencia
       from proveedores as A, productos as B
       where B.proveedor_id = A.id;

-- Creación de una vista
create view vista_proveedores_productos as
select A.nombre as proveedor,
       A.email,
       B.nombre as producto,
       B.precio,
       B.existencia
       from proveedores as A, productos as B
       where B.proveedor_id = A.id;

-- Se puede consultar en el contenido de la BBDD
show tables;

-- Se puede consultar sobre la vista
select * from vista_proveedores_productos;

select * from vista_proveedores_productos
where proveedor = 'condesa';

-- CONDICIONAMIENTO DE CONSULTAS WHERE
-- CONJUNCIÓN: AND
select * from vista_proveedores_productos
where precio >= 500 and precio <= 900;

-- EQUIVALENTE
select * from vista_proveedores_productos
where precio between 500 and 900;

-- *****************************************

-- DISYUNCIÓN: OR
select * from vista_proveedores_productos
where producto = 'NEVERA' or
producto = 'COCINA ELECTRICA' or 
producto = 'AIRE ACONDICIONADO';

-- EQUIVALENTE
select * from vista_proveedores_productos
where producto in('NEVERA','COCINA ELECTRICA','AIRE ACONDICIONADO');

-- NEGACIÓN
-- CONJUNCIÓN: AND
select * from vista_proveedores_productos
where not (precio >= 500 and precio <= 900);

-- EQUIVALENTE
select * from vista_proveedores_productos
where precio not between 500 and 900;

-- DISYUNCIÓN: OR
select * from vista_proveedores_productos
where not (producto = 'NEVERA' or
producto = 'COCINA ELECTRICA' or 
producto = 'AIRE ACONDICIONADO');

-- EQUIVALENTE
select * from vista_proveedores_productos
where producto not in('NEVERA','COCINA ELECTRICA','AIRE ACONDICIONADO');

-- CASO DISYUNCIÓN EXCLUYENTE XOR
select * from vista_proveedores_productos
where producto = 'secadora' xor
precio > 800;


-- CREACIÓN DE BBDD PARA RECUPERACIÓN
create database bd_sab_profesor_r;








