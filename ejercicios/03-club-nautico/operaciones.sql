SET search_path TO ej03_club_nautico;

-- =============================================================================
-- Inserción de datos de prueba (mínimo 5 registros por tabla)
-- =============================================================================

INSERT INTO persona (dni, nombre, apellidos, telefono, direccion) VALUES
('11112222A', 'Alejandro', 'Navarro Soler',   '610111222', 'Paseo Marítimo 12, Palma'),
('22223333B', 'Marta',     'Ríos Delgado',    '610222333', 'Av. del Puerto 45, Valencia'),
('33334444C', 'Gonzalo',   'Peña Morales',    '610333444', 'Calle Marina 8, Alicante'),
('44445555D', 'Isabel',    'Campos Vidal',    '610444555', 'Rambla Nova 30, Tarragona'),
('55556666E', 'Ricardo',   'Salas Méndez',    '610555666', 'Calle del Mar 19, Denia'),
('66667777F', 'Héctor',    'Bravo Castillo',  '610666777', 'Av. Mediterráneo 5, Ibiza'),
('77778888G', 'Nuria',     'Quintero León',   '610777888', 'Calle Faro 14, Mahón'),
('88889999H', 'Sergio',    'Paredes Cruz',    '610888999', 'Calle Velero 21, Cartagena');

INSERT INTO socio (num_socio, dni, fecha_alta) VALUES
(101, '11112222A', '2020-03-15'),
(102, '22223333B', '2021-06-01'),
(103, '33334444C', '2022-01-20'),
(104, '44445555D', '2023-04-10'),
(105, '55556666E', '2024-02-05');

INSERT INTO barco (matricula, nombre, num_amarre, cuota_amarre, num_socio) VALUES
('7A-PM-1-101-20', 'Brisa del Sur',   12, 420.00, 101),
('7A-PM-1-205-21', 'Estrella Polar',  18, 550.00, 101),
('7A-VA-2-310-21', 'Poseidón IV',     25, 380.00, 102),
('7A-AL-3-412-22', 'Mar Adentro',     31, 310.00, 103),
('7A-TA-4-518-23', 'Albatros Azul',   40, 490.00, 104),
('7A-DE-5-622-24', 'Calma Chicha',    47, 295.00, 105);

INSERT INTO salida (id_salida, matricula_barco, dni_patron, fecha_hora_salida, destino) VALUES
(1, '7A-PM-1-101-20', '11112222A', '2025-05-10 09:30:00', 'Isla de Cabrera'),
(2, '7A-PM-1-101-20', '66667777F', '2025-06-14 08:15:00', 'Formentera'),
(3, '7A-PM-1-205-21', '77778888G', '2025-06-22 10:00:00', 'Cala Macarella, Menorca'),
(4, '7A-VA-2-310-21', '22223333B', '2025-07-05 07:45:00', 'Islas Columbretes'),
(5, '7A-VA-2-310-21', '88889999H', '2025-07-19 11:00:00', 'Jávea'),
(6, '7A-AL-3-412-22', '66667777F', '2025-08-02 09:00:00', 'Isla de Tabarca'),
(7, '7A-TA-4-518-23', '44445555D', '2025-08-15 08:30:00', 'Delta del Ebro');

-- =============================================================================
-- Consultas de verificación
-- =============================================================================

-- q1: Barcos cuya cuota mensual de amarre supera los 350 euros
SELECT matricula, nombre, num_amarre, cuota_amarre
FROM barco
WHERE cuota_amarre > 350.00
ORDER BY cuota_amarre DESC;

-- q2: Salidas realizadas a partir de junio de 2025 ordenadas cronológicamente
SELECT id_salida, matricula_barco, dni_patron, fecha_hora_salida, destino
FROM salida
WHERE fecha_hora_salida >= '2025-06-01 00:00:00'
ORDER BY fecha_hora_salida ASC;

-- q3: Embarcaciones con los datos del socio propietario
SELECT b.matricula, b.nombre AS barco, b.num_amarre, b.cuota_amarre,
       s.num_socio, p.nombre || ' ' || p.apellidos AS propietario
FROM barco b
INNER JOIN socio s ON b.num_socio = s.num_socio
INNER JOIN persona p ON s.dni = p.dni
ORDER BY s.num_socio, b.nombre;

-- q4: Salidas indicando el nombre del patrón y si es socio del club o patrón externo
SELECT sa.id_salida, sa.fecha_hora_salida, b.nombre AS barco, sa.destino,
       p.nombre || ' ' || p.apellidos AS patron,
       CASE WHEN so.num_socio IS NOT NULL THEN 'Socio' ELSE 'Externo' END AS tipo_patron
FROM salida sa
INNER JOIN barco b ON sa.matricula_barco = b.matricula
INNER JOIN persona p ON sa.dni_patron = p.dni
LEFT JOIN socio so ON p.dni = so.dni
ORDER BY sa.fecha_hora_salida;

-- q5: Barcos que han realizado 2 o más salidas registradas
SELECT b.matricula, b.nombre AS barco, COUNT(sa.id_salida) AS total_salidas
FROM barco b
INNER JOIN salida sa ON b.matricula = sa.matricula_barco
GROUP BY b.matricula, b.nombre
HAVING COUNT(sa.id_salida) >= 2
ORDER BY total_salidas DESC, b.nombre ASC;
