-- ============================================================================
-- Ejercicio 15: Agencia Inmobiliaria - Datos y Consultas
-- ============================================================================

SET search_path TO ej15_inmobiliaria;

-- 1. Oficinas (5 registros)
INSERT INTO oficina (nombre_oficina, direccion, telefono) VALUES
    ('Oficina Centro',      'C/ Enmedio 10, Castellón',     '964200101'),
    ('Oficina Norte',       'Av. Capuchinos 32, Castellón', '964200102'),
    ('Oficina Sur',         'Av. Valencia 44, Castellón',   '964200103'),
    ('Oficina Costa',       'Paseo Marítimo 12, Benicasim', '964300104'),
    ('Oficina Universidad', 'Av. Sos Baynat 5, Castellón',  '964200105');

-- 2. Zonas (5 registros)
INSERT INTO zona (nombre_zona, descripcion) VALUES
    ('Capuchinos',    'Zona residencial norte próxima al centro'),
    ('Avd. Valencia', 'Eje comercial sur con alta afluencia'),
    ('El Pantano',    'Área tranquila de viviendas unifamiliares'),
    ('Centro',        'Casco histórico y comercial'),
    ('Sensal',        'Ensanche residencial de obra nueva');

-- 3. Propietarios (5 registros)
INSERT INTO propietario (id_propietario, nombre, telefono) VALUES
    (1, 'Luis Herranz',     '964223344'),
    (2, 'Carmela Aparicio', '964221144'),
    (3, 'Gemma López',      '963456789'),
    (4, 'Ricardo Navarro',  '964289900'),
    (5, 'Isabel Ferrer',    '964251122');

-- 4. Inmuebles (20 registros: 5 pisos, 5 casas, 5 villas, 5 locales)
INSERT INTO inmueble (ref, m2, direccion, precio_venta, precio_alquiler, tipo_inmueble, id_propietario, oficina_llaves) VALUES
    -- Pisos
    ('REF-1234',  90.00, 'C/ Lérida 24, 4ºA',           140000.00, NULL,    'VIVIENDA', 1, 'Oficina Norte'),
    ('REF-1235', 105.00, 'Av. Sensal 18, 2ºB',          215000.00, 950.00,  'VIVIENDA', 4, 'Oficina Centro'),
    ('REF-1236',  78.00, 'C/ Mayor 52, 3ºC',            165000.00, 750.00,  'VIVIENDA', 5, 'Oficina Centro'),
    ('REF-1237', 112.00, 'Av. Sensal 22, 5ºA',          245000.00, NULL,    'VIVIENDA', 4, 'Oficina Universidad'),
    ('REF-1238',  85.00, 'C/ Pintor Carbó 9, 1ºD',      NULL,      680.00,  'VIVIENDA', 1, NULL),
    -- Casas
    ('REF-3456', 104.00, 'Ctra. Alcora 43',             180000.00, NULL,    'VIVIENDA', 3, 'Oficina Norte'),
    ('REF-3457', 135.00, 'C/ San Félix 19',             230000.00, NULL,    'VIVIENDA', 2, 'Oficina Centro'),
    ('REF-3458', 120.00, 'Camino El Pantano 12',        195000.00, 850.00,  'VIVIENDA', 3, 'Oficina Norte'),
    ('REF-3459', 150.00, 'C/ Herrero 28',               275000.00, NULL,    'VIVIENDA', 5, 'Oficina Centro'),
    ('REF-3460',  98.00, 'C/ Benicarló 7',              155000.00, 720.00,  'VIVIENDA', 1, 'Oficina Sur'),
    -- Villas
    ('REF-9876', 140.00, 'Urb. Las Palmas 8A, Benicasim', 450000.00, NULL,  'VIVIENDA', 2, 'Oficina Costa'),
    ('REF-9877', 210.00, 'Urb. Montornés 14, Benicasim',  590000.00, NULL,  'VIVIENDA', 2, 'Oficina Costa'),
    ('REF-9878', 175.00, 'Urb. La Coma 5, Borriol',       480000.00, 2200.00, 'VIVIENDA', 4, 'Oficina Universidad'),
    ('REF-9879', 190.00, 'Urb. Bellver 22, Oropesa',      520000.00, NULL,  'VIVIENDA', 5, 'Oficina Costa'),
    ('REF-9880', 160.00, 'Urb. Tossal Gros 9, Castellón', 395000.00, 1800.00, 'VIVIENDA', 3, 'Oficina Norte'),
    -- Locales
    ('REF-5678',  40.00, 'C/ Ricardo Catalá 12',         60000.00, 500.00,  'LOCAL',    1, 'Oficina Sur'),
    ('REF-5679',  85.00, 'C/ Colón 30, Bajo',           145000.00, 1100.00, 'LOCAL',    4, 'Oficina Centro'),
    ('REF-5680', 120.00, 'Av. Valencia 66, Bajo',       190000.00, 1450.00, 'LOCAL',    5, 'Oficina Sur'),
    ('REF-5681',  55.00, 'C/ Zaragoza 14, Bajo',        NULL,      650.00,  'LOCAL',    3, 'Oficina Centro'),
    ('REF-5682',  95.00, 'Av. Capuchinos 15, Bajo',     130000.00, 900.00,  'LOCAL',    2, 'Oficina Norte');

