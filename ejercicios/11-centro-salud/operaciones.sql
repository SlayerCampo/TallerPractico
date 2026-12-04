SET search_path TO ej11_centro_salud;

INSERT INTO personal (nif, nombre, direccion, telefono, poblacion, provincia, codigo_postal, num_ss, rol_personal) VALUES
('18901234A', 'Dr. Alberto Ruiz Serrano', 'Avda del Mar 22', '610101010', 'Castellon', 'Castellon', '12003', '120011223344', 'MEDICO'),
('18901235B', 'Dra. Beatriz Vidal Cano', 'Calle Colon 41', '610202020', 'Castellon', 'Castellon', '12001', '120022334455', 'MEDICO'),
('18901236C', 'Dr. Fernando Lopez Mora', 'Calle Herrero 15', '610303030', 'Vila-real', 'Castellon', '12540', '120033445566', 'MEDICO'),
('18901237D', 'Dra. Nuria Castro Beltran', 'Avda Casalduch 8', '610404040', 'Castellon', 'Castellon', '12005', '120044556677', 'MEDICO'),
('18901238E', 'Dr. Pablo Herrero Gil', 'Calle Trinidad 11', '610505050', 'Benicassim', 'Castellon', '12560', '120055667788', 'MEDICO'),
('18901239F', 'Dra. Silvia Ramos Ortiz', 'Plaza Santa Clara 4', '610606060', 'Castellon', 'Castellon', '12001', '120066778899', 'MEDICO'),
('18902240G', 'Carmen Soler Perez', 'Calle Asensi 17', '620101010', 'Castellon', 'Castellon', '12002', '120077889900', 'EMPLEADO'),
('18902241H', 'Miguel Angel Roca Diaz', 'Calle Navarra 30', '620202020', 'Burriana', 'Castellon', '12530', '120088990011', 'EMPLEADO'),
('18902242J', 'Teresa Molina Campos', 'Avda Valencia 90', '620303030', 'Castellon', 'Castellon', '12006', '120099001122', 'EMPLEADO'),
('18902243K', 'Raul Dominguez Sanz', 'Calle Mayor 55', '620404040', 'Onda', 'Castellon', '12200', '120010203040', 'EMPLEADO'),
('18902244L', 'Isabel Navarro Fuentes', 'Ronda Magdalena 12', '620505050', 'Castellon', 'Castellon', '12004', '120020304050', 'EMPLEADO');

INSERT INTO medico (nif, num_colegiado, tipo_medico) VALUES
('18901234A', 'COL-12-4501', 'TITULAR'),
('18901235B', 'COL-12-4502', 'TITULAR'),
('18901236C', 'COL-12-4510', 'INTERINO'),
('18901237D', 'COL-12-4601', 'SUSTITUTO'),
('18901238E', 'COL-12-4602', 'SUSTITUTO'),
('18901239F', 'COL-12-4603', 'SUSTITUTO');

INSERT INTO empleado (nif, categoria) VALUES
('18902240G', 'ATS'),
('18902241H', 'ATS_ZONA'),
('18902242J', 'AUXILIAR_ENFERMERIA'),
('18902243K', 'CELADOR'),
('18902244L', 'ADMINISTRATIVO');

INSERT INTO horario_consulta (nif_medico, dia_semana, hora_inicio, hora_fin) VALUES
('18901234A', 'LUNES', '08:30', '14:00'),
('18901234A', 'MIERCOLES', '08:30', '14:00'),
('18901234A', 'VIERNES', '09:00', '13:30'),
('18901235B', 'MARTES', '08:30', '14:30'),
('18901235B', 'JUEVES', '15:00', '20:00'),
('18901236C', 'LUNES', '15:00', '20:00'),
('18901237D', 'MARTES', '09:00', '14:00'),
('18901238E', 'JUEVES', '08:30', '13:30');

