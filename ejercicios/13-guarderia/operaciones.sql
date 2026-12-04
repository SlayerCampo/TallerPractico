-- ============================================================================
-- Ejercicio 13: Guardería Infantil - Datos y Consultas
-- ============================================================================

SET search_path TO ej13_guarderia;

-- 1. Personas (7 registros)
INSERT INTO persona (dni, nombre, direccion) VALUES
    ('12345678A', 'Laura Gómez Pérez',      'C/ Mayor 14, 2ºA'),
    ('23456789B', 'Carlos Ruiz Sánchez',    'Av. del Mar 45, 4ºB'),
    ('34567890C', 'María López Navarro',    'C/ Colón 8, 1ºC'),
    ('45678901D', 'Javier Martínez Gil',    'C/ Valencia 22, 3ºD'),
    ('56789012E', 'Elena Torres Vidal',     'Plaza España 5, 2ºB'),
    ('67890123F', 'Rosa Pérez Morales',     'C/ Mayor 18, Bajo'),
    ('78901234G', 'Pedro Navarro Campos',   'C/ Sol 11, 1ºA');

-- 2. Teléfonos de contacto (9 registros)
INSERT INTO persona_telefono (dni_persona, telefono, es_principal) VALUES
    ('12345678A', '600111222', TRUE),
    ('12345678A', '964201010', FALSE),
    ('23456789B', '600222333', TRUE),
    ('34567890C', '600333444', TRUE),
    ('34567890C', '964302020', FALSE),
    ('45678901D', '600444555', TRUE),
    ('56789012E', '600555666', TRUE),
    ('67890123F', '600666777', TRUE),
    ('78901234G', '600777888', TRUE);

-- 3. Pagadores (5 registros)
INSERT INTO pagador (dni_persona, cuenta_corriente) VALUES
    ('12345678A', 'ES9121000418450200051332'),
    ('23456789B', 'ES7921000813610123456789'),
    ('34567890C', 'ES1000492352082414205416'),
    ('45678901D', 'ES6621000418401234567891'),
    ('56789012E', 'ES4501825632190201547890');

-- 4. Niños matriculados (6 registros)
INSERT INTO nino (num_matricula, nombre, fecha_nacimiento, fecha_ingreso, fecha_baja, cuota_fija_mensual, dni_pagador) VALUES
    (101, 'Sofía Ruiz Gómez',      '2022-03-15', '2024-09-02', NULL,         220.00, '12345678A'),
    (102, 'Mateo Ruiz Gómez',      '2023-06-20', '2024-09-02', NULL,         200.00, '23456789B'),
    (103, 'Lucía Navarro López',   '2022-01-10', '2024-09-02', NULL,         220.00, '34567890C'),
    (104, 'Hugo Martínez Sanz',    '2021-11-05', '2023-09-04', '2025-01-31', 210.00, '45678901D'),
    (105, 'Valeria Torres Díaz',   '2023-02-28', '2024-10-01', NULL,         220.00, '56789012E'),
    (106, 'Leo Martínez Sanz',     '2023-08-12', '2025-01-08', NULL,         220.00, '45678901D');

-- 5. Autorizaciones de recogida (8 registros)
INSERT INTO autorizacion_recogida (num_matricula, dni_persona, relacion) VALUES
    (101, '12345678A', 'Madre'),
    (101, '67890123F', 'Abuela materna'),
    (102, '23456789B', 'Padre'),
    (102, '67890123F', 'Abuela materna'),
    (103, '34567890C', 'Madre'),
    (103, '78901234G', 'Tío'),
    (104, '45678901D', 'Padre'),
    (105, '56789012E', 'Madre');

-- 6. Menús (5 registros)
INSERT INTO menu (num_menu, descripcion, precio_diario) VALUES
    (1, 'Menú Mediterráneo Clásico', 6.50),
    (2, 'Menú Sin Lactosa Infantil', 7.00),
    (3, 'Menú Pescado y Verduras',   6.80),
    (4, 'Menú Sin Gluten Especial',  7.20),
    (5, 'Menú Legumbres y Fruta',    6.20);

-- 7. Platos (8 registros)
INSERT INTO plato (nombre_plato, tipo_plato) VALUES
    ('Puré de calabaza',        'Primero'),
    ('Arroz con verduras',      'Primero'),
    ('Lentejas estofadas',      'Primero'),
    ('Pechuga a la plancha',    'Segundo'),
    ('Merluza al horno',        'Segundo'),
    ('Tortilla francesa',       'Segundo'),
    ('Yogur natural',           'Postre'),
    ('Compota de manzana',      'Postre');

-- 8. Ingredientes (8 registros)
INSERT INTO ingrediente (nombre_ingrediente, es_alergeno) VALUES
    ('Calabaza',        FALSE),
    ('Arroz',           FALSE),
    ('Lentejas',        FALSE),
    ('Pollo',           FALSE),
    ('Merluza',         TRUE),
    ('Huevo',           TRUE),
    ('Leche',           TRUE),
    ('Manzana',         FALSE),
    ('Gluten de trigo', TRUE),
    ('Frutos secos',    TRUE);