-- 5. Viviendas (15 registros)
INSERT INTO vivienda (ref, subtipo_vivienda) VALUES
    ('REF-1234', 'PISO'), ('REF-1235', 'PISO'), ('REF-1236', 'PISO'), ('REF-1237', 'PISO'), ('REF-1238', 'PISO'),
    ('REF-3456', 'CASA'), ('REF-3457', 'CASA'), ('REF-3458', 'CASA'), ('REF-3459', 'CASA'), ('REF-3460', 'CASA'),
    ('REF-9876', 'VILLA'), ('REF-9877', 'VILLA'), ('REF-9878', 'VILLA'), ('REF-9879', 'VILLA'), ('REF-9880', 'VILLA');

-- 6. Pisos (5 registros)
INSERT INTO piso (ref, estado_piso, nombre_zona) VALUES
    ('REF-1234', 'OCASION', 'Capuchinos'),
    ('REF-1235', 'NUEVO',   'Sensal'),
    ('REF-1236', 'OCASION', 'Centro'),
    ('REF-1237', 'NUEVO',   'Sensal'),
    ('REF-1238', 'OCASION', 'Capuchinos');

-- 7. Casas (5 registros)
INSERT INTO casa (ref, alturas, nombre_zona) VALUES
    ('REF-3456', 2, 'El Pantano'),
    ('REF-3457', 2, 'Centro'),
    ('REF-3458', 1, 'El Pantano'),
    ('REF-3459', 3, 'Centro'),
    ('REF-3460', 2, 'Avd. Valencia');

-- 8. Villas (5 registros)
INSERT INTO villa (ref, parcela_m2, urbanizacion) VALUES
    ('REF-9876',  820.00, 'Urb. Las Palmas'),
    ('REF-9877', 1100.00, 'Urb. Montornés'),
    ('REF-9878',  950.00, 'Urb. La Coma'),
    ('REF-9879',  880.00, 'Urb. Bellver'),
    ('REF-9880',  760.00, 'Urb. Tossal Gros');

-- 9. Locales comerciales (5 registros)
INSERT INTO local_comercial (ref, nombre_zona) VALUES
    ('REF-5678', 'Avd. Valencia'),
    ('REF-5679', 'Centro'),
    ('REF-5680', 'Avd. Valencia'),
    ('REF-5681', 'Centro'),
    ('REF-5682', 'Capuchinos');

-- 10. Tipos de estancia (6 registros)
INSERT INTO estancia (tipo_estancia) VALUES
    ('Habitación'),
    ('Baño'),
    ('Aseo'),
    ('Cocina'),
    ('Salón'),
    ('Terraza');

-- 11. Estancias por vivienda (12 registros)
INSERT INTO vivienda_estancia (ref_vivienda, tipo_estancia, cantidad) VALUES
    ('REF-1234', 'Habitación', 3),
    ('REF-1234', 'Baño',       1),
    ('REF-1234', 'Cocina',     1),
    ('REF-1235', 'Habitación', 3),
    ('REF-1235', 'Baño',       2),
    ('REF-3456', 'Habitación', 3),
    ('REF-3456', 'Baño',       1),
    ('REF-3456', 'Salón',      1),
    ('REF-9876', 'Habitación', 7),
    ('REF-9876', 'Baño',       3),
    ('REF-9876', 'Terraza',    1),
    ('REF-9877', 'Habitación', 5);

