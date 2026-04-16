drop database if exists Veterinaria;
create database ips DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci;


use Veterinaria;

drop table if exists Clientes; 
drop table if exists Administrador;
drop table if exists Proveedor; 
drop table if exists Vendedor;
drop table if exists Veterinario;

create table Clientes (id int auto_increment primary key not null, nombre varchar (255) not null, apellido varchar (255) not null, direccion date not null, telefono varchar (255) not null, correo varchar (255) not null, nombre_mascota varchar (255) not null, domicilio varchar (255) not null);

create table Administrador (id int auto_increment primary key not null, 
nombre varchar (255) not null, apellido varchar (255) not null);

create table Proveedor (id int auto_increment primary key not null, 
razon_social varchar (255) not null, direccion varchar (255) not null, telefono varchar (255) not null, correo varchar (255) not null);

create table Vendedor (id int auto_increment primary key not null, 
nombre varchar (255) not null, apellido varchar (255) not null);

create table Veterinario (id int auto_increment primary key not null, 
nombre varchar (255) not null, apellido varchar (255) not null);

insert into RegistroCliente(id, nombre) values(1, 'REALIZADO');
insert into Registrocliente(id, nombre) values(2, 'DATOS INCOMPLETOS');

create table Cliente (id int auto_increment primary key not null, 
id  int not null, 
nombre int not null,
apellido int not null,
direccion int not null,
telefono int not null,
correo int not null,
nombre_mascota int not null,
domicilio int not null);



insert into Cliente (id, nombre, apellido, direccion, telefono, correo, nombre_mascota, domicilio) values ('1',"Diana", "Vanegas","AV 123 # 67 90","3213456788","diana@hotmail.com", "carola","AV 123 # 67 90");
insert into Cliente (id, nombre, apellido, direccion, telefono, correo, nombre_mascota, domicilio) values ('2',"OSCAR", "SAAVEDRA","AV 23 # 123 76","3114567890","oscar@hotmail.com", "Firulais","AV 23 # 123 76");
insert into Cliente (id, nombre, apellido, direccion, telefono, correo, nombre_mascota, domicilio) values ('3',"Martin","Saavedra Vanegas","AV 23 # 123 76","3223451234","martin@gmail.com", "pecas","AV 23 # 123 76");
insert into Cliente (id, nombre, apellido, direccion, telefono, correo, nombre_mascota, domicilio) values ('4',"Isabella","Cruz Vanegas","Cra 34 # 187 - 65","3124567890","isabella@hotmail.com", "Molly","Cra 34 # 187 - 65"); 
insert into Cliente (id, nombre, apellido, direccion, telefono, correo, nombre_mascota, domicilio) values ('5',"Allison","Saavedra Vanegas","Calle 87 # 12 - 56","3217654321","allison@hotmail.com", "Mogolla","Calle 87 # 12 - 56");
	

insert into proveedor (id_proveedor,razon_social,direccion,telefono) values ("1","Industrias Mascotas de Colombia","Cra 34 # 2 - 56 Cali","3214567890");
insert into proveedor (id_proveedor,razon_social,direccion,telefono) values ("2","Animales para siempre Ltda","AV 12 # 124 - 89","3214567890");
insert into proveedor (id_proveedor,razon_social,direccion,telefono) values ("3","Accesorios y medicamentos para mascotas Ltda","AV sierra # 123 - 56 Medellin","3124563678");
insert into proveedor (id_proveedor,razon_social,direccion,telefono) values ("4","Clinica veterinaria dog and cat","Cra 119 # 12 - 45","3222314567");

-- insert into Clientes (idcliente) values (1,4);

insert into Usuario (correo, password,rol) values ('admin@veterinaria.com','1234','admin');
insert into Usuario (correo, password, rol) values ('veterinario@veterinaria.com', 'vet123', 'veterinario');
insert into Usuario (correo, password, rol) values ('dovanegas@hotmail.com', 'cliente123', 'cliente');