SET search_path TO ej02_zoos;

-- =============================================================================
-- Inserción de datos de prueba (mínimo 5 registros por tabla)
-- =============================================================================

INSERT INTO pais (nombre_pais, continente) VALUES
('España',         'Europa'),
('Alemania',       'Europa'),
('Estados Unidos', 'América'),
('Kenia',          'África'),
('China',          'Asia'),
('Australia',      'Oceanía'),
('Brasil',         'América'),
('India',          'Asia');

INSERT INTO zoo (id_zoo, nombre, ciudad, nombre_pais, tamano_m2, presupuesto_anual) VALUES
(1, 'Zoo Aquarium de Madrid',     'Madrid',     'España',         200000.00, 18500000.00),
(2, 'Zoologischer Garten Berlin', 'Berlín',     'Alemania',       330000.00, 32000000.00),
(3, 'San Diego Zoo',              'San Diego',  'Estados Unidos', 400000.00, 48000000.00),
(4, 'Taronga Zoo',                'Sídney',     'Australia',      280000.00, 25000000.00),
(5, 'Bioparc Valencia',           'Valencia',   'España',         100000.00, 12500000.00);

INSERT INTO especie (nombre_cientifico, nombre_vulgar, familia, peligro_extincion) VALUES
('Ailuropoda melanoleuca', 'Oso panda gigante', 'Ursidae',         TRUE),
('Panthera leo',           'León africano',     'Felidae',         FALSE),
('Phascolarctos cinereus', 'Koala',             'Phascolarctidae', TRUE),
('Panthera tigris',        'Tigre de Bengala',  'Felidae',         TRUE),
('Loxodonta africana',     'Elefante africano', 'Elephantidae',    TRUE),
('Panthera onca',          'Jaguar',            'Felidae',         FALSE);

INSERT INTO animal (num_identificacion, id_zoo, nombre_cientifico, sexo, anio_nacimiento, pais_origen) VALUES
('ANI-001', 1, 'Ailuropoda melanoleuca', 'M', 2018, 'China'),
('ANI-002', 1, 'Ailuropoda melanoleuca', 'H', 2019, 'China'),
('ANI-003', 2, 'Panthera tigris',        'M', 2016, 'India'),
('ANI-004', 2, 'Loxodonta africana',     'H', 2012, 'Kenia'),
('ANI-005', 3, 'Panthera onca',          'M', 2020, 'Brasil'),
('ANI-006', 3, 'Ailuropoda melanoleuca', 'H', 2017, 'China'),
('ANI-007', 4, 'Phascolarctos cinereus', 'H', 2021, 'Australia'),
('ANI-008', 4, 'Phascolarctos cinereus', 'M', 2019, 'Australia'),
('ANI-009', 5, 'Panthera leo',           'M', 2015, 'Kenia'),
('ANI-010', 5, 'Loxodonta africana',     'H', 2014, 'Kenia');

-- =============================================================================
-- Consultas de verificación
-- =============================================================================

-- q1: Zoos con presupuesto anual superior a 15 millones ordenados por tamaño
SELECT id_zoo, nombre, ciudad, nombre_pais, tamano_m2, presupuesto_anual
FROM zoo
WHERE presupuesto_anual > 15000000
ORDER BY tamano_m2 DESC;

-- q2: Especies catalogadas en peligro de extinción
SELECT nombre_cientifico, nombre_vulgar, familia
FROM especie
WHERE peligro_extincion = TRUE
ORDER BY familia ASC, nombre_vulgar ASC;

-- q3: Ejemplares con su especie, zoológico anfitrión y continente de origen
SELECT a.num_identificacion, e.nombre_vulgar, z.nombre AS zoo,
       a.sexo, a.anio_nacimiento, p.nombre_pais AS pais_origen, p.continente
FROM animal a
INNER JOIN especie e ON a.nombre_cientifico = e.nombre_cientifico
INNER JOIN zoo z ON a.id_zoo = z.id_zoo
INNER JOIN pais p ON a.pais_origen = p.nombre_pais
ORDER BY z.nombre, a.num_identificacion;

-- q4: Zoos ubicados en Europa y los animales que albergan
SELECT z.nombre AS zoo, z.ciudad, p.continente, a.num_identificacion, e.nombre_vulgar
FROM zoo z
INNER JOIN pais p ON z.nombre_pais = p.nombre_pais
LEFT JOIN animal a ON z.id_zoo = a.id_zoo
LEFT JOIN especie e ON a.nombre_cientifico = e.nombre_cientifico
WHERE p.continente = 'Europa'
ORDER BY z.nombre, a.num_identificacion;

-- q5: Zoos con 2 o más ejemplares registrados y año promedio de nacimiento
SELECT z.nombre AS zoo, z.ciudad,
       COUNT(a.num_identificacion) AS total_animales,
       ROUND(AVG(a.anio_nacimiento), 1) AS promedio_anio_nac
FROM zoo z
INNER JOIN animal a ON z.id_zoo = a.id_zoo
GROUP BY z.id_zoo, z.nombre, z.ciudad
HAVING COUNT(a.num_identificacion) >= 2
ORDER BY total_animales DESC, z.nombre ASC;
