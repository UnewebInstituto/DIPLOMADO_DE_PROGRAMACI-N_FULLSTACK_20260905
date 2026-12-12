-- Prueba de integridad referencial entre ambas 
-- tablas
-- No puedes crearse un producto, si su proveedor 
-- no existe (el proveedor id = 7, no existe)
insert into productos(proveedor_id, nombre, precio, existencia) values 
(7,'LAVADORA/SECADORA',1500.00,2);

-- No puedes borrar registros de la tabla proveedores
-- si tiene registros dependientes en la tabla productos
delete from proveedores where id = 1;

-- Consulta de 2 tablas asociadas
select proveedores.nombre,
       proveedores.email,
       proveedores.direccion,
       productos.nombre,
       productos.precio,
       productos.existencia
       from proveedores, productos
       where productos.proveedor_id = proveedores.id;

-- La misma consulta, pero estableciendo alias
select A.nombre,
       A.email,
       A.direccion,
       B.nombre,
       B.precio,
       B.existencia
       from proveedores as A, productos as B
       where B.proveedor_id = A.id;

-- La misma consulta, pero estableciendo alias
-- también de los nombres de los campos de la
-- tabla
select A.nombre as proveedor,
       A.email as correo_electronico,
       A.direccion,
       B.nombre as producto,
       B.precio as precio_con_iva,
       B.existencia as cant_existencia
       from proveedores as A, productos as B
       where B.proveedor_id = A.id;

-- Creación de una vista a partir de la consulta
-- anterior
create view view_proveedores_productos_1 as 
select A.nombre as proveedor,
       A.email as correo_electronico,
       A.direccion,
       B.nombre as producto,
       B.precio as precio_con_iva,
       B.existencia as cant_existencia
       from proveedores as A, productos as B
       where B.proveedor_id = A.id;

-- Origen de la vista
show create view view_proveedores_productos_1;

-- consultar
select * from view_proveedores_productos_1;

select proveedor, producto, precio_con_iva from view_proveedores_productos_1;

-- https://www.w3schools.com/sql/sql_join_inner.asp
-- INNER JOIN

select proveedores.nombre,
       proveedores.email,
       proveedores.direccion,
       productos.nombre,
       productos.precio,
       productos.existencia
       from proveedores 
       inner join productos 
       on proveedores.id = productos.proveedor_id;

-- CON ALIAS PARA NOMBRES DE TABLAS
select A.nombre,
       A.email,
       A.direccion,
       B.nombre,
       B.precio,
       B.existencia
       from proveedores as A
       inner join productos as B
       on A.id = B.proveedor_id;

-- CON ALIAS PARA NOMBRES DE TABLAS Y CAMPOS
select A.nombre AS PROVEEDOR,
       A.email,
       A.direccion,
       B.nombre AS PRODUCTO,
       B.precio,
       B.existencia
       from proveedores as A
       inner join productos as B
       on A.id = B.proveedor_id;

-- GUARDADO COMO VISTA
CREATE VIEW view_prov_prod_inner_join as
select A.nombre AS PROVEEDOR,
       A.email,
       A.direccion,
       B.nombre AS PRODUCTO,
       B.precio,
       B.existencia
       from proveedores as A
       inner join productos as B
       on A.id = B.proveedor_id;

-- PRUEBA DE LEFT JOIN
-- SE AÑADIRÁN 2 NUEVOS PROVEEDORES EN LA TABLA
-- PROVEEDORES:
INSERT INTO PROVEEDORES(nombre, direccion, telefono, email)
values
('MABE', 'AV. CAZANOVA','+582125554433','info@mabe.com'),
('HYUNDAI', 'AV. SOLANO','+582127776655','info@hyundai.com');

-- LEFT JOIN
select proveedores.nombre,
       proveedores.email,
       proveedores.direccion,
       productos.nombre,
       productos.precio,
       productos.existencia
       from proveedores 
       left join productos 
       on proveedores.id = productos.proveedor_id;

-- ALIAS AL NOMBRE DE LAS TABLAS Y NOMBRE DE LOS CAMPOS
select A.nombre AS PROVEEDOR,
       A.email,
       A.direccion,
       B.nombre AS PRODUCTO,
       B.precio,
       B.existencia
       from proveedores as A
       left join productos as B
       on A.id = B.proveedor_id;

