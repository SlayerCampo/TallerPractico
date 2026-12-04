SET search_path TO ej08_bibliografia;

-- 1. Investigadores (6 registros)
INSERT INTO investigador (id_investigador, nombre, centro, correo_elec) VALUES
(1, 'Dra. Elena Martín Soler',     'Universitat Jaume I',        'emartin@uji.es'),
(2, 'Dr. Carlos Navarro Vidal',    'Universitat Jaume I',        'cnavarro@uji.es'),
(3, 'Dra. Lucía Herrera Gómez',    'Universidad de Valencia',    'lherrera@uv.es'),
(4, 'Dr. Javier Romero Paredes',   'Universitat Politècnica',    'jromero@upv.es'),
(5, 'Dra. Sofía Castillo Ríos',    'CSIC - IIIA Barcelona',      'scastillo@iiia.csic.es'),
(6, 'Dr. Andrés Molina Ferrando',  'Universidad de Granada',     NULL);

-- 2. Temas de investigación por investigador (10 registros)
INSERT INTO investigador_tema (id_investigador, tema) VALUES
(1, 'Bases de Datos Deductivas'),
(1, 'Modelado Conceptual'),
(2, 'Optimización de Consultas'),
(2, 'Almacenes de Datos'),
(3, 'Minería de Datos'),
(3, 'Aprendizaje Automático'),
(4, 'Sistemas Distribuidos'),
(5, 'Representación del Conocimiento'),
(5, 'Ontologías'),
(6, 'Recuperación de Información');

-- 3. Artículos científicos: 5 informes técnicos, 5 actas de congreso y 5 revistas (15 registros)
INSERT INTO articulo (id_articulo, titulo, correo_contacto, tiene_copia, localizacion, tipo_publicacion) VALUES
(1,  'Normalización automática de esquemas conceptuales',        'emartin@uji.es',         TRUE,  'Estantería Laboratorio A-02',     'INFORME_TECNICO'),
(2,  'Índices espaciales en motores relacionales abiertos',      'cnavarro@uji.es',        TRUE,  'Despacho Dr. Navarro - TI1204',   'INFORME_TECNICO'),
(3,  'Arquitectura de caché distribuida para consultas OLAP',    'jromero@upv.es',         FALSE, NULL,                              'INFORME_TECNICO'),
(4,  'Evaluación de heurísticas en árboles de decisión',         'lherrera@uv.es',         TRUE,  'Estantería Laboratorio B-05',     'INFORME_TECNICO'),
(5,  'Integración semántica de catálogos bibliográficos',        NULL,                     TRUE,  'Despacho Dra. Martín - TI1201',   'INFORME_TECNICO'),
(6,  'Detección de dependencias funcionales en grandes tablas',  'emartin@uji.es',         TRUE,  'Estantería Laboratorio A-11',     'CONGRESO'),
(7,  'Compresión adaptativa de bitmaps para data warehouses',    'cnavarro@uji.es',        TRUE,  'Despacho Dr. Navarro - TI1204',   'CONGRESO'),
(8,  'Clasificación incremental de flujos de texto científico',  'lherrera@uv.es',         FALSE, NULL,                              'CONGRESO'),
(9,  'Replicación tolerante a particiones en clústeres SQL',     'jromero@upv.es',         TRUE,  'Estantería Laboratorio C-01',     'CONGRESO'),
(10, 'Razonamiento ligero sobre ontologías universitarias',      'scastillo@iiia.csic.es', TRUE,  'Despacho Dra. Martín - TI1201',   'CONGRESO'),
(11, 'Diseño lógico relacional guiado por restricciones',        'emartin@uji.es',         TRUE,  'Estantería Laboratorio A-01',     'REVISTA'),
(12, 'Coste de joins multiatributo en memoria principal',        'cnavarro@uji.es',        TRUE,  'Despacho Dr. Navarro - TI1204',   'REVISTA'),
(13, 'Selección de características en datos desbalanceados',     'lherrera@uv.es',         TRUE,  'Estantería Laboratorio B-02',     'REVISTA'),
(14, 'Consistencia causal en bases de datos geo-replicadas',     'jromero@upv.es',         FALSE, NULL,                              'REVISTA'),
(15, 'Alineamiento automático de tesauros científicos',          'scastillo@iiia.csic.es', TRUE,  'Estantería Laboratorio A-09',     'REVISTA');

