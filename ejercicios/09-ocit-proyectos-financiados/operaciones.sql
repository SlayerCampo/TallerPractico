SET search_path TO ej09_ocit_proyectos;

INSERT INTO organismo (nombre, direccion, poblacion, codigo_postal, telefono) VALUES
('Ministerio de Ciencia e Innovacion', 'Paseo de la Castellana 162', 'Madrid', '28046', '915550101'),
('Generalitat Valenciana', 'Calle de la Democracia 77', 'Valencia', '46018', '963866000'),
('Diputacion de Castellon', 'Plaza de las Aulas 7', 'Castellon', '12001', '964359600'),
('Fundacion Bancaja', 'Plaza de Tetuan 23', 'Valencia', '46003', '963875500'),
('Comision Europea Horizon', 'Rue de la Loi 200', 'Bruselas', '1049', '3222991111');

INSERT INTO convocatoria (nombre_organismo, programa, numero, fecha_publicacion, fecha_limite, web, boe_dogv, fecha_resolucion) VALUES
('Ministerio de Ciencia e Innovacion', 'Plan Nacional I+D+i', 'PN-2024-01', '2024-01-15', '2024-03-15', 'https://ciencia.gob.es/pn2024', 'BOE-2024-112', '2024-06-20'),
('Generalitat Valenciana', 'Prometeo Excelencia', 'GV-2024-02', '2024-02-01', '2024-04-01', 'https://gva.es/prometeo2024', 'DOGV-2024-884', '2024-07-10'),
('Diputacion de Castellon', 'Ayudas Territorio Inteligente', 'DC-2024-05', '2024-03-10', '2024-05-10', 'https://dipcas.es/ayudas2024', 'DOGV-2024-910', '2024-08-05'),
('Fundacion Bancaja', 'Investigacion Aplicada UJI', 'FB-2024-03', '2024-04-05', '2024-06-05', 'https://fundacionbancaja.es/uji', 'DOGV-2024-955', '2024-09-01'),
('Comision Europea Horizon', 'Horizon Europe Digital', 'HE-2024-09', '2024-05-01', '2024-07-30', 'https://ec.europa.eu/horizon2024', 'BOE-2024-501', NULL);

INSERT INTO departamento (nombre) VALUES
('Lenguajes y Sistemas Informaticos'),
('Ingenieria y Ciencia de los Computadores'),
('Matematicas'),
('Quimica Inorganica y Organica'),
('Ingenieria de Sistemas Industriales');

INSERT INTO area (nombre, id_departamento) VALUES
('Bases de Datos y Sistemas de Informacion', 1),
('Ciencia de la Computacion e IA', 2),
('Matematica Aplicada', 3),
('Quimica Organica', 4),
('Ingenieria de Sistemas y Automatica', 5);

INSERT INTO grupo (nombre) VALUES
('Grupo Bases de Datos Temporales'),
('Grupo Robotica Inteligente'),
('Grupo Modelado Matematico'),
('Grupo Materiales Sostenibles'),
('Grupo Automatizacion Industrial');

INSERT INTO investigador (nombre, id_area, id_grupo) VALUES
('Maria Dolores Llido', 1, 1),
('Rafael Berlanga Llavori', 1, 1),
('Angel Pascual del Pobil', 2, 2),
('Elena Martinez Vicent', 3, 3),
('Carlos Navarro Gimeno', 4, 4),
('Laura Ferrer Soler', 5, 5),
('Javier Gomez Pardo', 2, 1);

UPDATE departamento SET id_director = 1 WHERE id_departamento = 1;
UPDATE departamento SET id_director = 3 WHERE id_departamento = 2;
UPDATE departamento SET id_director = 4 WHERE id_departamento = 3;
UPDATE departamento SET id_director = 5 WHERE id_departamento = 4;
UPDATE departamento SET id_director = 6 WHERE id_departamento = 5;

