-- ============================================================================
-- Ejercicio 14: OCIT - Contratos de Investigación - Datos y Consultas
-- ============================================================================

SET search_path TO ej14_ocit_contratos;

-- 1. Unidades de gestión (5 registros)
INSERT INTO unidad_gestion (nombre, responsable, telefono) VALUES
    ('UG Ciencias y Tecnología',   'Ana Belén Castro',    '964728101'),
    ('UG Ciencias Jurídicas',      'Marcos Vidal Soler',  '964728102'),
    ('UG Ciencias Humanas',        'Lucía Ferrer Sanz',   '964728103'),
    ('UG Ciencias de la Salud',    'David Llorens Gil',   '964728104'),
    ('UG Transferencia e I+D',     'Marta Navarro Ruiz',  '964728105');

-- 2. Departamentos (6 registros)
INSERT INTO departamento (nombre, unidad_gestion) VALUES
    ('Lenguajes y Sistemas Informáticos',    'UG Ciencias y Tecnología'),
    ('Ingeniería y Ciencia de Computadores', 'UG Ciencias y Tecnología'),
    ('Química Inorgánica y Orgánica',        'UG Ciencias y Tecnología'),
    ('Derecho Público',                      'UG Ciencias Jurídicas'),
    ('Psicología Básica y Clínica',          'UG Ciencias de la Salud'),
    ('Educación y Didáctica',                'UG Ciencias Humanas');

-- 3. Grupos de investigación (6 registros)
INSERT INTO grupo_investigacion (nombre, departamento) VALUES
    ('GI Bases de Datos Temporales',      'Lenguajes y Sistemas Informáticos'),
    ('GI Robótica e Inteligencia',        'Ingeniería y Ciencia de Computadores'),
    ('GI Materiales Cerámicos Avanzados', 'Química Inorgánica y Orgánica'),
    ('GI Derecho Administrativo Digital', 'Derecho Público'),
    ('GI Neuropsicología Aplicada',       'Psicología Básica y Clínica'),
    ('GI Innovación Educativa TIC',       'Educación y Didáctica');

-- 4. Organismos públicos (5 registros)
INSERT INTO organismo (nombre, direccion, poblacion, cp, telefono) VALUES
    ('Ministerio de Ciencia e Innovación', 'Pº de la Castellana 162', 'Madrid',    '28046', '916037000'),
    ('Generalitat Valenciana',             'Av. Campanar 32',         'Valencia',  '46015', '961970000'),
    ('Comisión Europea Horizonte',         'Rue de la Loi 200',       'Bruselas',  '1049',  '3222991111'),
    ('Diputación de Castellón',            'Plaza Las Aulas 7',       'Castellón', '12001', '964359600'),
    ('Instituto Valenciano de Competitividad', 'C/ Democràcia 77',    'Valencia',  '46018', '961209600');

-- 5. Convocatorias (5 registros)
INSERT INTO convocatoria (numero, programa, fecha, f_lim, web, boe_dogv, f_resol, organismo) VALUES
    ('CONV-2024-01', 'Plan Nacional I+D+i',      '2024-01-15', '2024-03-01', 'https://ciencia.gob.es/conv2401', 'BOE-2024-014', '2024-06-10', 'Ministerio de Ciencia e Innovación'),
    ('CONV-2024-02', 'Prometeo Excelencia',      '2024-02-01', '2024-03-20', 'https://gva.es/prometeo2024',     'DOGV-2024-031', '2024-07-05', 'Generalitat Valenciana'),
    ('CONV-2024-03', 'Horizon Europe Digital',   '2024-01-20', '2024-04-15', 'https://ec.europa.eu/horizon24',  'DOUE-2024-009', '2024-08-01', 'Comisión Europea Horizonte'),
    ('CONV-2024-04', 'Fomento Local Innovación', '2024-03-01', '2024-04-30', 'https://dipcas.es/innov2024',     'BOP-2024-042', '2024-06-25', 'Diputación de Castellón'),
    ('CONV-2024-05', 'IVACE Transferencia',      '2024-04-05', '2024-05-25', 'https://ivace.es/trans2024',      'DOGV-2024-088', '2024-09-10', 'Instituto Valenciano de Competitividad');

