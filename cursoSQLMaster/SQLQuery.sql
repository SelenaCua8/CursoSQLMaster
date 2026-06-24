CREATE DATABASE MTS_Globe;

CREATE TABLE Clientes(
id_cliente INT PRIMARY KEY IDENTITY(1,1),
nombre_cliente VARCHAR(250),
apellido_cliente VARCHAR(250),
telefono_cliente INT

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
    id_hotel INT, -- <--- Primero el tipo de dato
    id_cliente INT, -- <--- Primero el tipo de dato
    FOREIGN KEY (id_hotel) REFERENCES Hoteles(id_hotel), -- <--- Luego la relación
    FOREIGN KEY (id_cliente) REFERENCES Clientes(id_cliente)
);

SELECT * FROM Reservas;


-- 1. Insertamos 3 Clientes
INSERT INTO Clientes (nombre_cliente, apellido_cliente, telefono_cliente)
VALUES ('Selena', 'Gomez', 123456789),
       ('Zahra', 'MTS', 987654321),
       ('Lionel', 'Messi', 555666777);

-- 2. Insertamos 2 Hoteles
INSERT INTO Hoteles (nombre_hotel, ubicacion_hotel)
VALUES ('Hotel Playa Palma', 'Palma de Mallorca'),
       ('Grand Hotel BCN', 'Barcelona');

-- 3. Insertamos 4 Reservas
-- Nota: Asegúrate de que los IDs coincidan con los que se crearon arriba
INSERT INTO Reservas (numero_reserva, fecha_emision_reserva, id_hotel, id_cliente)
VALUES (101, '2024-05-01 10:00:00', 1, 1), -- Selena en Palma
       (102, '2024-05-05 12:30:00', 2, 1), -- Selena en Barcelona (Su 2da reserva)
       (103, '2024-05-10 09:00:00', 1, 2), -- Zahra en Palma
       (104, '2024-05-15 15:00:00', 2, 3); -- Messi en Barcelona