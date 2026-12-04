SET search_path TO ej06_universidad;

-- 1. Departamentos (5 registros)
INSERT INTO departamento (id_departamento, nombre) VALUES
(1, 'Ingeniería y Ciencia de los Computadores'),
(2, 'Lenguajes y Sistemas Informáticos'),
(3, 'Matemáticas'),
(4, 'Física Aplicada'),
(5, 'Ingeniería de Sistemas Industriales y Diseño');

-- 2. Áreas de conocimiento (5 registros)
INSERT INTO area_conocimiento (id_area, nombre, id_departamento) VALUES
(1, 'Ciencia de la Computación e Inteligencia Artificial', 1),
(2, 'Lenguajes y Sistemas Informáticos',                   2),
(3, 'Arquitectura y Tecnología de Computadores',           1),
(4, 'Matemática Aplicada',                                 3),
(5, 'Física Aplicada',                                     4);

-- 3. Titulaciones (5 registros)
INSERT INTO titulacion (id_titulacion, nombre) VALUES
(1, 'Ing. Técnica Informática Gestión'),
(2, 'Ing. Informática'),
(3, 'Ing. Técnica Informática Sistemas'),
(4, 'Ing. Industrial'),
(5, 'Matemática Computacional');

-- 4. Profesores (5 registros)
INSERT INTO profesor (id_profesor, nombre, despacho, id_area) VALUES
(1, 'Luis Gil Pérez',              'TI1104', 1),
(2, 'Amparo Fernández Vidal',      'TI1108', 1),
(3, 'José Antonio López García',   'TI1292', 2),
(4, 'Marta Soler Castelló',        'TD1305', 3),
(5, 'Enrique Beltrán Mora',        'TC1021', 4);

-- 5. Horarios de consulta de profesores (6 registros)
INSERT INTO consulta_profesor (id_consulta, id_profesor, dia_semana, hora_inicio, hora_fin) VALUES
(1, 3, 'Lunes',     '09:00:00', '11:00:00'),
(2, 3, 'Lunes',     '18:00:00', '20:00:00'),
(3, 3, 'Jueves',    '12:00:00', '14:00:00'),
(4, 1, 'Martes',    '10:00:00', '12:00:00'),
(5, 2, 'Miércoles', '16:00:00', '18:00:00'),
(6, 4, 'Viernes',   '09:30:00', '11:30:00');

-- 6. Asignaturas (8 registros, basados en los informes oficiales del enunciado)
INSERT INTO asignatura (
    codigo, nombre, tipo, curso, duracion,
    creditos_teo, creditos_prac, grupos_teo, grupos_prac,
    lib_conf, lim_adm, id_area, id_titulacion
) VALUES
('F38', 'Robótica',                    'Optativa',    3, 'Primer Semestre',  2.5, 2.5, 1, 1, TRUE,  NULL, 1, 1),
('E31', 'Robótica',                    'Optativa',    4, 'Primer Semestre',  3.0, 2.0, 1, 1, TRUE,  45,   1, 2),
('F11', 'Física',                      'Troncal',     1, 'Anual',            4.5, 1.5, 2, 4, FALSE, NULL, 5, 1),
('F51', 'Ampliación de Matemáticas',   'Obligatoria', 2, 'Primer Semestre',  4.0, 2.0, 2, 3, FALSE, NULL, 4, 1),
('F50', 'Tecnología de Ordenadores',   'Troncal',     1, 'Segundo Semestre', 3.0, 3.0, 2, 4, FALSE, NULL, 3, 1),
('F02', 'Algorítmica',                 'Troncal',     1, 'Anual',            4.5, 4.5, 2, 4, FALSE, NULL, 2, 1),
('E06', 'Lenguajes de Programación I', 'Troncal',     1, 'Primer Semestre',  3.0, 3.0, 2, 4, TRUE,  NULL, 2, 2),
('F20', 'Entornos de Usuario',         'Optativa',    3, 'Segundo Semestre', 2.5, 2.5, 1, 2, TRUE,  60,   2, 1);

