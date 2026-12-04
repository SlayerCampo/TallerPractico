SET search_path TO ej01_abogados;

-- =============================================================================
-- Inserción de datos de prueba (mínimo 5 registros por tabla)
-- =============================================================================

INSERT INTO cliente (dni, nombre, apellidos, direccion, telefono, email) VALUES
('12345678A', 'Carlos',   'Mendoza Ruiz',      'Calle Mayor 14, Madrid',       '600112233', 'carlos.mendoza@correo.es'),
('23456789B', 'Lucía',    'Fernández Gil',     'Av. Constitución 8, Sevilla',  '611223344', 'lucia.fernandez@correo.es'),
('34567890C', 'Javier',   'Ortega Navarro',    'Calle Colón 45, Valencia',     '622334455', 'javier.ortega@correo.es'),
('45678901D', 'Elena',    'Serrano Castro',    'Paseo de Gracia 22, Barcelona','633445566', 'elena.serrano@correo.es'),
('56789012E', 'Miguel',   'Torres Morales',    'Calle Uría 10, Oviedo',        '644556677', 'miguel.torres@correo.es'),
('67890123F', 'Patricia', 'Vega Domínguez',    'Gran Vía 33, Bilbao',          '655667788', 'patricia.vega@correo.es');

INSERT INTO procurador (dni, nombre, apellidos, direccion, telefono, num_colegiado) VALUES
('71001122G', 'Andrés',   'Beltrán Soto',      'Calle Goya 19, Madrid',        '660101010', 'COL-MAD-1042'),
('72002233H', 'Sofía',    'Herrera Blasco',    'Calle Sierpes 5, Sevilla',     '660202020', 'COL-SEV-2085'),
('73003344J', 'Roberto',  'Gallego Pardo',     'Calle Xàtiva 12, Valencia',    '660303030', 'COL-VAL-3110'),
('74004455K', 'Beatriz',  'Ibarra Lozano',     'Rambla Catalunya 60, Barcelona','660404040', 'COL-BCN-4290'),
('75005566L', 'Fernando', 'Cano Esteban',      'Calle Larios 3, Málaga',       '660505050', 'COL-MAL-5018');

INSERT INTO asunto (num_expediente, fecha_inicio, fecha_fin, estado, descripcion, dni_cliente) VALUES
('EXP-2025-001', '2025-01-15', NULL,         'En trámite', 'Reclamación de cantidad por incumplimiento contractual', '12345678A'),
('EXP-2025-002', '2025-02-10', '2025-06-20', 'Archivado',  'Liquidación de sociedad ganancial de mutuo acuerdo',     '23456789B'),
('EXP-2025-003', '2025-03-05', NULL,         'En trámite', 'Recurso contencioso-administrativo por sanción urbana',  '12345678A'),
('EXP-2025-004', '2025-04-12', '2025-09-30', 'Archivado',  'Desahucio por impago de rentas en local comercial',      '34567890C'),
('EXP-2025-005', '2025-05-18', NULL,         'Pendiente',  'Impugnación de despido disciplinario improcedente',      '45678901D'),
('EXP-2025-006', '2025-06-01', NULL,         'En trámite', 'Defensa en procedimiento de propiedad intelectual',      '56789012E'),
('EXP-2025-007', '2025-07-22', '2025-11-10', 'Archivado',  'Asesoría y cierre de expediente sucesorio familiar',     '67890123F');

INSERT INTO asunto_procurador (num_expediente, dni_procurador, fecha_asignacion) VALUES
('EXP-2025-001', '71001122G', '2025-01-16'),
('EXP-2025-001', '72002233H', '2025-02-01'),
('EXP-2025-002', '72002233H', '2025-02-11'),
('EXP-2025-003', '71001122G', '2025-03-06'),
('EXP-2025-003', '73003344J', '2025-03-10'),
('EXP-2025-004', '73003344J', '2025-04-13'),
('EXP-2025-006', '74004455K', '2025-06-02'),
('EXP-2025-006', '75005566L', '2025-06-15');

-- =============================================================================
-- Consultas de verificación
-- =============================================================================

-- q1: Asuntos actualmente en trámite iniciados desde febrero de 2025
SELECT num_expediente, fecha_inicio, estado, descripcion
FROM asunto
WHERE estado = 'En trámite' AND fecha_inicio >= '2025-01-01'
ORDER BY fecha_inicio ASC;

-- q2: Asuntos archivados que cuentan con fecha de finalización registrada
SELECT num_expediente, fecha_inicio, fecha_fin, (fecha_fin - fecha_inicio) AS duracion_dias
FROM asunto
WHERE estado = 'Archivado' AND fecha_fin IS NOT NULL
ORDER BY duracion_dias DESC;

-- q3: Listado de todos los asuntos con los datos de su cliente titular
SELECT a.num_expediente, a.estado, a.fecha_inicio, c.dni, c.nombre || ' ' || c.apellidos AS cliente
FROM asunto a
INNER JOIN cliente c ON a.dni_cliente = c.dni
ORDER BY a.num_expediente;

-- q4: Todos los asuntos y los procuradores asignados (incluye asuntos sin procurador)
SELECT a.num_expediente, a.estado,
       COALESCE(p.nombre || ' ' || p.apellidos, 'Sin procurador asignado') AS procurador,
       ap.fecha_asignacion
FROM asunto a
LEFT JOIN asunto_procurador ap ON a.num_expediente = ap.num_expediente
LEFT JOIN procurador p ON ap.dni_procurador = p.dni
ORDER BY a.num_expediente, procurador;

-- q5: Procuradores que llevan 2 o más asuntos asignados
SELECT p.dni, p.nombre || ' ' || p.apellidos AS procurador, p.num_colegiado,
       COUNT(ap.num_expediente) AS total_asuntos
FROM procurador p
INNER JOIN asunto_procurador ap ON p.dni = ap.dni_procurador
GROUP BY p.dni, p.nombre, p.apellidos, p.num_colegiado
HAVING COUNT(ap.num_expediente) >= 2
ORDER BY total_asuntos DESC;
