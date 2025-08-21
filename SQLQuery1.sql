create database MiServicio

go 
use MiServicio 
go

create table Clientes (
DNI int primary key,
apellidos varchar (25) not null,
nombre varchar (25) not null,
direccion varchar (300) not null,
CP varchar (100) not null,
Poblacion varchar (50) not null,
telefono varchar (20) not null, 
telefono2 varchar (20));
go

create table Coches (
Matricula varchar (15) primary key,
DNIpropietario int FOREIGN KEY REFERENCES Clientes(DNI),
marca varchar (30) not null,
modelo varchar (30) not null,
Color varchar (20) not null,
km varchar (40) not null);
go

create table Reparaciones (
NumReparacion int identity (1,1) primary key,
matricula varchar (15) FOREIGN KEY REFERENCES Coches(Matricula),
descripcion varchar (100) not null,
fechaEntrada date not null,
fechaSalida date not null,
horas time(2));
go

create table Piezas (
referencia int identity (1,1)primary key,
descripcion varchar (100),
precio decimal (7,2),
stock int not null);
go

create table DetallesReparacion (
NumReparacion int FOREIGN KEY REFERENCES Reparaciones(NumReparacion),
referencia int FOREIGN KEY REFERENCES Piezas(referencia),
Unidades int not null);
go

Insert into Clientes values (12345678, 'García López', 'María', 'Calle Mayor 15', '28013', 'Madrid', '600123456', '911223344'),
(23456789, 'Martínez Ruiz', 'Carlos', 'Av. Diagonal 100', '08019', 'Barcelona', '620987654', '931112233'),
(34567890, 'Sánchez Torres', 'Lucía', 'C/ Real 20', '41001', 'Sevilla', '630111222', NULL),
(45678901, 'Fernández Gómez', 'Javier', 'Plaza España 3', '50001', 'Zaragoza', '640333444', '976001122'),
(56789012, 'López Díaz', 'Ana', 'C/ Sol 8', '29001', 'Málaga', '650555666', NULL),
(67890123, 'Ramírez Peña', 'David', 'C/ Luna 25', '46001', 'Valencia', '660777888', '963123456'),
(78901234, 'Moreno Castro', 'Laura', 'Av. Libertad 10', '39001', 'Santander', '670999000', NULL),
(89012345, 'Jiménez Salas', 'Pablo', 'C/ Norte 44', '15001', 'A Coruña', '680111333', '981223344'),
(90123456, 'Herrera Molina', 'Sara', 'C/ Sur 12', '07001', 'Palma', '690222444', '971445566'),
(12349012, 'Navarro Campos', 'Elena', 'Av. Andalucía 50', '18001', 'Granada', '600777888', NULL);
go

Insert into Coches values ('1234ABC', 12345678, 'Toyota', 'Corolla', 'Rojo', '45000'),
('2345DEF', 23456789, 'Ford', 'Focus', 'Negro', '78000'),
('3456GHI', 34567890, 'Renault', 'Clio', 'Blanco', '52000'),
('4567JKL', 45678901, 'Seat', 'Ibiza', 'Azul', '61000'),
('5678MNO', 56789012, 'Volkswagen', 'Golf', 'Gris', '33000'),
('6789PQR', 67890123, 'Peugeot', '308', 'Rojo', '40000'),
('7890STU', 78901234, 'Citroën', 'C4', 'Negro', '70000'),
('8901VWX', 89012345, 'Hyundai', 'i30', 'Blanco', '29000'),
('9012YZA', 90123456, 'Kia', 'Ceed', 'Gris', '120000'),
('0123BCD', 12349012, 'Mazda', '3', 'Azul', '85000');
go

insert into Reparaciones values ('1234ABC', 'Cambio de aceite y filtros', '2025-07-01', '2025-07-01', '02:00:00'),
('2345DEF', 'Revisión de frenos', '2025-07-03', '2025-07-03', '01:30:00'),
('3456GHI', 'Sustitución de correa de distribución', '2025-07-05', '2025-07-06', '05:00:00'),
('4567JKL', 'Reparación de sistema eléctrico', '2025-07-07', '2025-07-08', '03:45:00'),
('5678MNO', 'Pintura del parachoques trasero', '2025-07-10', '2025-07-11', '04:15:00'),
('6789PQR', 'Reemplazo de batería', '2025-07-12', '2025-07-12', '01:00:00'),
('7890STU', 'Cambio de pastillas de freno', '2025-07-13', '2025-07-13', '01:45:00'),
('8901VWX', 'Diagnóstico de motor', '2025-07-14', '2025-07-14', '02:30:00'),
('9012YZA', 'Sustitución de embrague', '2025-07-15', '2025-07-17', '06:00:00'),
('0123BCD', 'Revisión general', '2025-07-18', '2025-07-18', '03:00:00');
go

insert into Piezas values ('Filtro de aceite', 12.50, 50),
('Pastillas de freno delanteras', 35.90, 30),
('Batería 12V 60Ah', 89.99, 15),
('Correa de distribución', 45.75, 20),
('Aceite sintético 5W30 4L', 29.90, 40),
('Amortiguador delantero izquierdo', 65.00, 10),
('Lámpara halógena H7', 8.20, 100),
('Embrague completo', 210.00, 5),
('Filtro de aire', 14.30, 35),
('Sensor de oxígeno', 56.60, 12);
go

insert into DetallesReparacion values (1, 1, 1), 
(1, 5, 1),   
(2, 2, 1),   
(3, 4, 1),  
(4, 7, 2),   
(5, 6, 1),   
(6, 3, 1),   
(7, 2, 1),   
(8, 10, 1),  
(9, 8, 1);
go

Select *From Clientes;
Select *from Coches;