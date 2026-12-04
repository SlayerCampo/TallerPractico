SET search_path TO ej07_cines;

-- 1. Cines (5 registros tomados de la cartelera del enunciado)
INSERT INTO cine (id_cine, nombre, calle, numero, telefono) VALUES
(1, 'ABC EL SALER',       'Centro Comercial El Saler', 'S/N', '3950592'),
(2, 'ACTEON',             'G.v. Marqués del Turia',    '26',  '3954084'),
(3, 'ARTIS',              'Russafa',                   '20',  '3940178'),
(4, 'AULA 7',             'G. Sanmartín',              '15',  '3940415'),
(5, 'CINES NUEVO CENTRO', 'Avd. Pío XII',              '2',   '3485477');

-- 2. Tarifas por cine y día (10 registros, importes en pesetas según el ejemplo del taller)
INSERT INTO tarifa_cine (id_tarifa, id_cine, tipo_dia, precio) VALUES
(1,  1, 'Miércoles día del espectador',  350.00),
(2,  1, 'Día del jubilado (Lu. a Vi.)',  350.00),
(3,  1, 'Vísperas y festivos',           650.00),
(4,  1, 'Resto de días',                 550.00),
(5,  2, 'Entrada general',               550.00),
(6,  3, 'Miércoles día del espectador',  350.00),
(7,  4, 'Miércoles día del espectador',  350.00),
(8,  4, 'Día del jubilado (Lu. a Vi.)',  350.00),
(9,  5, 'Lunes día del espectador',      350.00),
(10, 5, 'Vísperas y festivos',           650.00);

-- 3. Salas por cine (9 registros)
INSERT INTO sala (id_sala, id_cine, numero_sala, aforo) VALUES
(1, 1, 1, 220),
(2, 1, 2, 180),
(3, 1, 3, 200),
(4, 2, 1, 150),
(5, 3, 1, 140),
(6, 4, 1, 120),
(7, 5, 1, 240),
(8, 5, 2, 210),
(9, 5, 3, 190);

-- 4. Películas en cartelera (8 registros)
INSERT INTO pelicula (id_pelicula, titulo, director, genero, clasificacion) VALUES
(1, 'Pocahontas',              'Mike Gabriel',         'Dibujos', 'Tolerada menores'),
(2, 'Two much',                'Fernando Trueba',      'Comedia', 'Tolerada menores'),
(3, 'Los puentes de Madison',  'Clint Eastwood',       'Drama',   'No rec. menores 13 años'),
(4, 'Smoke',                   'Wayne Wang',           'Drama',   'Tolerada menores'),
(5, 'Un paseo por las nubes',  'Alfonso Arau',         'Drama',   'No rec. menores 13 años'),
(6, 'Carrington',              'Christopher Hampton',  'Drama',   'No rec. menores 13 años'),
(7, 'Nueve meses',             'Chris Columbus',       'Comedia', 'Tolerada menores'),
(8, '¡Vaya Santa Claus!',      'John Pasquin',         'Comedia', 'Tolerada menores');

-- 5. Protagonistas (hasta 3 por película, 14 registros)
INSERT INTO protagonista_pelicula (id_pelicula, orden, nombre_actor) VALUES
(2, 1, 'Antonio Banderas'),
(2, 2, 'Melanie Griffith'),
(2, 3, 'Daryl Hannah'),
(3, 1, 'Clint Eastwood'),
(3, 2, 'Meryl Streep'),
(4, 1, 'William Hurt'),
(4, 2, 'Harvey Keitel'),
(5, 1, 'Keanu Reeves'),
(5, 2, 'Aitana Sánchez Gijón'),
(6, 1, 'Emma Thompson'),
(6, 2, 'Jonathan Pryce'),
(7, 1, 'Hugh Grant'),
(7, 2, 'Julianne Moore'),
(8, 1, 'Tim Allen'),
(8, 2, 'Judge Reinhold');

-- 6. Pases diarios por sala y película (18 registros)
INSERT INTO pase (id_pase, id_sala, id_pelicula, hora_pase, es_matinal) VALUES
(1,  1, 1, '16:30:00', FALSE),
(2,  1, 1, '18:25:00', FALSE),
(3,  1, 1, '20:20:00', FALSE),
(4,  2, 2, '17:00:00', FALSE),
(5,  2, 2, '19:40:00', FALSE),
(6,  3, 3, '16:45:00', FALSE),
(7,  3, 3, '22:35:00', FALSE),
(8,  4, 1, '17:15:00', FALSE),
(9,  4, 1, '19:45:00', FALSE),
(10, 4, 4, '22:45:00', FALSE),
(11, 5, 5, '16:45:00', FALSE),
(12, 5, 5, '22:45:00', FALSE),
(13, 6, 6, '19:20:00', FALSE),
(14, 7, 7, '18:30:00', FALSE),
(15, 8, 1, '12:00:00', TRUE),
(16, 8, 1, '16:20:00', FALSE),
(17, 9, 8, '12:00:00', TRUE),
(18, 9, 8, '20:30:00', FALSE);

-- ============================================================
-- CONSULTAS DE VERIFICACIÓN
-- ============================================================

-- q1: Filtro condicional - Películas de género Dibujos o Comedia toleradas para menores
SELECT id_pelicula, titulo, director, genero, clasificacion
FROM pelicula
WHERE genero IN ('Dibujos', 'Comedia')
  AND clasificacion = 'Tolerada menores'
ORDER BY genero, titulo;

-- q2: Filtro condicional - Tarifas promocionales (precio <= 350) ordenadas por cine
SELECT id_tarifa, id_cine, tipo_dia, precio
FROM tarifa_cine
WHERE precio <= 350.00
ORDER BY id_cine, tipo_dia;

-- q3: INNER JOIN - Cartelera de películas de dibujos animados con cine, sala y horario
SELECT c.nombre AS cine, c.telefono, s.numero_sala,
       p.titulo, p.director, pa.hora_pase, pa.es_matinal
FROM pase pa
INNER JOIN sala s ON s.id_sala = pa.id_sala
INNER JOIN cine c ON c.id_cine = s.id_cine
INNER JOIN pelicula p ON p.id_pelicula = pa.id_pelicula
WHERE p.genero = 'Dibujos'
ORDER BY c.nombre, pa.hora_pase;

-- q4: LEFT JOIN - Películas en cartelera y sus protagonistas principales
SELECT p.titulo, p.genero, p.director,
       pr.orden, pr.nombre_actor
FROM pelicula p
LEFT JOIN protagonista_pelicula pr ON pr.id_pelicula = p.id_pelicula
ORDER BY p.titulo, pr.orden;

-- q5: Agregación - Cines con al menos 3 pases programados y total de películas distintas
SELECT c.nombre AS cine,
       COUNT(pa.id_pase) AS total_pases,
       COUNT(DISTINCT pa.id_pelicula) AS peliculas_distintas,
       ROUND(AVG(tc.precio), 2) AS precio_medio_tarifa
FROM cine c
INNER JOIN sala s ON s.id_cine = c.id_cine
INNER JOIN pase pa ON pa.id_sala = s.id_sala
LEFT JOIN tarifa_cine tc ON tc.id_cine = c.id_cine
GROUP BY c.id_cine, c.nombre
HAVING COUNT(pa.id_pase) >= 3
ORDER BY total_pases DESC;
