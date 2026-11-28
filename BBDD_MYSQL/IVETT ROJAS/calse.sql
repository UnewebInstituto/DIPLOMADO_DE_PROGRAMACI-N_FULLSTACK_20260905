create table personas(
    nombre varchar(80),
    apellido varchar(80),
    telefono varchar(20),
    direccion text
);
para renombrar
alter table ivett rename to personas;

para consultar hay 2 formas
describe personas;
show create table personas;

colocar un campo al principio de la tabla por omision todo campo nuevo se agreaga al final 
alter table personas add column cedula varchar(10) first;

para verificar lo que se agrego colocamos:
describe personas;

para añadir un campo despues de uno pre existente 
alter table personas add column email text after telefono;

para modificar el tipo de datos para un campo de la tabla 
alter table personas modify email varchar(80);
para cambiar nombre de campo y tipo de datos:
alter table personas change telefono telfhab varchar(20);
añadir campos
alter table personas add column telefcel varchar(20) after apellido;
alter table personas add column teleftra varchar(20) after telfhab;

cambiar el nombre de la tabla
alter table personas rename to contacto;