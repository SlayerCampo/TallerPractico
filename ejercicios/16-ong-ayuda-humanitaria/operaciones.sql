-- ============================================================================
-- Ejercicio 16: ONG de Ayuda Humanitaria - Datos y Consultas
-- ============================================================================

SET search_path TO ej16_ong_ayuda;

-- 1. Sedes (5 registros)
INSERT INTO sede (ciudad, direccion, director) VALUES
    ('Madrid',    'C/ Alcalá 140, 28009',      'Helena Pardo Ruiz'),
    ('Barcelona', 'Av. Diagonal 420, 08037',   'Jordi Serra Vidal'),
    ('Valencia',  'C/ Xàtiva 24, 46002',       'Amparo Blasco Gil'),
    ('Sevilla',   'Av. Constitución 18, 41004','Manuel Domínguez Paz'),
    ('Bilbao',    'Gran Vía 55, 48011',        'Nerea Etxebarria');

-- 2. Tipos de cuota (5 registros)
INSERT INTO tipo_cuota (tipo, importe_anual) VALUES
    ('Mínima',    10.00),
    ('Media',     20.00),
    ('Máxima',    30.00),
    ('Protector', 60.00),
    ('Solidaria', 100.00);

-- 3. Socios (7 registros)
INSERT INTO socio (dni, nombre, direccion, cta_banco, fecha_pago, tipo_cuota, ciudad_sede) VALUES
    ('11111111A', 'Sofía Morales Cruz',    'C/ Goya 12, Madrid',        'ES1121000418450200051111', '2025-01-10', 'Máxima',    'Madrid'),
    ('22222222B', 'Andrés Castro Vega',    'C/ Balmes 88, Barcelona',   'ES2221000418450200052222', '2025-01-15', 'Media',     'Barcelona'),
    ('33333333C', 'Carmen Navarro León',   'Av. Cid 40, Valencia',      'ES3321000418450200053333', '2025-01-20', 'Protector', 'Valencia'),
    ('44444444D', 'Diego Romero Salas',    'C/ Sierpes 15, Sevilla',    'ES4421000418450200054444', '2025-02-01', 'Mínima',    'Sevilla'),
    ('55555555E', 'Iker Bilbao Aguirre',   'C/ Licenciado Poza 9',      'ES5521000418450200055555', '2025-02-05', 'Solidaria', 'Bilbao'),
    ('66666666F', 'Lucía Serrano Ortiz',   'C/ Serrano 90, Madrid',     'ES6621000418450200056666', '2025-02-10', 'Máxima',    'Madrid'),
    ('77777777G', 'Marc Puigdomènech',     'C/ Aragón 205, Barcelona',  'ES7721000418450200057777', '2025-02-12', 'Protector', 'Barcelona');

-- 4. Voluntarios (10 registros: 5 administrativos, 5 sanitarios)
INSERT INTO voluntario (dni, nombre, direccion, tipo_voluntario, ciudad_sede) VALUES
    ('80000001A', 'Laura Méndez Gil',       'C/ Bravo Murillo 30', 'ADMINISTRATIVO', 'Madrid'),
    ('80000002B', 'Pau Ferrer Riera',       'C/ Mallorca 150',     'ADMINISTRATIVO', 'Barcelona'),
    ('80000003C', 'Clara Soler Campos',     'C/ Colón 19',         'ADMINISTRATIVO', 'Valencia'),
    ('80000004D', 'Tomás Herrera Reyes',    'C/ Betis 44',         'ADMINISTRATIVO', 'Sevilla'),
    ('80000005E', 'Maite Urkijo Lasa',      'C/ Ercilla 22',       'ADMINISTRATIVO', 'Bilbao'),
    ('90000001F', 'Dr. Alberto Ríos Pena',  'C/ Velázquez 70',     'SANITARIO',      'Madrid'),
    ('90000002G', 'Dra. Mireia Camps Font', 'C/ Muntaner 210',     'SANITARIO',      'Barcelona'),
    ('90000003H', 'Enf. Sara Vidal Torres', 'Av. Aragón 35',       'SANITARIO',      'Valencia'),
    ('90000004J', 'Dr. Javier Luna Marín',  'Av. Eduardo Dato 12', 'SANITARIO',      'Sevilla'),
    ('90000005K', 'Enf. Ane Goikoetxea',    'C/ Autonomía 18',     'SANITARIO',      'Bilbao');

-- 5. Voluntarios administrativos (5 registros)
INSERT INTO voluntario_administrativo (dni, area_administrativa) VALUES
    ('80000001A', 'Contabilidad y Cuotas'),
    ('80000002B', 'Logística Internacional'),
    ('80000003C', 'Captación de Socios'),
    ('80000004D', 'Aduanas y Permisos'),
    ('80000005E', 'Coordinación de Voluntariado');

