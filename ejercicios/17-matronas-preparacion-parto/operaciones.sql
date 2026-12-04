-- ============================================================================
-- Ejercicio 17: Matronas y Clases de Preparación al Parto - Datos y Consultas
-- ============================================================================

SET search_path TO ej17_matronas;

-- 1. Matronas (7 registros)
INSERT INTO matrona (nombre, centro_atencion) VALUES
    ('Carmen Gil Morales',    'CS Gran Vía'),
    ('Isabel Navarro Ruiz',   'CS Rafalafena'),
    ('Teresa Vidal Soler',    'CS Pintor Sorolla'),
    ('Pilar Ferrer Blasco',   'CS Fernando el Católico'),
    ('Rosa María Sanz Alba',  'CS Illes Columbretes'),
    ('Beatriz Campos León',   'CS Palleter'),
    ('Amparo Llorens Prats',  'CS Grau');

-- 2. Horarios semanales de consulta (10 registros)
INSERT INTO horario_matrona (nombre_matrona, dia_semana, hora_inicio, hora_fin) VALUES
    ('Carmen Gil Morales',   'Lunes',     '08:30', '14:00'),
    ('Carmen Gil Morales',   'Miércoles', '09:00', '13:30'),
    ('Isabel Navarro Ruiz',  'Martes',    '08:00', '14:00'),
    ('Isabel Navarro Ruiz',  'Jueves',    '15:00', '19:00'),
    ('Teresa Vidal Soler',   'Lunes',     '09:00', '14:30'),
    ('Teresa Vidal Soler',   'Viernes',   '08:30', '13:00'),
    ('Pilar Ferrer Blasco',  'Martes',    '09:00', '14:00'),
    ('Rosa María Sanz Alba', 'Miércoles', '08:00', '13:30'),
    ('Beatriz Campos León',  'Jueves',    '08:30', '14:00'),
    ('Amparo Llorens Prats', 'Viernes',   '09:00', '14:00');

-- 3. Centros de salud (8 registros)
INSERT INTO centro_salud (nombre, direccion, nombre_matrona) VALUES
    ('CS Gran Vía',             'Gran Vía Tárrega Monteblanco 12', 'Carmen Gil Morales'),
    ('CS Barranquet',           'C/ Barranquet 4',                 'Carmen Gil Morales'),
    ('CS Rafalafena',           'Av. Lidón 28',                    'Isabel Navarro Ruiz'),
    ('CS Pintor Sorolla',       'Plaza Pintor Sorolla 9',          'Teresa Vidal Soler'),
    ('CS Fernando el Católico', 'C/ Fernando el Católico 33',      'Pilar Ferrer Blasco'),
    ('CS Illes Columbretes',    'Av. Villarreal 50',               'Rosa María Sanz Alba'),
    ('CS Palleter',             'C/ Palleter 18',                  'Beatriz Campos León'),
    ('CS Grau',                 'Paseo Buenavista 21',             'Amparo Llorens Prats');

-- 4. Matronas profesoras (5 de las 7 matronas imparten clases)
INSERT INTO matrona_profesora (nombre_matrona) VALUES
    ('Carmen Gil Morales'),
    ('Isabel Navarro Ruiz'),
    ('Teresa Vidal Soler'),
    ('Pilar Ferrer Blasco'),
    ('Rosa María Sanz Alba');

-- 5. Clases de preparación al parto (5 registros)
INSERT INTO clase_preparacion (centro_clase, nombre_profesora, dia_semana, hora_inicio, tiene_gimnasio, tiene_audiovisuales) VALUES
    ('Centro Polivalente Norte',  'Carmen Gil Morales',   'Martes',    '18:00', TRUE, TRUE),
    ('Centro Cultural La Marina', 'Isabel Navarro Ruiz',  'Miércoles', '17:30', TRUE, TRUE),
    ('Polideportivo Ciutat',      'Teresa Vidal Soler',   'Jueves',    '18:30', TRUE, TRUE),
    ('Casa de la Salud Sur',      'Pilar Ferrer Blasco',  'Lunes',     '17:00', TRUE, TRUE),
    ('Centro Cívico Este',        'Rosa María Sanz Alba', 'Viernes',   '11:00', TRUE, TRUE);