-- 7. Docencia curso 2000/01 (8 registros)
INSERT INTO docencia (id_profesor, codigo_asignatura, curso_academico) VALUES
(1, 'F38', '2000/01'),
(2, 'F38', '2000/01'),
(1, 'E31', '2000/01'),
(3, 'E06', '2000/01'),
(3, 'F20', '2000/01'),
(3, 'F02', '2000/01'),
(4, 'F50', '2000/01'),
(5, 'F51', '2000/01');

-- 8. Libre configuración por titulación (5 registros)
INSERT INTO asignatura_libre_config (codigo_asignatura, id_titulacion) VALUES
('F38', 1),
('F38', 3),
('E31', 2),
('E31', 4),
('F20', 1);

-- 9. Asignaturas incompatibles (5 registros)
INSERT INTO asignatura_incompatible (codigo_asignatura, codigo_incompatible) VALUES
('F38', 'F11'),
('F38', 'F51'),
('F38', 'F50'),
('F38', 'F02'),
('F20', 'F02');

-- 10. Asignaturas equivalentes (5 registros)
INSERT INTO asignatura_equivalente (codigo_asignatura, codigo_equivalente) VALUES
('F38', 'E31'),
('E31', 'F38'),
('F02', 'E06'),
('E06', 'F02'),
('F20', 'E31');

-- ============================================================
-- CONSULTAS DE VERIFICACIÓN
-- ============================================================

-- q1: Filtro condicional - Asignaturas optativas o de libre configuración con al menos 5 créditos totales
SELECT codigo, nombre, tipo, curso, duracion,
       (creditos_teo + creditos_prac) AS creditos_totales
FROM asignatura
WHERE (tipo = 'Optativa' OR lib_conf = TRUE)
  AND (creditos_teo + creditos_prac) >= 5.0
ORDER BY curso ASC, nombre ASC;

-- q2: Filtro condicional - Horarios de consulta de profesores los lunes o jueves
SELECT id_consulta, id_profesor, dia_semana, hora_inicio, hora_fin
FROM consulta_profesor
WHERE dia_semana IN ('Lunes', 'Jueves')
ORDER BY dia_semana, hora_inicio;

-- q3: INNER JOIN - Informe completo de asignatura con departamento, área, titulación y profesores
SELECT a.codigo, a.nombre AS asignatura, t.nombre AS titulacion,
       ar.nombre AS area, d.nombre AS departamento,
       p.nombre AS profesor, doc.curso_academico
FROM asignatura a
INNER JOIN titulacion t ON t.id_titulacion = a.id_titulacion
INNER JOIN area_conocimiento ar ON ar.id_area = a.id_area
INNER JOIN departamento d ON d.id_departamento = ar.id_departamento
INNER JOIN docencia doc ON doc.codigo_asignatura = a.codigo
INNER JOIN profesor p ON p.id_profesor = doc.id_profesor
ORDER BY a.codigo, p.nombre;

-- q4: LEFT JOIN - Asignaturas y sus asignaturas incompatibles registradas
SELECT a.codigo, a.nombre AS asignatura,
       ai.codigo_incompatible, inc.nombre AS asignatura_incompatible
FROM asignatura a
LEFT JOIN asignatura_incompatible ai ON ai.codigo_asignatura = a.codigo
LEFT JOIN asignatura inc ON inc.codigo = ai.codigo_incompatible
ORDER BY a.codigo, ai.codigo_incompatible;

-- q5: Agregación - Áreas de conocimiento con al menos 2 asignaturas y total de créditos impartidos
SELECT ar.nombre AS area_conocimiento,
       COUNT(a.codigo) AS num_asignaturas,
       SUM(a.creditos_teo + a.creditos_prac) AS total_creditos,
       ROUND(AVG(a.creditos_teo + a.creditos_prac), 2) AS promedio_creditos
FROM area_conocimiento ar
INNER JOIN asignatura a ON a.id_area = ar.id_area
GROUP BY ar.id_area, ar.nombre
HAVING COUNT(a.codigo) >= 2
ORDER BY total_creditos DESC;