-- 6. Solicitudes (6 registros: 4 aprobadas, 2 no aprobadas)
INSERT INTO solicitud (titulo, f_present, f_ini, f_fin, duracion_meses, importe, num_reg, num_conv, prog_conv, aprobada, grupo_inv) VALUES
    ('Consultas Espacio-Temporales en Big Data', '2024-02-20', '2024-09-01', '2027-08-31', 36, 185000.00, 'REG-2024-00101', 'CONV-2024-01', 'Plan Nacional I+D+i',      TRUE,  'GI Bases de Datos Temporales'),
    ('Robots Colaborativos en Entornos Agrarios','2024-03-10', '2024-10-01', '2026-09-30', 24, 240000.00, 'REG-2024-00145', 'CONV-2024-02', 'Prometeo Excelencia',      TRUE,  'GI Robótica e Inteligencia'),
    ('Esmaltes Cerámicos de Baja Emisión CO2',   '2024-04-10', '2024-11-01', '2027-10-31', 36, 420000.00, 'REG-2024-00203', 'CONV-2024-03', 'Horizon Europe Digital',   TRUE,  'GI Materiales Cerámicos Avanzados'),
    ('Administración Electrónica Transparente',  '2024-04-20', '2024-09-15', '2025-09-14', 12,  45000.00, 'REG-2024-00267', 'CONV-2024-04', 'Fomento Local Innovación', TRUE,  'GI Derecho Administrativo Digital'),
    ('Plataforma Adaptativa de Aprendizaje',     '2024-05-15', '2024-10-01', '2026-03-31', 18,  78000.00, 'REG-2024-00312', 'CONV-2024-05', 'IVACE Transferencia',      FALSE, 'GI Innovación Educativa TIC'),
    ('Evaluación Cognitiva en Realidad Virtual', '2024-02-25', '2024-09-01', '2026-08-31', 24, 130000.00, 'REG-2024-00118', 'CONV-2024-01', 'Plan Nacional I+D+i',      FALSE, 'GI Neuropsicología Aplicada');

-- 7. Empresas (5 registros)
INSERT INTO empresa (nif, nombre, tipo_empresa, sector, direccion, telefono, poblacion, cp, persona_responsable) VALUES
    ('A12001122', 'Cerámicas del Mediterráneo SA', 'SA', 'Cerámica Industrial', 'Ctra. Alcora km 12',   '964320100', 'Alcora',    '12110', 'Roberto Sales Pardo'),
    ('B12003344', 'AgroBotics Levante SL',         'SL', 'Robótica Agrícola',   'Pol. Ind. Sur, N 4',  '964521200', 'Vila-real', '12540', 'Clara Miralles Vives'),
    ('B46005566', 'DataStream Analytics SL',       'SL', 'Software y Datos',    'Av. Cortes Val. 58',  '963409800', 'Valencia',  '46015', 'Sergio Llopis Cano'),
    ('G12007788', 'Fundación Salud Mental CV',     'Fundación', 'Sanidad',      'C/ Enmedio 34',       '964228900', 'Castellón', '12001', 'Beatriz Ramos Alba'),
    ('F12009900', 'Cooperativa Citrícola Plana',   'Cooperativa', 'Agroalimentación', 'Camino Real 8', '964510300', 'Burriana',  '12530', 'Vicente Prats Moliner');

