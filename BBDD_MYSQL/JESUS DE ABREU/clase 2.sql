--conexion  a la bbdd
mysql -u root -p

--ver bbdd en el servidor
show databases like '%bd%';

--conexion a la bbdd
use bd_sab_jesus;

--ver tablas contenidas en la bbdd
show tables;

--consultar contenido de tabla
select * from contactos2;

--dado que la tabla tiene una clave principal 
--(primary key) id y dos claves unicas cedula 
--y email. no se permitiria la duplicacion de 
--a traves de cualcuiera de estos datos.

--prueba 1:
--NOTA: este comando falla, porque el registro ya 
--existe con el id = 1
insert into contactos2(id, cedula, nombre, apellido, telfcel,telfhab,telftra,email,direccion) values
(1, 'v0007','JAMES','BOND','4147777777','2121234567','2129876543','jbond@gmail.com', 'chacaito');

--prueba 2:
--NOTA:este comando falla, a pesar de que se haya omitido el id , dado que el numero de cedula, ya se encuentra regristrado

insert into contactos2(cedula, nombre, apellido, telfcel,telfhab,telftra,email,direccion) values
('v1234','JAMES','BOND','4147777777','2121234567','2129876543','jbond@gmail.com', 'chacaito');

--prueba 3:
--NOTA:este comando falla, a pesar de que se haya omitido el id, sea un nuevo numero de cedula, pero el correo electronico ya se encuentra registrado
insert into contactos2(cedula, nombre, apellido, telfcel,telfhab,telftra,email,direccion) values
('v0007','JAMES','BOND','4147777777','2121234567','2129876543','av@gmail.com', 'chacaito'); 

--prueba 4:
--NOTA: Este comando no falla, dado que id, cédula y
-- email, no se encuentran previamente registrados.
insert into contactos2(cedula, nombre, apellido, telfcel,telfhab,telftra,email,direccion) values
('v0007','JAMES','BOND','4147777777','2121234567','2129876543','jbond@gmail.com', 'chacaito'); 

--asiociacion entre tablas
create table provedores(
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
    provedores_id integer,
    nombre varchar(80),
    precio numeric(13,2),
    existencia tinyint unsigned,
    primary key(id),
    foreign key(provedores_id) references provedores(id)
);

--revisar la estructura  en ambas tablas
describe provedores;
describe productos;
show create table productos;

--Carga de registros para ambas tablas
insert into provedores(nombre,direccion,telefono, email) values
('GENERAL ELECTRIC','AV. LECUNA', '+582121234567','info@generalelectric.com'),
('WHIRPOLL','AV. VICTORIA','+582129876543','info@whirpool.com'),
('CONDESA','AV. ANDRES BELLO', '+582127654321','info@condesa.com');


insert into productos(provedores_id, nombre, precio, existencia); values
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
select * from provedores;
select * from productos;

-- Consulta combinada de ambas tablas
select provedores.nombre,
       provedores.email,
       productos.nombre,
       productos.precio,
       productos.existencia
       from provedores, productos
       where productos.provedores_id = provedores.id;
-- 2da. Forma, usando alias
-- para nombres de tablas y 
-- nombres de campos
select A.nombre as provedores,
       A.email,
       B.nombre as producto,
       B.precio,
       B.existencia
       from provedores as A, productos as B
       where B.provedores_id = A.id;
       
--creacion de vistas
create view vista_proveedores_productos as
select A.nombre as provedores,
       A.email,
       B.nombre as producto,
       B.precio,
       B.existencia
       from provedores as A, productos as B
       where B.provedores_id = A.id;    

-- se puede consultar el contenido en la bbdd
show tables;
--se puede consultar sobre la vista
select * from vista_proveedores_productos;
where provedor = 'condesa';

--condicionamiento de consultas where
--conjuncion: and
select * from vista_provedores_productos
where precio >= 500 and precio <=900;

--EQUIVALENTE
select * from vista_provedores_productos
where precio between 500 and 900;

--***************************************

-- DISYUNCIÓN: OR
select * from vista_provedores_productos
where producto = 'NEVERA' or producto = 'COCINA' or producto = 'AIRE ACONDICIONADO';

--EQUIVALENTE
select * from vista_provedores_productos
where producto in('NEVERA','COCINA','AIRE ACONDICIONADO');

--NEGACION
select * from vista_provedores_productos
where not (precio >= 500 and precio <= 900);

-- EQUIVALENTE
select * from vista_provedores_productos
where precio not between 500 and 900;

-- DISYUNCIÓN: OR
select * from vista_provedores_productos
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
