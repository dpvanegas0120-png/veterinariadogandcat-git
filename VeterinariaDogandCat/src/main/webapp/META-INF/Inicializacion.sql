

drop database if exists veterinariadogandcat;
create database veterinariadogandcat DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci;


use veterinariadogandcat;

drop table if exists Citas; 
drop table if exists Cliente;
drop table if exists Compras; 
drop table if exists Domicilio;
drop table if exists inventario;
drop table if exists Proveedor;
drop table if exists Servicio;

create table Cliente (id int auto_increment primary key not null, nombre varchar (255) not null, apellido varchar (255) not null, direccion date not null, telefono varchar (255) not null, correo date not null,nombre_mascota date not null,domicilio date not null);

create table proveedor (id int auto_increment primary key not null, 
razon_social varchar (255) not null, direccion varchar (255) not null, 
telefono varchar (255) not null,correo date not null);

create table Usuario(id int auto_increment primary key not null, password varchar(100) not null);

create table Citas(
  id int not null primary key auto_increment,
  nombre varchar(45) not null, telefono varchar (45) not null, fecha varchar (45) not null, hora varchar (45) not null);

insert into EstadoCita(id, nombre) values(1, 'PROGRAMADA');
insert into EstadoCita(id, nombre) values(2, 'CANCELADA');
insert into EstadoCita(id, nombre) values(3, 'REALIZADA');

create table CitaMedica (id int auto_increment primary key not null, 
idCliente int not null, 
idVeterinario int not null,
fechaHora dateTime not null,
idEstadoCita int not null default 1
);

insert into Cliente (id, nombre, apellido, direccion, telefono, correo, nombre_mascota, domicilio) values ("1",'Diana', 'Vanegas','AV 123 # 67 90','3213456788',"diana@hotmail.com", "carola", "AV 123 # 67 90");
insert into Cliente (id, nombre, apellido, direccion, telefono, correo, nombre_mascota, domicilio) values ("2",'Oscar', 'Saavedra','CRA 45 # 67 -90','3114567890', "oscar@hotmail.com", "Firulais","CRA 45 # 67 -90");
insert into Cliente (id, nombre, apellido, direccion, telefono, correo, nombre_mascota, domicilio) values ("3",'Martin','Saavedra Vanegas','AV 23 # 123 76','3223451234',"martin@gmail.com", "pecas", "AV 23 # 123 76");
insert into Cliente (id, nombre, apellido, direccion, telefono, correo, nombre_mascota, domicilio) values ("4",'Isabella','Cruz Vanegas','Cra 34 # 187 - 65','3124567890', "isabella@gmail.com","Molly","Cra 34 # 187 - 65");
insert into Cliente (id, nombre, apellido, direccion, telefono, correo, nombre_mascota, domicilio) values ("5",'Allison','Saavedra Vanegas','Calle 87 # 12 - 56','3217654321',"allison@hotmail.com", "Mogolla","Calle 87 # 12 - 56");



insert into Proveedor (id_proveedor, razon_social, direccion, telefono, correo) values ("1", "Industrias Mascotas de Colombia", "Cra 34 # 2 - 56 Cali","3214567890");
insert into Proveedor (id_proveedor, razon_social, direccion, telefono, correo) values ("2", "Animales para siempre Ltda", "AV 12 # 124 - 89", "321 4567890");
insert into Proveedor (id_proveedor, razon_social, direccion, telefono, correo) values ("3", "Accesorios y medicamentos para mascotas Ltda", "AV sierra # 123 - 56 Medellin","3124563678");
insert into Proveedor (id_proveedor, razon_social, direccion, telefono, correo) values ("4", "Clinica veterinaria dog and cat", "Cra 119 # 12 - 45", "3214567887");


insert into Cliente (id, password,rol) values ('cliente@hotmail.com','1234','cliente');
insert into Administrador (id, password, rol) values ('admin@hotmail.com', 'admin123', 'admin');
insert into Vendedor (id, password, rol) values ('vendedor@hotmail.com', 'vendedor123', 'vendedor');



