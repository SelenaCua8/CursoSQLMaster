USE MTS_Globe; -- Esto le dice: "Entra en esta carpeta"
GO
SELECT c.nombre_cliente AS cliente, h.nombre_hotel AS hotel, r.fecha_emision_reserva AS reserva FROM Reservas r
INNER JOIN Hoteles h
ON r.id_hotel = h.id_hotel
INNER JOIN Clientes c
ON r.id_cliente = c.id_cliente;

ALTER DATABASE MTS_Globe SET ONLINE;


USE MTS_Globe;
GO

-- Insertamos Hoteles
INSERT INTO Hoteles (nombre_hotel, ubicacion_hotel)
VALUES ('Hotel Playa Palma', 'Mallorca'), ('Grand Hotel BCN', 'Barcelona');

-- Insertamos Clientes
INSERT INTO Clientes (nombre_cliente, apellido_cliente, telefono_cliente)
VALUES ('Selena', 'Gomez', '123456'), ('Lionel', 'Messi', '999888');

-- Insertamos Reservas (Relacionando los IDs 1 y 2 que se crean arriba)
INSERT INTO Reservas (numero_reserva, fecha_emision_reserva, id_hotel, id_cliente)
VALUES (101, GETDATE(), 1, 1), (102, GETDATE(), 2, 2);
GO

USE master;
GO

-- 1. Si la base existe, la borramos para limpiar errores
IF EXISTS (SELECT name FROM sys.databases WHERE name = 'MTS_Globe')
BEGIN
    ALTER DATABASE MTS_Globe SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
    DROP DATABASE MTS_Globe;
END
GO

-- 2. Creamos la base de datos desde cero
CREATE DATABASE MTS_Globe;
GO

-- 3. Entramos a la base de datos (Esto es lo que te faltaba antes)
USE MTS_Globe;
GO

-- 4. Creamos las tablas
CREATE TABLE Clientes(
    id_cliente INT PRIMARY KEY IDENTITY(1,1),
    nombre_cliente VARCHAR(250),
    apellido_cliente VARCHAR(250),
    telefono_cliente VARCHAR(20) -- Lo cambié a VARCHAR para que no dé error con números largos
);

CREATE TABLE Hoteles(
    id_hotel INT PRIMARY KEY IDENTITY(1,1),
    nombre_hotel VARCHAR(250),
    ubicacion_hotel VARCHAR(250)
);

CREATE TABLE Reservas(
    id_reserva INT PRIMARY KEY IDENTITY(1,1),
    numero_reserva INT,
    fecha_emision_reserva DATETIME,
    id_hotel INT,
    id_cliente INT,
    FOREIGN KEY (id_hotel) REFERENCES Hoteles(id_hotel),
    FOREIGN KEY (id_cliente) REFERENCES Clientes(id_cliente)
);
GO