-- 6. Voluntarios sanitarios (5 registros)
INSERT INTO voluntario_sanitario (dni, profesion, disponible, num_trabajos) VALUES
    ('90000001F', 'Médico',      TRUE,  7),
    ('90000002G', 'Pediatra',    TRUE,  5),
    ('90000003H', 'ATS',         TRUE,  9),
    ('90000004J', 'Cirujano',    FALSE, 11),
    ('90000005K', 'ATS',         TRUE,  4);

-- 7. Envíos (15 registros: 5 humanitarios, 5 alimentos, 5 medicamentos)
INSERT INTO envio (codigo, destino, fecha_salida, tipo_envio) VALUES
    ('ENV-H01', 'Campo Zaatari, Jordania',     '2025-01-12', 'HUMANITARIO'),
    ('ENV-H02', 'Campo Dadaab, Kenia',         '2025-01-25', 'HUMANITARIO'),
    ('ENV-H03', 'Campo Cox Bazar, Bangladesh', '2025-02-04', 'HUMANITARIO'),
    ('ENV-H04', 'Campo Kakuma, Kenia',         '2025-02-18', 'HUMANITARIO'),
    ('ENV-H05', 'Campo Tinduf, Argelia',       '2025-03-02', 'HUMANITARIO'),
    ('ENV-A01', 'Campo Zaatari, Jordania',     '2025-01-14', 'ALIMENTOS'),
    ('ENV-A02', 'Campo Dadaab, Kenia',         '2025-01-28', 'ALIMENTOS'),
    ('ENV-A03', 'Campo Cox Bazar, Bangladesh', '2025-02-06', 'ALIMENTOS'),
    ('ENV-A04', 'Campo Kakuma, Kenia',         '2025-02-20', 'ALIMENTOS'),
    ('ENV-A05', 'Campo Tinduf, Argelia',       '2025-03-05', 'ALIMENTOS'),
    ('ENV-M01', 'Campo Zaatari, Jordania',     '2025-01-16', 'MEDICAMENTOS'),
    ('ENV-M02', 'Campo Dadaab, Kenia',         '2025-01-30', 'MEDICAMENTOS'),
    ('ENV-M03', 'Campo Cox Bazar, Bangladesh', '2025-02-09', 'MEDICAMENTOS'),
    ('ENV-M04', 'Campo Kakuma, Kenia',         '2025-02-22', 'MEDICAMENTOS'),
    ('ENV-M05', 'Campo Tinduf, Argelia',       '2025-03-08', 'MEDICAMENTOS');

-- 8. Sedes organizadoras por envío (18 registros)
INSERT INTO sede_envio (ciudad_sede, codigo_envio) VALUES
    ('Madrid',    'ENV-H01'), ('Barcelona', 'ENV-H01'),
    ('Valencia',  'ENV-H02'), ('Sevilla',   'ENV-H03'),
    ('Bilbao',    'ENV-H04'), ('Madrid',    'ENV-H05'),
    ('Madrid',    'ENV-A01'), ('Valencia',  'ENV-A01'),
    ('Barcelona', 'ENV-A02'), ('Sevilla',   'ENV-A03'),
    ('Bilbao',    'ENV-A04'), ('Madrid',    'ENV-A05'),
    ('Madrid',    'ENV-M01'), ('Barcelona', 'ENV-M02'),
    ('Valencia',  'ENV-M03'), ('Sevilla',   'ENV-M04'),
    ('Bilbao',    'ENV-M05'), ('Barcelona', 'ENV-M05');

-- 9. Subtipo envío humanitario (5 registros)
INSERT INTO envio_humanitario (codigo_envio) VALUES
    ('ENV-H01'), ('ENV-H02'), ('ENV-H03'), ('ENV-H04'), ('ENV-H05');

-- 10. Subtipo envío de alimentos (5 registros)
INSERT INTO envio_alimentos (codigo_envio) VALUES
    ('ENV-A01'), ('ENV-A02'), ('ENV-A03'), ('ENV-A04'), ('ENV-A05');

-- 11. Subtipo envío de medicamentos (5 registros)
INSERT INTO envio_medicamentos (codigo_envio) VALUES
    ('ENV-M01'), ('ENV-M02'), ('ENV-M03'), ('ENV-M04'), ('ENV-M05');