-- GUARDADO COMO VISTA
CREATE VIEW view_prov_prod_left_join as
select A.nombre AS PROVEEDOR,
       A.email,
       A.direccion,
       B.nombre AS PRODUCTO,
       B.precio,
       B.existencia
       from proveedores as A
       left join productos as B
       on A.id = B.proveedor_id;

-- PRUEBA DEL RIGHT JOIN
-- SE CREARÁN PAR DE TABLAS NO VINCULADAS ENTRE SI
create table proveedores1(
    id integer auto_increment,
    nombre varchar(80),
    direccion text,
    telefono varchar(20),
    email varchar(80),
    primary key(id),
    unique(email)
);

create table productos1(
    id integer auto_increment,
    proveedor_id integer,
    nombre varchar(80),
    precio numeric(13,2),
    existencia tinyint unsigned,
    primary key(id)
);

-- CARGA DE DATOS EN AMBAS TABLAS
insert into proveedores1(nombre, direccion, telefono, email) values 
('GENERAL ELECTRIC','AV. LECUNA', '+582121234567','info@generalelectric.com'),
('WHIRPOOL','AV. VICTORIA','+582129876543','info@whirpool.com'),
('CONDESA','AV. ANDRES BELLO', '+582127654321','info@condesa.com'),
('MABE', 'AV. CAZANOVA','+582125554433','info@mabe.com'),
('HYUNDAI', 'AV. SOLANO','+582127776655','info@hyundai.com');

insert into productos1(proveedor_id, nombre, precio, existencia) values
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
(3,'AIRE ACONDICIONADO',400,3),
(11,'COCINA A GAS',180,12),
(11,'NEVERA',340,24),
(22,'LAVADORA',390,16),
(33,'COCINA ELECTRICA',340,6),
(33,'AIRE ACONDICIONADO',400,3);

-- YA PREPARADO EL AMBIENTE, SE PROCEDE A PROBAR
-- EL RIGHT JOIN (ATENCIÓN: proveedores1 y productos1)
select proveedores1.nombre,
       proveedores1.email,
       proveedores1.direccion,
       productos1.nombre,
       productos1.precio,
       productos1.existencia
       from proveedores1 
       right join productos1 
       on proveedores1.id = productos1.proveedor_id;

-- GUARDADO COMO VISTA
CREATE VIEW view_prov_prod_right_join as
select A.nombre AS PROVEEDOR,
       A.email,
       A.direccion,
       B.nombre AS PRODUCTO,
       B.precio,
       B.existencia
       from proveedores1 as A
       right join productos1 as B
       on A.id = B.proveedor_id;

-- EN CASO DE ERROR PARA BORRAR UNA VISTA
-- drop view view_prov_prod_right_join;

select * from view_prov_prod_right_join;

-- FULL JOIN
-- DADO QUE MARIADB/MYSQL, NO SOPORTAN DE FORMA NATIVA
-- EL FULL JOIN, SE CONSTRUYE A TRAVÉS DE LA UNIÓN DEL
-- RESULTADO DEL LEFT JOIN Y RIGHT JOIN

-- PARTE 1 (LEFT JOIN)
select A.nombre AS PROVEEDOR,
       A.email,
       A.direccion,
       B.nombre AS PRODUCTO,
       B.precio,
       B.existencia
       from proveedores1 as A
       left join productos1 as B
       on A.id = B.proveedor_id
UNION
-- PARTE 2 (RIGHT JOIN)
select A.nombre AS PROVEEDOR,
       A.email,
       A.direccion,
       B.nombre AS PRODUCTO,
       B.precio,
       B.existencia
       from proveedores1 as A
       right join productos1 as B
       on A.id = B.proveedor_id;

-- SE PROCEDE A GUARDAR COMO VISTA
create view view_prov_prod_full_join as
-- PARTE 1 (LEFT JOIN)
select A.nombre AS PROVEEDOR,
       A.email,
       A.direccion,
       B.nombre AS PRODUCTO,
       B.precio,
       B.existencia
       from proveedores1 as A
       left join productos1 as B
       on A.id = B.proveedor_id