-- 9. Composición de menús (10 registros)
INSERT INTO menu_plato (num_menu, nombre_plato) VALUES
    (1, 'Puré de calabaza'),
    (1, 'Pechuga a la plancha'),
    (1, 'Yogur natural'),
    (2, 'Arroz con verduras'),
    (2, 'Pechuga a la plancha'),
    (2, 'Compota de manzana'),
    (3, 'Puré de calabaza'),
    (3, 'Merluza al horno'),
    (4, 'Arroz con verduras'),
    (5, 'Lentejas estofadas');

-- 10. Composición de platos (8 registros)
INSERT INTO plato_ingrediente (nombre_plato, nombre_ingrediente, cantidad_gr) VALUES
    ('Puré de calabaza',     'Calabaza', 150.00),
    ('Arroz con verduras',   'Arroz',    120.00),
    ('Lentejas estofadas',   'Lentejas', 130.00),
    ('Pechuga a la plancha', 'Pollo',    100.00),
    ('Merluza al horno',     'Merluza',  110.00),
    ('Tortilla francesa',    'Huevo',     90.00),
    ('Yogur natural',        'Leche',    125.00),
    ('Compota de manzana',   'Manzana',  140.00);

-- 11. Alergias de los niños (5 registros)
INSERT INTO alergia_nino (num_matricula, nombre_ingrediente, nivel_gravedad) VALUES
    (101, 'Leche',           'Moderada'),
    (102, 'Huevo',           'Grave'),
    (103, 'Merluza',         'Grave'),
    (105, 'Gluten de trigo', 'Moderada'),
    (106, 'Frutos secos',    'Leve');

-- 12. Consumos diarios (12 registros)
INSERT INTO consumo_diario (num_matricula, fecha, num_menu) VALUES
    (101, '2025-02-03', 2),
    (101, '2025-02-04', 2),
    (101, '2025-02-05', 5),
    (102, '2025-02-03', 1),
    (102, '2025-02-04', 5),
    (103, '2025-02-03', 1),
    (103, '2025-02-04', 2),
    (103, '2025-02-05', 5),
    (105, '2025-02-03', 4),
    (105, '2025-02-04', 4),
    (106, '2025-02-03', 1),
    (106, '2025-02-04', 3);

-- ============================================================================
-- CONSULTAS DE VERIFICACIÓN
-- ============================================================================

-- q1 (Filtro condicional): Niños actualmente activos con cuota fija >= 210 EUR
SELECT num_matricula, nombre, fecha_ingreso, cuota_fija_mensual
FROM nino
WHERE fecha_baja IS NULL
  AND cuota_fija_mensual >= 210.00
ORDER BY fecha_ingreso ASC, nombre ASC;

-- q2 (Filtro condicional): Menús con precio diario entre 6.50 y 7.20 EUR
SELECT num_menu, descripcion, precio_diario
FROM menu
WHERE precio_diario BETWEEN 6.50 AND 7.20
ORDER BY precio_diario DESC;

-- q3 (JOIN): Alergias activas de cada niño con los datos de contacto de su pagador
SELECT n.num_matricula, n.nombre AS nino, a.nombre_ingrediente, a.nivel_gravedad,
       p.nombre AS pagador, pg.cuenta_corriente
FROM nino n
INNER JOIN alergia_nino a ON a.num_matricula = n.num_matricula
INNER JOIN pagador pg ON pg.dni_persona = n.dni_pagador
INNER JOIN persona p ON p.dni = pg.dni_persona
ORDER BY n.num_matricula, a.nivel_gravedad;

-- q4 (LEFT JOIN): Niños y sus personas autorizadas para recogida
SELECT n.num_matricula, n.nombre AS nino, p.nombre AS persona_autorizada, ar.relacion
FROM nino n
LEFT JOIN autorizacion_recogida ar ON ar.num_matricula = n.num_matricula
LEFT JOIN persona p ON p.dni = ar.dni_persona
ORDER BY n.num_matricula, p.nombre;

-- q5 (Agregación GROUP BY / HAVING): Cargo mensual total (cuota fija + comidas) de niños con al menos 2 comidas registradas
SELECT n.num_matricula,
       n.nombre,
       COUNT(c.fecha) AS dias_comidos,
       n.cuota_fija_mensual,
       SUM(m.precio_diario) AS coste_comidas,
       n.cuota_fija_mensual + SUM(m.precio_diario) AS cargo_total_mensual
FROM nino n
INNER JOIN consumo_diario c ON c.num_matricula = n.num_matricula
INNER JOIN menu m ON m.num_menu = c.num_menu
GROUP BY n.num_matricula, n.nombre, n.cuota_fija_mensual
HAVING COUNT(c.fecha) >= 2
ORDER BY cargo_total_mensual DESC;