-- 8. Contratos (8 registros: 4 proyectos públicos aprobados + 4 contratos con empresas)
INSERT INTO contrato (codigo, titulo, f_ini, f_fin, importe, tipo_iva, grupo_inv, tipo_contrato, titulo_solicitud, nif_empresa) VALUES
    ('OCIT-2024-001', 'Consultas Espacio-Temporales en Big Data',  '2024-09-01', '2027-08-31', 185000.00,  0.00, 'GI Bases de Datos Temporales',      'PROYECTO_PUBLICO', 'Consultas Espacio-Temporales en Big Data',  NULL),
    ('OCIT-2024-002', 'Robots Colaborativos en Entornos Agrarios', '2024-10-01', '2026-09-30', 240000.00,  0.00, 'GI Robótica e Inteligencia',        'PROYECTO_PUBLICO', 'Robots Colaborativos en Entornos Agrarios', NULL),
    ('OCIT-2024-003', 'Esmaltes Cerámicos de Baja Emisión CO2',    '2024-11-01', '2027-10-31', 420000.00,  0.00, 'GI Materiales Cerámicos Avanzados', 'PROYECTO_PUBLICO', 'Esmaltes Cerámicos de Baja Emisión CO2',    NULL),
    ('OCIT-2024-004', 'Administración Electrónica Transparente',   '2024-09-15', '2025-09-14',  45000.00,  0.00, 'GI Derecho Administrativo Digital', 'PROYECTO_PUBLICO', 'Administración Electrónica Transparente',   NULL),
    ('OCIT-2024-005', 'Optimización de Hornos Cerámicos',          '2024-06-01', '2025-05-31',  65000.00, 21.00, 'GI Materiales Cerámicos Avanzados', 'CONTRATO_EMPRESA', NULL, 'A12001122'),
    ('OCIT-2024-006', 'Visión Artificial para Recolección',        '2024-07-01', '2025-12-31',  92000.00, 21.00, 'GI Robótica e Inteligencia',        'CONTRATO_EMPRESA', NULL, 'B12003344'),
    ('OCIT-2024-007', 'Motor de Indexación en Tiempo Real',        '2024-09-01', '2025-08-31',  54000.00, 21.00, 'GI Bases de Datos Temporales',      'CONTRATO_EMPRESA', NULL, 'B46005566'),
    ('OCIT-2024-008', 'Protocolo Digital de Evaluación Clínica',   '2024-10-01', '2025-09-30',  38000.00, 10.00, 'GI Neuropsicología Aplicada',       'CONTRATO_EMPRESA', NULL, 'G12007788');

-- ============================================================================
-- CONSULTAS DE VERIFICACIÓN
-- ============================================================================

-- q1 (Filtro condicional): Solicitudes aprobadas con importe superior a 100.000 EUR
SELECT titulo, grupo_inv, importe, duracion_meses, f_present
FROM solicitud
WHERE aprobada = TRUE
  AND importe > 100000.00
ORDER BY importe DESC;

-- q2 (Filtro condicional): Contratos con empresas sujetos a IVA del 21%
SELECT codigo, titulo, grupo_inv, importe, tipo_iva
FROM contrato
WHERE tipo_contrato = 'CONTRATO_EMPRESA'
  AND tipo_iva = 21.00
ORDER BY importe DESC;

-- q3 (JOIN): Contratos con su grupo, departamento, unidad de gestión y financiador (organismo o empresa)
SELECT ct.codigo,
       ct.titulo,
       ct.tipo_contrato,
       g.nombre AS grupo,
       d.nombre AS departamento,
       d.unidad_gestion,
       COALESCE(e.nombre, conv.organismo) AS entidad_financiadora,
       ct.importe
FROM contrato ct
INNER JOIN grupo_investigacion g ON g.nombre = ct.grupo_inv
INNER JOIN departamento d ON d.nombre = g.departamento
LEFT JOIN empresa e ON e.nif = ct.nif_empresa
LEFT JOIN solicitud s ON s.titulo = ct.titulo_solicitud
LEFT JOIN convocatoria conv ON conv.numero = s.num_conv AND conv.programa = s.prog_conv
ORDER BY ct.codigo;

-- q4 (LEFT JOIN): Convocatorias y solicitudes presentadas a cada una
SELECT c.numero, c.programa, c.organismo, s.titulo AS solicitud, s.aprobada, s.importe
FROM convocatoria c
LEFT JOIN solicitud s ON s.num_conv = c.numero AND s.prog_conv = c.programa
ORDER BY c.fecha, s.titulo;

-- q5 (Agregación GROUP BY / HAVING): Financiación total gestionada por unidad de gestión con más de 1 contrato
SELECT d.unidad_gestion,
       COUNT(ct.codigo) AS total_contratos,
       SUM(ct.importe) AS importe_total,
       ROUND(AVG(ct.importe), 2) AS importe_medio
FROM contrato ct
INNER JOIN grupo_investigacion g ON g.nombre = ct.grupo_inv
INNER JOIN departamento d ON d.nombre = g.departamento
GROUP BY d.unidad_gestion
HAVING COUNT(ct.codigo) > 1
ORDER BY importe_total DESC;