UNION
-- PARTE 2 (RIGHT JOIN)
select A.nombre AS PROVEEDOR,
       A.email,
       A.direccion,
       B.nombre AS PRODUCTO,
       B.precio,
       B.existencia
       from proveedores1 as A
       right join productos1 as B
       on A.id = B.proveedor_id;
       
-- COLUMNAS CALCULADAS

SELECT SUM(nombre_de_columna) FROM TABLA;
SELECT MIN(nombre_de_columna) FROM TABLA;
SELECT MAX(nombre_de_columna) FROM TABLA;
SELECT AVG(nombre_de_columna) FROM TABLA;
SELECT COUNT(nombre_de_columna) FROM TABLA;

select sum(existencia) from productos;
select min(precio) from productos;
select max(precio) from productos;
select avg(precio) from productos;
select count(*) from productos;

-- Muestra una unica representación del valor contenido
-- en un campo 
-- DISTINCT

SELECT nombre from productos;

SELECT DISTINCT nombre from productos;

-- GROUP BY
SELECT nombre from productos group by nombre;

-- En función del proveedor se requiere
-- precio mínimo, máximo, promedio, cantidad de artículos

select proveedor, min(precio), max(precio), avg(precio),
sum(existencia) from view_prov_prod_inner_join group by proveedor;


select proveedor, 
min(precio) as precio_minimo, 
max(precio) as precio_maximo,
round(avg(precio),2) as precio_promedio,
sum(existencia) as total_existencia
from view_prov_prod_inner_join group by proveedor;

create view vista_resumen as
select proveedor, 
min(precio) as precio_minimo, 
max(precio) as precio_maximo,
round(avg(precio),2) as precio_promedio,
sum(existencia) as total_existencia
from view_prov_prod_inner_join group by proveedor;

-- ORDENAMIENTO DE LOS DATOS
-- ASCENDENTE (POR OMISIÓN)
SELECT * FROM view_prov_prod_inner_join
ORDER BY existencia;

-- DESCENDENTE
SELECT * FROM view_prov_prod_inner_join
ORDER BY existencia DESC;

-- COMBINANDO VARIAS COLUMNAS
SELECT * FROM view_prov_prod_inner_join
ORDER BY PROVEEDOR ASC, existencia DESC;

-- CREACIÓN DE VISTA A PARTIR DEL SORT
CREATE VIEW vista_prov_prod_ordenada AS
SELECT * FROM view_prov_prod_inner_join
ORDER BY PROVEEDOR ASC, existencia DESC;

-- EJEMPLO DE ASOCIACIÓN DE MUCHOS A MUCHOS
create table alumnos(
    id integer auto_increment,
    nombre varchar(80),
    apellido varchar(80),
    primary key(id)
);

create table asignaturas(
    id integer auto_increment,
    materia text,
    primary key(id)
);

create table alumnos_asignaturas(
    alumno_id integer,
    asignatura_id integer,
    periodo smallint,
    foreign key(alumno_id) references alumnos(id),
    foreign key(asignatura_id) references asignaturas(id),
    primary key(alumno_id, asignatura_id, periodo)
);

INSERT INTO ALUMNOS(nombre, apellido)
values
('MARIAJOSE', 'ACOSTA'),
('IVETT', 'ROJAS'),
('WILLIAMS', 'CHIRINOS'),
('ANA', 'PINTADO'),
('ANDRES', 'SOTO'),
('MISAEL', 'MARCANO'),
('JESUS', 'DE ABREU');

INSERT INTO ASIGNATURAS(materia) values
    ('HTML5 NIVEL 1'),
    ('LOGICA DE PROGRAMACIÓN'),
    ('MYSQL');

-- truncate alumnos_asignaturas; 

INSERT INTO alumnos_asignaturas(alumno_id, asignatura_id, periodo)
values
(1,2,2026),
(1,3,2026),
(2,1,2026),
(2,2,2026),
(3,2,2026),
(3,3,2026),
(4,1,2026),
(4,2,2026),
(5,2,2026),
(6,2,2026),
(7,2,2026);

-- CONSULTA

SELECT A.nombre,
       A.apellido,
       B.materia,
       C.periodo 
       from alumnos as A, asignaturas as B, alumnos_asignaturas as C
       where 
       C.alumno_id = A.id and 
       C.asignatura_id = B.id;