-- 12. Equipos por profesión en envíos humanitarios (8 registros)
INSERT INTO envio_humanitario_equipo (codigo_envio, profesion, cantidad) VALUES
    ('ENV-H01', 'Médico',   10),
    ('ENV-H01', 'ATS',      20),
    ('ENV-H02', 'Pediatra',  6),
    ('ENV-H02', 'ATS',      12),
    ('ENV-H03', 'Cirujano',  4),
    ('ENV-H03', 'ATS',      15),
    ('ENV-H04', 'Médico',    8),
    ('ENV-H05', 'ATS',      10);

-- 13. Voluntarios sanitarios asignados a envíos (8 registros)
INSERT INTO envio_humanitario_voluntario (codigo_envio, dni_sanitario) VALUES
    ('ENV-H01', '90000001F'),
    ('ENV-H01', '90000003H'),
    ('ENV-H02', '90000002G'),
    ('ENV-H02', '90000005K'),
    ('ENV-H03', '90000004J'),
    ('ENV-H03', '90000003H'),
    ('ENV-H04', '90000001F'),
    ('ENV-H05', '90000005K');

-- 14. Detalle de alimentos enviados (8 registros)
INSERT INTO detalle_envio_alimento (codigo_envio, alimento, toneladas) VALUES
    ('ENV-A01', 'Arroz',          12.50),
    ('ENV-A01', 'Lentejas',        8.00),
    ('ENV-A02', 'Harina de maíz', 15.00),
    ('ENV-A02', 'Aceite vegetal',  4.50),
    ('ENV-A03', 'Arroz',          20.00),
    ('ENV-A04', 'Leche en polvo',  6.20),
    ('ENV-A05', 'Garbanzos',       9.40),
    ('ENV-A05', 'Azúcar',          3.80);

-- 15. Detalle de medicamentos enviados (8 registros)
INSERT INTO detalle_envio_medicamento (codigo_envio, medicina, unidades) VALUES
    ('ENV-M01', 'Amoxicilina 500mg',     5000),
    ('ENV-M01', 'Paracetamol 1g',        8000),
    ('ENV-M02', 'Suero rehidratación',  12000),
    ('ENV-M02', 'Vacuna sarampión',      4500),
    ('ENV-M03', 'Ibuprofeno 600mg',      6000),
    ('ENV-M04', 'Antipalúdicos',         7500),
    ('ENV-M05', 'Insulina rápida',       2500),
    ('ENV-M05', 'Material de sutura',    3000);

-- ============================================================================
-- CONSULTAS DE VERIFICACIÓN
-- ============================================================================

-- q1 (Filtro condicional): Voluntarios sanitarios disponibles con al menos 5 trabajos realizados
SELECT dni, profesion, disponible, num_trabajos
FROM voluntario_sanitario
WHERE disponible = TRUE
  AND num_trabajos >= 5
ORDER BY num_trabajos DESC;

-- q2 (Filtro condicional): Envíos de alimentos o medicamentos programados desde febrero de 2025
SELECT codigo, destino, fecha_salida, tipo_envio
FROM envio
WHERE tipo_envio IN ('ALIMENTOS', 'MEDICAMENTOS')
  AND fecha_salida >= '2025-02-01'
ORDER BY fecha_salida ASC;

-- q3 (JOIN): Voluntarios sanitarios asignados a cada envío humanitario con su sede de inscripción
SELECT e.codigo, e.destino, e.fecha_salida, v.nombre AS voluntario, vs.profesion, v.ciudad_sede
FROM envio e
INNER JOIN envio_humanitario_voluntario ehv ON ehv.codigo_envio = e.codigo
INNER JOIN voluntario_sanitario vs ON vs.dni = ehv.dni_sanitario
INNER JOIN voluntario v ON v.dni = vs.dni
ORDER BY e.fecha_salida, v.nombre;

-- q4 (LEFT JOIN): Socios con el importe anual de su cuota y el director de su sede
SELECT s.dni, s.nombre AS socio, s.tipo_cuota, tc.importe_anual, s.ciudad_sede, sd.director
FROM socio s
INNER JOIN tipo_cuota tc ON tc.tipo = s.tipo_cuota
LEFT JOIN sede sd ON sd.ciudad = s.ciudad_sede
ORDER BY tc.importe_anual DESC, s.nombre;

-- q5 (Agregación GROUP BY / HAVING): Recaudación anual por sede con más de 1 socio
SELECT s.ciudad_sede,
       COUNT(s.dni) AS total_socios,
       SUM(tc.importe_anual) AS recaudacion_anual,
       ROUND(AVG(tc.importe_anual), 2) AS cuota_media
FROM socio s
INNER JOIN tipo_cuota tc ON tc.tipo = s.tipo_cuota
GROUP BY s.ciudad_sede
HAVING COUNT(s.dni) > 1
ORDER BY recaudacion_anual DESC;