UPDATE grupo SET id_responsable = 1 WHERE id_grupo = 1;
UPDATE grupo SET id_responsable = 3 WHERE id_grupo = 2;
UPDATE grupo SET id_responsable = 4 WHERE id_grupo = 3;
UPDATE grupo SET id_responsable = 5 WHERE id_grupo = 4;
UPDATE grupo SET id_responsable = 6 WHERE id_grupo = 5;

INSERT INTO solicitud (titulo, id_convocatoria, id_investigador_principal, fecha_presentacion, aprobada, importe, fecha_inicio, fecha_fin, duracion_meses, num_registro) VALUES
('Integracion Semantica de Datos Biomedicos', 1, 1, '2024-02-20', TRUE, 145000.00, '2024-09-01', '2027-08-31', 36, 'REG-2024-00101'),
('Robots Colaborativos para Logistica Portuaria', 2, 3, '2024-03-18', TRUE, 220000.00, '2024-10-01', '2027-09-30', 36, 'REG-2024-00145'),
('Optimizacion Energetica en Redes Locales', 3, 4, '2024-04-22', FALSE, 68000.00, '2024-11-01', '2026-10-31', 24, 'REG-2024-00210'),
('Catalizadores Ecologicos para Industria Ceramica', 4, 5, '2024-05-15', TRUE, 95000.00, '2024-10-15', '2026-10-14', 24, 'REG-2024-00289'),
('Gemelos Digitales en Fabricacion Avanzada', 5, 6, '2024-07-10', NULL, 310000.00, '2025-01-01', '2027-12-31', 36, 'REG-2024-00350');

INSERT INTO participacion (id_solicitud, id_investigador, horas_semana) VALUES
(1, 1, 15.0),
(1, 2, 12.5),
(1, 7, 8.0),
(2, 3, 18.0),
(2, 7, 10.0),
(3, 4, 10.0),
(4, 5, 14.0),
(5, 6, 20.0),
(5, 2, 6.0);

-- q1: Solicitudes aprobadas con importe superior a 100000 ordenadas por importe descendente
SELECT titulo, num_registro, importe, duracion_meses
FROM solicitud
WHERE aprobada = TRUE AND importe > 100000
ORDER BY importe DESC;

-- q2: Convocatorias publicadas en el primer cuatrimestre de 2024 que ya cuentan con fecha de resolucion
SELECT programa, numero, nombre_organismo, fecha_publicacion, fecha_resolucion
FROM convocatoria
WHERE fecha_publicacion BETWEEN '2024-01-01' AND '2024-04-30'
  AND fecha_resolucion IS NOT NULL
ORDER BY fecha_publicacion ASC;

-- q3: Solicitudes junto con su convocatoria, organismo promotor e investigador principal
SELECT s.titulo, c.programa, c.nombre_organismo, i.nombre AS investigador_principal, s.importe
FROM solicitud s
INNER JOIN convocatoria c ON s.id_convocatoria = c.id_convocatoria
INNER JOIN investigador i ON s.id_investigador_principal = i.id_investigador
ORDER BY s.fecha_presentacion ASC;

-- q4: Investigadores con su area, departamento, grupo y proyectos en los que participan
SELECT i.nombre AS investigador, a.nombre AS area, d.nombre AS departamento, g.nombre AS grupo, p.horas_semana
FROM investigador i
INNER JOIN area a ON i.id_area = a.id_area
INNER JOIN departamento d ON a.id_departamento = d.id_departamento
INNER JOIN grupo g ON i.id_grupo = g.id_grupo
LEFT JOIN participacion p ON i.id_investigador = p.id_investigador
ORDER BY i.nombre ASC;

-- q5: Horas semanales totales y numero de participantes por solicitud con mas de un investigador
SELECT s.titulo, COUNT(p.id_investigador) AS num_investigadores, SUM(p.horas_semana) AS total_horas_semana
FROM solicitud s
INNER JOIN participacion p ON s.id_solicitud = p.id_solicitud
GROUP BY s.id_solicitud, s.titulo
HAVING COUNT(p.id_investigador) > 1
ORDER BY total_horas_semana DESC;
