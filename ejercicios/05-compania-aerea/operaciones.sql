SET search_path TO ej05_aerolinea;

-- 1. Bases operativas (5 registros)
INSERT INTO base (codigo_base, nombre, ciudad, pais) VALUES
('MAD', 'Base Madrid-Barajas',     'Madrid',    'España'),
('BCN', 'Base Barcelona-El Prat',  'Barcelona', 'España'),
('PMI', 'Base Palma de Mallorca',  'Palma',     'España'),
('ALC', 'Base Alicante-Elche',     'Alicante',  'España'),
('VLC', 'Base Valencia-Manises',   'Valencia',  'España');

-- 2. Personas: 5 pilotos y 5 miembros de tripulación (10 registros)
INSERT INTO persona (codigo_persona, nombre, tipo_persona, codigo_base) VALUES
('PIL-001', 'Carlos Mendoza Ruiz',       'PILOTO',  'MAD'),
('PIL-002', 'Laura Navarro Gómez',       'PILOTO',  'PMI'),
('PIL-003', 'Javier Ortega Serrano',     'PILOTO',  'BCN'),
('PIL-004', 'Elena Castillo Vidal',      'PILOTO',  'MAD'),
('PIL-005', 'Miguel Ángel Torres León',  'PILOTO',  'VLC'),
('TRP-001', 'Sofía Morales Pardo',       'MIEMBRO', 'PMI'),
('TRP-002', 'Andrés Herrera Gil',        'MIEMBRO', 'MAD'),
('TRP-003', 'Lucía Fernández Cano',      'MIEMBRO', 'BCN'),
('TRP-004', 'Diego Romero Prieto',       'MIEMBRO', 'ALC'),
('TRP-005', 'Paula Jiménez Rubio',       'MIEMBRO', 'VLC');

-- 3. Pilotos (5 registros)
INSERT INTO piloto (codigo_persona, horas_vuelo) VALUES
('PIL-001', 8450.5),
('PIL-002', 6120.0),
('PIL-003', 4890.5),
('PIL-004', 9310.0),
('PIL-005', 3250.5);

-- 4. Miembros de tripulación (5 registros)
INSERT INTO miembro_tripulacion (codigo_persona, rol_cabina) VALUES
('TRP-001', 'Sobrecargo'),
('TRP-002', 'Tripulante de Cabina'),
('TRP-003', 'Sobrecargo'),
('TRP-004', 'Tripulante de Cabina'),
('TRP-005', 'Tripulante de Cabina');

-- 5. Aviones (5 registros)
INSERT INTO avion (codigo_avion, tipo, codigo_base_mant) VALUES
('EC-HXA', 'BOEING-747',   'MAD'),
('EC-JKL', 'AIRBUS-A320',  'BCN'),
('EC-MNP', 'BOEING-737',   'PMI'),
('EC-QRS', 'AIRBUS-A321',  'MAD'),
('EC-TUV', 'EMBRAER-195',  'VLC');

-- 6. Rutas de vuelo (5 registros)
INSERT INTO ruta_vuelo (num_vuelo, origen, destino, hora_salida) VALUES
('IB-8830', 'Palma',     'Alicante',  '13:50:00'),
('IB-4102', 'Madrid',    'Barcelona', '08:15:00'),
('IB-5290', 'Barcelona', 'Palma',     '11:30:00'),
('IB-6715', 'Madrid',    'Valencia',  '17:45:00'),
('IB-9040', 'Valencia',  'Madrid',    '20:10:00');

-- 7. Vuelos realizados y programados (6 registros)
INSERT INTO vuelo (id_vuelo, num_vuelo, fecha, codigo_avion, codigo_piloto, estado) VALUES
(1, 'IB-8830', '2025-05-10', 'EC-MNP', 'PIL-002', 'REALIZADO'),
(2, 'IB-4102', '2025-05-11', 'EC-HXA', 'PIL-001', 'REALIZADO'),
(3, 'IB-5290', '2025-05-12', 'EC-JKL', 'PIL-003', 'REALIZADO'),
(4, 'IB-8830', '2025-06-15', 'EC-MNP', 'PIL-002', 'PROGRAMADO'),
(5, 'IB-6715', '2025-06-20', 'EC-QRS', 'PIL-004', 'PROGRAMADO'),
(6, 'IB-9040', '2025-07-02', 'EC-TUV', 'PIL-005', 'PROGRAMADO');

-- 8. Tripulación asignada a vuelos (10 registros)
INSERT INTO tripulacion_vuelo (id_vuelo, codigo_miembro) VALUES
(1, 'TRP-001'),
(1, 'TRP-004'),
(2, 'TRP-002'),
(2, 'TRP-003'),
(3, 'TRP-003'),
(3, 'TRP-001'),
(4, 'TRP-001'),
(4, 'TRP-004'),
(5, 'TRP-002'),
(6, 'TRP-005');

-- ============================================================
-- CONSULTAS DE VERIFICACIÓN
-- ============================================================

-- q1: Filtro condicional - Pilotos con más de 5000 horas de vuelo ordenados descendentemente
SELECT p.codigo_persona, pe.nombre, p.horas_vuelo, pe.codigo_base
FROM piloto p
JOIN persona pe ON pe.codigo_persona = p.codigo_persona
WHERE p.horas_vuelo > 5000
ORDER BY p.horas_vuelo DESC;

-- q2: Filtro condicional - Vuelos programados a partir de junio de 2025
SELECT id_vuelo, num_vuelo, fecha, codigo_avion, codigo_piloto, estado
FROM vuelo
WHERE estado = 'PROGRAMADO' AND fecha >= '2025-06-01'
ORDER BY fecha ASC;

-- q3: INNER JOIN - Detalle completo de vuelos con ruta, avión y piloto responsable
SELECT v.id_vuelo, v.num_vuelo, r.origen, r.destino, r.hora_salida, v.fecha,
       a.codigo_avion, a.tipo AS tipo_avion, pe.nombre AS piloto, v.estado
FROM vuelo v
INNER JOIN ruta_vuelo r ON r.num_vuelo = v.num_vuelo
INNER JOIN avion a ON a.codigo_avion = v.codigo_avion
INNER JOIN persona pe ON pe.codigo_persona = v.codigo_piloto
ORDER BY v.fecha, r.hora_salida;

-- q4: LEFT JOIN - Miembros de tripulación y vuelos asignados
SELECT pe.codigo_persona, pe.nombre AS tripulante, mt.rol_cabina,
       v.num_vuelo, v.fecha, v.estado
FROM miembro_tripulacion mt
INNER JOIN persona pe ON pe.codigo_persona = mt.codigo_persona
LEFT JOIN tripulacion_vuelo tv ON tv.codigo_miembro = mt.codigo_persona
LEFT JOIN vuelo v ON v.id_vuelo = tv.id_vuelo
ORDER BY pe.nombre, v.fecha;

-- q5: Agregación - Bases con al menos 2 personas asignadas y promedio de horas de sus pilotos
SELECT b.codigo_base, b.nombre AS base,
       COUNT(pe.codigo_persona) AS total_personal,
       COUNT(p.codigo_persona) AS total_pilotos,
       ROUND(AVG(p.horas_vuelo), 1) AS promedio_horas_pilotos
FROM base b
INNER JOIN persona pe ON pe.codigo_base = b.codigo_base
LEFT JOIN piloto p ON p.codigo_persona = pe.codigo_persona
GROUP BY b.codigo_base, b.nombre
HAVING COUNT(pe.codigo_persona) >= 2
ORDER BY total_personal DESC;