-- 12. Características de inmuebles (10 registros)
INSERT INTO inmueble_caracteristica (ref_inmueble, caracteristica) VALUES
    ('REF-1234', 'Puerta blindada'),
    ('REF-1234', 'Parquet'),
    ('REF-1234', 'Totalmente reformado'),
    ('REF-9876', 'Gas ciudad'),
    ('REF-9876', 'Calefacción central'),
    ('REF-3456', 'Plaza de garaje'),
    ('REF-3456', 'Solarium'),
    ('REF-5678', 'Diáfano'),
    ('REF-5678', 'Altillo 10 m2'),
    ('REF-5678', 'Chaflán');

-- 13. Clientes (6 registros)
INSERT INTO cliente (id_cliente, nombre, telefono) VALUES
    (1, 'Marcela Torres', '610112233'),
    (2, 'Carlos Jara',    '610223344'),
    (3, 'Antonio Ruiz',   '610334455'),
    (4, 'Felipe Ulloa',   '610445566'),
    (5, 'Carmen Fez',     '610556677'),
    (6, 'Raúl Morales',   '610667788');

-- 14. Visitas (7 registros)
INSERT INTO visita (ref_inmueble, id_cliente, fecha_hora, comentario) VALUES
    ('REF-1234', 1, '2025-02-12 19:00:00', 'Baño pequeño; piso alto'),
    ('REF-1234', 2, '2025-03-21 12:00:00', NULL),
    ('REF-9876', 3, '2025-05-22 09:30:00', 'Muy interesado en la parcela'),
    ('REF-3456', 4, '2025-01-13 17:00:00', 'No es lo que busca'),
    ('REF-3456', 5, '2025-05-05 17:30:00', 'Le gusta la distribución'),
    ('REF-3456', 5, '2025-05-23 19:45:00', 'Buscará financiación'),
    ('REF-5678', 6, '2025-04-10 11:00:00', 'Buena visibilidad en chaflán');

-- ============================================================================
-- CONSULTAS DE VERIFICACIÓN
-- ============================================================================

-- q1 (Filtro condicional): Inmuebles disponibles tanto para venta como para alquiler
SELECT ref, tipo_inmueble, direccion, m2, precio_venta, precio_alquiler
FROM inmueble
WHERE precio_venta IS NOT NULL
  AND precio_alquiler IS NOT NULL
ORDER BY precio_venta ASC;

-- q2 (Filtro condicional): Villas con parcela mayor de 850 m2
SELECT ref, urbanizacion, parcela_m2
FROM villa
WHERE parcela_m2 > 850.00
ORDER BY parcela_m2 DESC;

-- q3 (JOIN): Pisos con su zona, propietario y oficina que custodia las llaves
SELECT p.ref, p.estado_piso, p.nombre_zona, i.m2, i.precio_venta,
       pr.nombre AS propietario, i.oficina_llaves
FROM piso p
INNER JOIN inmueble i ON i.ref = p.ref
INNER JOIN propietario pr ON pr.id_propietario = i.id_propietario
ORDER BY p.nombre_zona, i.precio_venta;

-- q4 (LEFT JOIN): Historial de visitas con cliente, inmueble y comentario
SELECT i.ref, i.tipo_inmueble, i.direccion, c.nombre AS cliente, v.fecha_hora, v.comentario
FROM inmueble i
INNER JOIN visita v ON v.ref_inmueble = i.ref
INNER JOIN cliente c ON c.id_cliente = v.id_cliente
ORDER BY v.fecha_hora DESC;

-- q5 (Agregación GROUP BY / HAVING): Propietarios con 3 o más inmuebles en cartera y precio medio de venta
SELECT pr.nombre AS propietario,
       COUNT(i.ref) AS total_inmuebles,
       ROUND(AVG(i.precio_venta), 2) AS precio_venta_medio,
       SUM(i.m2) AS superficie_total_m2
FROM propietario pr
INNER JOIN inmueble i ON i.id_propietario = pr.id_propietario
GROUP BY pr.id_propietario, pr.nombre
HAVING COUNT(i.ref) >= 3
ORDER BY total_inmuebles DESC, precio_venta_medio DESC;
