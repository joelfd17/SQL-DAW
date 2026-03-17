CREATE DATABASE ClubNautico;
Use ClubNautico;

CREATE TABLE Socios (
    id_nie VARCHAR(10) PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    direccion VARCHAR(150),
    telefono VARCHAR(20),
    fecha_ingreso DATE
);
CREATE TABLE Embarcaciones (
    id_matricula VARCHAR(6) PRIMARY KEY,
    nombre VARCHAR(100),
    tipo VARCHAR(50),
    dimensiones VARCHAR(50),
    fecha_asignacion DATE,
    id_nie VARCHAR(15)
);
CREATE TABLE Amarres (
    id_numero INT PRIMARY KEY,
	lectura_contador INT,
    servicios ENUM('SI','NO'),
    fecha_compra DATE,
    letra CHAR(1),
    id_matricula VARCHAR(20)
);
CREATE TABLE Zona (
    letra VARCHAR(1) PRIMARY KEY,
    tipo_barcos VARCHAR(50),
    numero_barcos INT,
    profundidad DECIMAL(5,2),
    ancho_amarres DECIMAL(5,2)
);
CREATE TABLE Empleados (
    id_empleado INT PRIMARY KEY,
    nombre VARCHAR(100),
    direccion VARCHAR(150),
    telefono VARCHAR(20),
    especialidad VARCHAR(100)
);