INSERT INTO sustitucion (nif_medico, fecha_alta, fecha_baja) VALUES
('18901237D', '2024-01-10', '2024-02-15'),
('18901237D', '2024-06-01', NULL),
('18901238E', '2024-02-01', '2024-03-20'),
('18901238E', '2024-04-10', '2024-05-05'),
('18901239F', '2024-05-15', NULL);

INSERT INTO vacacion (nif_personal, fecha_inicio, fecha_fin, estado) VALUES
('18901234A', '2024-03-01', '2024-03-10', 'DISFRUTADA'),
('18901234A', '2024-08-01', '2024-08-15', 'PLANIFICADA'),
('18901235B', '2024-04-15', '2024-04-22', 'DISFRUTADA'),
('18902240G', '2024-07-01', '2024-07-15', 'PLANIFICADA'),
('18902242J', '2024-02-12', '2024-02-18', 'DISFRUTADA'),
('18902244L', '2024-09-02', '2024-09-12', 'PLANIFICADA');

INSERT INTO paciente (nif, nombre, direccion, telefono, codigo_postal, num_ss, nif_medico) VALUES
('53100101M', 'Andres Garcia Rubio', 'Calle Alloza 14', '650111222', '12001', '121000111222', '18901234A'),
('53100102N', 'Elena Pardo Gimenez', 'Avda Almazora 28', '650222333', '12005', '121000222333', '18901234A'),
('53100103P', 'Jose Luis Martin Vera', 'Calle San Vicente 9', '650333444', '12001', '121000333444', '18901235B'),
('53100104Q', 'Lucia Ortega Blasco', 'Calle Zaragoza 6', '650444555', '12001', '121000444555', '18901235B'),
('53100105R', 'Mario Campos Leon', 'Avda Chatellerault 3', '650555666', '12005', '121000555666', '18901236C'),
('53100106S', 'Patricia Gil Lozano', 'Calle Gobernador 18', '650666777', '12003', '121000666777', '18901234A');

-- q1: Personal residente en Castellon con rol MEDICO ordenado alfabeticamente
SELECT nif, nombre, telefono, poblacion, num_ss
FROM personal
WHERE poblacion = 'Castellon' AND rol_personal = 'MEDICO'
ORDER BY nombre ASC;

-- q2: Vacaciones planificadas para el segundo semestre de 2024
SELECT nif_personal, fecha_inicio, fecha_fin, estado
FROM vacacion
WHERE estado = 'PLANIFICADA' AND fecha_inicio >= '2024-07-01'
ORDER BY fecha_inicio ASC;

-- q3: Medicos sustitutos que actualmente estan realizando una sustitucion (sin fecha de baja)
SELECT p.nombre AS medico, m.num_colegiado, s.fecha_alta, s.fecha_baja
FROM medico m
INNER JOIN personal p ON m.nif = p.nif
INNER JOIN sustitucion s ON m.nif = s.nif_medico
WHERE m.tipo_medico = 'SUSTITUTO' AND s.fecha_baja IS NULL
ORDER BY s.fecha_alta ASC;

-- q4: Pacientes asignados junto con su medico de cabecera y horarios de consulta
SELECT pa.nombre AS paciente, pe.nombre AS medico, m.tipo_medico, h.dia_semana, h.hora_inicio, h.hora_fin
FROM paciente pa
INNER JOIN medico m ON pa.nif_medico = m.nif
INNER JOIN personal pe ON m.nif = pe.nif
LEFT JOIN horario_consulta h ON m.nif = h.nif_medico
ORDER BY pa.nombre, h.dia_semana;

-- q5: Medicos con al menos 2 pacientes asignados
SELECT pe.nombre AS medico, m.tipo_medico, COUNT(pa.nif) AS total_pacientes
FROM medico m
INNER JOIN personal pe ON m.nif = pe.nif
INNER JOIN paciente pa ON m.nif = pa.nif_medico
GROUP BY m.nif, pe.nombre, m.tipo_medico
HAVING COUNT(pa.nif) >= 2
ORDER BY total_pacientes DESC;