-- 6. Mujeres embarazadas (8 registros)
INSERT INTO embarazada (num_ss, nombre, direccion, edad, num_hijos, fecha_alta, semana_alta, centro_salud) VALUES
    ('12/100001/01', 'Laura Martínez Pérez',   'C/ Mayor 20, 3ºA',       31, 0, '2024-09-10',  8, 'CS Gran Vía'),
    ('12/100002/02', 'Ana Belén Torres Gil',   'Av. Lidón 44, 1ºB',      29, 1, '2024-09-15',  9, 'CS Rafalafena'),
    ('12/100003/03', 'Elena Sánchez Vidal',    'C/ Colón 15, 2ºC',       34, 2, '2024-09-20', 10, 'CS Pintor Sorolla'),
    ('12/100004/04', 'Marta López Navarro',    'C/ Barranquet 10, 4ºA',  27, 0, '2024-10-01', 11, 'CS Barranquet'),
    ('12/100005/05', 'Sofía Ruiz Campos',      'Av. Villarreal 62, 5ºB', 36, 1, '2024-10-05',  8, 'CS Illes Columbretes'),
    ('12/100006/06', 'Paula Ferrer Ortiz',     'C/ Palleter 8, 1ºA',     30, 0, '2024-10-12',  9, 'CS Palleter'),
    ('12/100007/07', 'Lucía Serrano Díaz',     'C/ Fernando Católico 5', 33, 1, '2024-10-18', 10, 'CS Fernando el Católico'),
    ('12/100008/08', 'Claudia Prats Romero',   'Paseo Buenavista 30',    28, 0, '2024-10-25',  7, 'CS Grau');

-- 7. Asistencias a clases de preparación al parto (12 registros)
INSERT INTO asistencia_clase (num_ss, centro_clase, fecha, semana_gestacion_clase) VALUES
    ('12/100001/01', 'Centro Polivalente Norte',  '2025-02-11', 30),
    ('12/100001/01', 'Centro Polivalente Norte',  '2025-02-18', 31),
    ('12/100001/01', 'Centro Cultural La Marina', '2025-02-26', 32),
    ('12/100002/02', 'Centro Cultural La Marina', '2025-02-12', 30),
    ('12/100002/02', 'Centro Cultural La Marina', '2025-02-19', 31),
    ('12/100003/03', 'Polideportivo Ciutat',      '2025-02-13', 31),
    ('12/100003/03', 'Polideportivo Ciutat',      '2025-02-20', 32),
    ('12/100004/04', 'Centro Polivalente Norte',  '2025-02-18', 31),
    ('12/100005/05', 'Centro Cívico Este',        '2025-02-21', 30),
    ('12/100005/05', 'Centro Cívico Este',        '2025-02-28', 31),
    ('12/100006/06', 'Casa de la Salud Sur',      '2025-02-24', 30),
    ('12/100007/07', 'Casa de la Salud Sur',      '2025-02-24', 30);

-- ============================================================================
-- CONSULTAS DE VERIFICACIÓN
-- ============================================================================

-- q1 (Filtro condicional): Embarazadas primerizas (0 hijos) con edad >= 28 años
SELECT num_ss, nombre, edad, num_hijos, centro_salud, fecha_alta, semana_alta
FROM embarazada
WHERE num_hijos = 0
  AND edad >= 28
ORDER BY edad DESC, nombre ASC;

-- q2 (Filtro condicional): Clases de preparación al parto impartidas en horario de tarde (>= 17:00)
SELECT centro_clase, nombre_profesora, dia_semana, hora_inicio
FROM clase_preparacion
WHERE hora_inicio >= '17:00'
ORDER BY hora_inicio ASC;

-- q3 (JOIN): Hoja de asistencia completa con datos de la embarazada, su matrona de seguimiento y la profesora de la clase
SELECT a.fecha,
       a.centro_clase,
       cp.nombre_profesora AS profesora_clase,
       e.nombre AS embarazada,
       e.edad,
       e.num_hijos,
       a.semana_gestacion_clase,
       cs.nombre_matrona AS matrona_seguimiento
FROM asistencia_clase a
INNER JOIN embarazada e ON e.num_ss = a.num_ss
INNER JOIN centro_salud cs ON cs.nombre = e.centro_salud
INNER JOIN clase_preparacion cp ON cp.centro_clase = a.centro_clase
ORDER BY a.fecha, e.nombre;

-- q4 (LEFT JOIN): Matronas con la clase de preparación que imparten (incluyendo las que no dan clases)
SELECT m.nombre AS matrona, m.centro_atencion, cp.centro_clase, cp.dia_semana, cp.hora_inicio
FROM matrona m
LEFT JOIN clase_preparacion cp ON cp.nombre_profesora = m.nombre
ORDER BY m.nombre;

-- q5 (Agregación GROUP BY / HAVING): Número de clases asistidas por embarazada (solo quienes han asistido a 2 o más sesiones)
SELECT e.num_ss,
       e.nombre,
       cs.nombre_matrona AS matrona_seguimiento,
       COUNT(a.fecha) AS total_clases_asistidas,
       MAX(a.semana_gestacion_clase) AS ultima_semana_registrada
FROM embarazada e
INNER JOIN centro_salud cs ON cs.nombre = e.centro_salud
INNER JOIN asistencia_clase a ON a.num_ss = e.num_ss
GROUP BY e.num_ss, e.nombre, cs.nombre_matrona
HAVING COUNT(a.fecha) >= 2
ORDER BY total_clases_asistidas DESC, e.nombre ASC;
