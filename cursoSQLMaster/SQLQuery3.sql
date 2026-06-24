CREATE VIEW vista_marketing AS
SELECT c.nombre_cliente AS cliente, h.nombre_hotel AS hotel, r.fecha_emision_reserva AS fecha_reserva FROM Reservas r 
INNER JOIN Hoteles h ON r.id_hotel = h.id_hotel
INNER JOIN Clientes c ON r.id_cliente = c.id_cliente;

SELECT * FROM vista_marketing;