-- 4. Palabras clave de artículos (15 registros)
INSERT INTO articulo_palabra_clave (id_articulo, palabra_clave) VALUES
(1,  '3FN'),
(1,  'modelado conceptual'),
(2,  'índices R-Tree'),
(3,  'OLAP'),
(4,  'árboles de decisión'),
(5,  'metadatos'),
(6,  'dependencias funcionales'),
(7,  'data warehouse'),
(8,  'text mining'),
(9,  'replicación'),
(10, 'ontologías'),
(11, 'integridad referencial'),
(12, 'optimización de consultas'),
(13, 'minería de datos'),
(14, 'sistemas distribuidos'),
(15, 'tesauros');

-- 5. Colaboraciones / autorías (18 registros)
INSERT INTO colabora (id_articulo, id_investigador, orden_autor) VALUES
(1,  1, 1),
(1,  2, 2),
(2,  2, 1),
(3,  4, 1),
(4,  3, 1),
(5,  1, 1),
(5,  5, 2),
(6,  1, 1),
(7,  2, 1),
(8,  3, 1),
(9,  4, 1),
(10, 5, 1),
(11, 1, 1),
(11, 2, 2),
(12, 2, 1),
(13, 3, 1),
(14, 4, 1),
(15, 5, 1);

-- 6. Informes técnicos (5 registros)
INSERT INTO informe_tecnico (id_articulo, numero_informe, centro_publicacion, mes, anio) VALUES
(1, 'IT-UJI-2023-01', 'Universitat Jaume I',     3,  2023),
(2, 'IT-UJI-2023-08', 'Universitat Jaume I',     7,  2023),
(3, 'IT-UPV-2024-02', 'Universitat Politècnica', 2,  2024),
(4, 'IT-UV-2024-05',  'Universidad de Valencia', 5,  2024),
(5, 'IT-UJI-2024-11', 'Universitat Jaume I',     11, 2024);

-- 7. Catálogo de congresos (5 registros)
INSERT INTO congreso (id_congreso, nombre, tipo, frecuencia, anio_inicio) VALUES
(1, 'International Conference on Conceptual Modeling (ER)', 'Internacional', 'Anual',   1979),
(2, 'VLDB Conference',                                      'Internacional', 'Anual',   1975),
(3, 'Jornadas de Ingeniería del Software y Bases de Datos', 'Nacional',      'Anual',   1996),
(4, 'ACM SIGMOD International Conference',                  'Internacional', 'Anual',   1975),
(5, 'Conferencia de la Asociación Española de IA (CAEPIA)', 'Nacional',      'Bienal',  1985);

-- 8. Artículos publicados en actas de congreso (5 registros)
INSERT INTO articulo_congreso (id_articulo, id_congreso, edicion, ciudad, pais, fecha_inicio, fecha_fin) VALUES
(6,  1, '42nd Edition', 'Lisboa',    'Portugal', '2023-11-06', '2023-11-09'),
(7,  2, '49th Edition', 'Vancouver', 'Canadá',   '2023-08-28', '2023-09-01'),
(8,  3, 'XXVIII',       'Ciudad Real', NULL,     '2023-09-12', '2023-09-14'),
(9,  4, '2024 Edition', 'Santiago',  'Chile',    '2024-06-09', '2024-06-15'),
(10, 5, 'XX Edición',   'A Coruña',  NULL,       '2024-06-19', '2024-06-21');

