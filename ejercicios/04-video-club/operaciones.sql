SET search_path TO ej04_video_club;

-- =============================================================================
-- Inserción de datos de prueba (mínimo 5 registros por tabla)
-- =============================================================================

INSERT INTO director (nombre) VALUES
('Christopher Nolan'),
('Steven Spielberg'),
('Lana Wachowski'),
('Pedro Almodóvar'),
('Ridley Scott'),
('Alfred Hitchcock');

INSERT INTO actor (nombre) VALUES
('Leonardo DiCaprio'),
('Keanu Reeves'),
('Sam Neill'),
('Penélope Cruz'),
('Russell Crowe'),
('Carrie-Anne Moss'),
('Anthony Perkins');

INSERT INTO genero (nombre) VALUES
('Ciencia Ficción'),
('Suspense'),
('Aventura'),
('Drama'),
('Acción'),
('Comedia');

INSERT INTO pelicula (titulo, nombre_director, nombre_genero) VALUES
('Origen',        'Christopher Nolan', 'Ciencia Ficción'),
('Matrix',        'Lana Wachowski',    'Ciencia Ficción'),
('Parque Jurásico','Steven Spielberg', 'Aventura'),
('Volver',        'Pedro Almodóvar',   'Drama'),
('Gladiator',     'Ridley Scott',      'Acción'),
('Psicosis',      'Alfred Hitchcock',  'Suspense');

INSERT INTO pelicula_actor (titulo_pelicula, nombre_actor) VALUES
('Origen',         'Leonardo DiCaprio'),
('Matrix',         'Keanu Reeves'),
('Matrix',         'Carrie-Anne Moss'),
('Parque Jurásico','Sam Neill'),
('Volver',         'Penélope Cruz'),
('Gladiator',      'Russell Crowe'),
('Psicosis',       'Anthony Perkins');

INSERT INTO cinta (numero, titulo_pelicula) VALUES
(1001, 'Matrix'),
(1002, 'Matrix'),
(1003, 'Origen'),
(1004, 'Origen'),
(1005, 'Parque Jurásico'),
(1006, 'Volver'),
(1007, 'Gladiator'),
(1008, 'Psicosis');

INSERT INTO socio (codigo, nombre, direccion, telefono) VALUES
(1, 'Laura Martín',    'Calle Alcalá 42, Madrid',      '611100200'),
(2, 'Diego Herrera',   'Av. Blasco Ibáñez 18, Valencia','611200300'),
(3, 'Carmen López',    'Calle Betis 7, Sevilla',       '611300400'),
(4, 'Raúl Jiménez',    'Calle Balmes 90, Barcelona',   '611400500'),
(5, 'Ana Belén Soto',  'Gran Vía 15, Zaragoza',        '611500600'),
(6, 'Pablo Navarro',   'Calle Urzaiz 24, Vigo',        '611600700');

INSERT INTO prestamo_actual (num_cinta, codigo_socio, fecha_prestamo) VALUES
(1001, 1, '2025-10-01'),
(1002, 2, '2025-10-02'),
(1003, 3, '2025-10-03'),
(1004, 4, '2025-10-04'),
(1007, 5, '2025-10-05');

INSERT INTO prestamo_finalizado (codigo_socio, num_cinta, fecha_prestamo, fecha_devolucion) VALUES
(1, 1005, '2025-09-01', '2025-09-04'),
(2, 1006, '2025-09-05', '2025-09-07'),
(3, 1001, '2025-09-10', '2025-09-14'),
(4, 1008, '2025-09-12', '2025-09-15'),
(5, 1003, '2025-09-18', '2025-09-22'),
(6, 1007, '2025-09-20', '2025-09-21');

INSERT INTO lista_espera (titulo_pelicula, codigo_socio, fecha_registro) VALUES
('Matrix',          4, '2025-10-02 18:10:00'),
('Matrix',          5, '2025-10-03 11:25:00'),
('Matrix',          6, '2025-10-04 16:40:00'),
('Origen',          1, '2025-10-04 19:00:00'),
('Origen',          6, '2025-10-05 10:15:00'),
('Parque Jurásico', 2, '2025-10-05 12:30:00');

INSERT INTO socio_director_fav (codigo_socio, nombre_director) VALUES
(1, 'Christopher Nolan'),
(2, 'Lana Wachowski'),
(3, 'Pedro Almodóvar'),
(4, 'Alfred Hitchcock'),
(5, 'Ridley Scott'),
(6, 'Steven Spielberg');

INSERT INTO socio_actor_fav (codigo_socio, nombre_actor) VALUES
(1, 'Leonardo DiCaprio'),
(2, 'Keanu Reeves'),
(3, 'Penélope Cruz'),
(4, 'Anthony Perkins'),
(5, 'Russell Crowe'),
(6, 'Sam Neill');

INSERT INTO socio_genero_fav (codigo_socio, nombre_genero) VALUES
(1, 'Ciencia Ficción'),
(2, 'Ciencia Ficción'),
(3, 'Drama'),
(4, 'Suspense'),
(5, 'Acción'),
(6, 'Aventura');

-- =============================================================================
-- Consultas de verificación
-- =============================================================================

-- q1: Películas de Ciencia Ficción o Suspense ordenadas por título
SELECT titulo, nombre_director, nombre_genero
FROM pelicula
WHERE nombre_genero IN ('Ciencia Ficción', 'Suspense')
ORDER BY titulo ASC;

-- q2: Préstamos finalizados con duración igual o superior a 3 días
SELECT codigo_socio, num_cinta, fecha_prestamo, fecha_devolucion,
       (fecha_devolucion - fecha_prestamo) AS dias_prestamo
FROM prestamo_finalizado
WHERE (fecha_devolucion - fecha_prestamo) >= 3
ORDER BY fecha_devolucion DESC;

-- q3: Préstamos activos con el título de la película y los datos del socio
SELECT pa.num_cinta, p.titulo, p.nombre_genero, s.codigo AS codigo_socio,
       s.nombre AS socio, s.telefono, pa.fecha_prestamo
FROM prestamo_actual pa
INNER JOIN cinta c ON pa.num_cinta = c.numero
INNER JOIN pelicula p ON c.titulo_pelicula = p.titulo
INNER JOIN socio s ON pa.codigo_socio = s.codigo
ORDER BY pa.fecha_prestamo ASC;

-- q4: Estado de disponibilidad de todas las cintas del vídeo club
SELECT c.numero AS num_cinta, p.titulo, p.nombre_genero,
       CASE WHEN pa.num_cinta IS NOT NULL THEN 'Prestada' ELSE 'Disponible' END AS estado_cinta,
       pa.fecha_prestamo
FROM cinta c
INNER JOIN pelicula p ON c.titulo_pelicula = p.titulo
LEFT JOIN prestamo_actual pa ON c.numero = pa.num_cinta
ORDER BY p.titulo, c.numero;

-- q5: Películas con mayor demanda en lista de espera (2 o más socios esperando)
SELECT p.titulo, p.nombre_genero, COUNT(le.codigo_socio) AS socios_en_espera
FROM pelicula p
INNER JOIN lista_espera le ON p.titulo = le.titulo_pelicula
GROUP BY p.titulo, p.nombre_genero
HAVING COUNT(le.codigo_socio) >= 2
ORDER BY socios_en_espera DESC, p.titulo ASC;