-- 9. Catálogo de revistas científicas (5 registros)
INSERT INTO revista (id_revista, nombre, editor, anio_inicio, frecuencia) VALUES
(1, 'Data & Knowledge Engineering',          'Elsevier',         1985, 'Mensual'),
(2, 'ACM Transactions on Database Systems',  'ACM Press',        1976, 'Trimestral'),
(3, 'IEEE Transactions on Knowledge and DE', 'IEEE Computer',    1989, 'Mensual'),
(4, 'Information Systems',                   'Elsevier',         1975, 'Bimensual'),
(5, 'Journal of Web Semantics',              'Elsevier',         2003, 'Trimestral');

-- 10. Temas por revista científica (8 registros)
INSERT INTO revista_tema (id_revista, tema) VALUES
(1, 'Modelado Conceptual'),
(1, 'Bases de Datos'),
(2, 'Sistemas Gestores de Bases de Datos'),
(2, 'Optimización de Consultas'),
(3, 'Minería de Datos'),
(3, 'Ingeniería del Conocimiento'),
(4, 'Sistemas de Información'),
(5, 'Web Semántica y Ontologías');

-- 11. Artículos publicados en revistas científicas (5 registros)
INSERT INTO articulo_revista (id_articulo, id_revista, numero_revista, anio, pagina_primera, pagina_ultima) VALUES
(11, 1, '145', 2023, 512, 519),
(12, 2, '48-3', 2023, 101, 128),
(13, 3, '36-2', 2024, 240, 255),
(14, 4, '121',  2024, 15,  32),
(15, 5, '80',   2024, 44,  58);

-- ============================================================
-- CONSULTAS DE VERIFICACIÓN
-- ============================================================

-- q1: Filtro condicional - Artículos con copia física guardada en el laboratorio
SELECT id_articulo, titulo, tipo_publicacion, localizacion
FROM articulo
WHERE tiene_copia = TRUE
  AND localizacion LIKE 'Estantería Laboratorio%'
ORDER BY tipo_publicacion, titulo;

-- q2: Filtro condicional - Congresos internacionales celebrados anualmente desde antes de 1980
SELECT id_congreso, nombre, tipo, frecuencia, anio_inicio
FROM congreso
WHERE tipo = 'Internacional'
  AND anio_inicio < 1980
ORDER BY anio_inicio ASC;

-- q3: INNER JOIN - Artículos publicados en revistas científicas con detalles bibliográficos completos
SELECT a.titulo, r.nombre AS revista, r.editor,
       ar.numero_revista, ar.anio,
       ar.pagina_primera, ar.pagina_ultima,
       (ar.pagina_ultima - ar.pagina_primera + 1) AS num_paginas
FROM articulo a
INNER JOIN articulo_revista ar ON ar.id_articulo = a.id_articulo
INNER JOIN revista r ON r.id_revista = ar.id_revista
ORDER BY ar.anio DESC, r.nombre;

-- q4: LEFT JOIN - Investigadores, sus temas de trabajo y artículos en los que colaboran
SELECT i.nombre AS investigador, i.centro,
       a.titulo AS articulo, a.tipo_publicacion, c.orden_autor
FROM investigador i
LEFT JOIN colabora c ON c.id_investigador = i.id_investigador
LEFT JOIN articulo a ON a.id_articulo = c.id_articulo
ORDER BY i.nombre, a.id_articulo;

-- q5: Agregación - Productividad de investigadores con al menos 2 artículos publicados
SELECT i.nombre AS investigador, i.centro,
       COUNT(c.id_articulo) AS total_articulos,
       SUM(CASE WHEN a.tiene_copia THEN 1 ELSE 0 END) AS copias_disponibles
FROM investigador i
INNER JOIN colabora c ON c.id_investigador = i.id_investigador
INNER JOIN articulo a ON a.id_articulo = c.id_articulo
GROUP BY i.id_investigador, i.nombre, i.centro
HAVING COUNT(c.id_articulo) >= 2
ORDER BY total_articulos DESC, i.nombre;
