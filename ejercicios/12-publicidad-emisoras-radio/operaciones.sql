SET search_path TO ej12_radio_publicidad;

INSERT INTO empresa_medios (nif, nombre, director, direccion_postal) VALUES
('A28001122', 'Grupo Prisa Radio SA', 'Carlos Mendoza Ruiz', 'Gran Via 32, Madrid'),
('A28003344', 'Atresmedia Radio SL', 'Helena Serrano Gil', 'Avda Isla Graciosa 13, San Sebastian de los Reyes'),
('A28005566', 'Abside Media Comunicacion', 'Javier Blanco Morales', 'Calle Alfonso XI 4, Madrid'),
('A46007788', 'Mediterraneo Difusion SA', 'Clara Navarro Vidal', 'Calle Colon 60, Valencia'),
('A08009900', 'Catalunya Ondas Media SL', 'Marc Puigdomenech Soler', 'Avda Diagonal 477, Barcelona');

INSERT INTO cadena_radio (nombre_cadena, director_cadena, nif_empresa_medios) VALUES
('Cadena SER', 'Montserrat Dominguez', 'A28001122'),
('Los 40 Classic', 'Vicente Argudo', 'A28001122'),
('Onda Cero', 'Ramon Osorio', 'A28003344'),
('Cadena COPE', 'Fernando Gimenez Barriocanal', 'A28005566'),
('Radio Levante', 'Alicia Ferrer Llopis', 'A46007788');

INSERT INTO emisora (nif, nombre, direccion_postal, provincia, director, banda_hertziana, nombre_cadena) VALUES
('B28100001', 'Radio Madrid SER', 'Gran Via 32, Madrid', 'Madrid', 'Laura Martinez Paz', '105.4 FM', 'Cadena SER'),
('B28100002', 'Los 40 Madrid Centro', 'Calle Miguel Yuste 40, Madrid', 'Madrid', 'Sergio Ramos Vega', '89.0 FM', 'Los 40 Classic'),
('B28100003', 'Onda Cero Madrid Central', 'Calle Jose Ortega y Gasset 22, Madrid', 'Madrid', 'Patricia Leon Cruz', '98.0 FM', 'Onda Cero'),
('B28100004', 'COPE Madrid Sede', 'Calle Alfonso XI 4, Madrid', 'Madrid', 'Antonio Perez Calvo', '106.3 FM', 'Cadena COPE'),
('B46100005', 'Radio Levante Valencia', 'Plaza Ayuntamiento 12, Valencia', 'Valencia', 'Vicente Beltran Royo', '96.5 FM', 'Radio Levante'),
('B12100006', 'Radio Castellon SER', 'Calle Moyano 5, Castellon', 'Castellon', 'Marta Gil Torres', '91.2 FM', 'Cadena SER'),
('B12100007', 'FM Costa Azahar Independiente', 'Avda Rey Don Jaime 44, Castellon', 'Castellon', 'Ruben Sanz Moliner', '101.8 FM', NULL);

UPDATE cadena_radio SET nif_emisora_sede = 'B28100001' WHERE nombre_cadena = 'Cadena SER';
UPDATE cadena_radio SET nif_emisora_sede = 'B28100002' WHERE nombre_cadena = 'Los 40 Classic';
UPDATE cadena_radio SET nif_emisora_sede = 'B28100003' WHERE nombre_cadena = 'Onda Cero';
UPDATE cadena_radio SET nif_emisora_sede = 'B28100004' WHERE nombre_cadena = 'Cadena COPE';
UPDATE cadena_radio SET nif_emisora_sede = 'B46100005' WHERE nombre_cadena = 'Radio Levante';

INSERT INTO programa (nombre_programa, responsable, precio_segundo, ambito, nombre_cadena, nif_emisora) VALUES
('Hoy por Hoy', 'Angels Barcelo', 42.50, 'CADENA', 'Cadena SER', NULL),
('Mas de Uno', 'Carlos Alsina', 38.00, 'CADENA', 'Onda Cero', NULL),
('Tiempo de Juego', 'Paco Gonzalez', 45.00, 'CADENA', 'Cadena COPE', NULL),
('Morning Box', 'Javier Penedo', 26.00, 'CADENA', 'Los 40 Classic', NULL),
('Castellon Hoy Local', 'Marta Gil Torres', 14.50, 'LOCAL', NULL, 'B12100006'),
('Tardes de la Plana', 'Ruben Sanz Moliner', 11.00, 'LOCAL', NULL, 'B12100007');

INSERT INTO franja_horaria (nombre_programa, dia_semana, hora_inicio, duracion_minutos) VALUES
('Hoy por Hoy', 'LUNES', '06:00', 360),
('Hoy por Hoy', 'MARTES', '06:00', 360),
('Mas de Uno', 'LUNES', '06:00', 360),
('Tiempo de Juego', 'SABADO', '15:00', 480),
('Tiempo de Juego', 'DOMINGO', '15:00', 480),
('Morning Box', 'MIERCOLES', '07:00', 240),
('Castellon Hoy Local', 'JUEVES', '12:20', 100),
('Tardes de la Plana', 'VIERNES', '17:00', 120);

INSERT INTO patrocinador (num_contrato, nombre, duracion_meses, importe_contrato) VALUES
('CTR-2024-001', 'Banco Iberico SA', 12, 95000.00),
('CTR-2024-002', 'Seguros Horizonte Mutua', 6, 48000.00),
('CTR-2024-003', 'Automocion Levante SL', 12, 62000.00),
('CTR-2024-004', 'Energia Verde Mediterranea', 9, 54000.00),
('CTR-2024-005', 'Supermercados Costa Azul', 6, 28500.00);

INSERT INTO publicidad_programa (nombre_programa, num_contrato, segundos_semana) VALUES
('Hoy por Hoy', 'CTR-2024-001', 180),
('Hoy por Hoy', 'CTR-2024-002', 120),
('Mas de Uno', 'CTR-2024-001', 150),
('Tiempo de Juego', 'CTR-2024-003', 240),
('Tiempo de Juego', 'CTR-2024-004', 180),
('Morning Box', 'CTR-2024-002', 90),
('Castellon Hoy Local', 'CTR-2024-005', 200),
('Tardes de la Plana', 'CTR-2024-005', 160);

-- q1: Programas de ambito CADENA con precio por segundo mayor o igual a 35 euros
SELECT nombre_programa, responsable, precio_segundo, nombre_cadena
FROM programa
WHERE ambito = 'CADENA' AND precio_segundo >= 35.00
ORDER BY precio_segundo DESC;

-- q2: Patrocinadores con contrato de al menos 9 meses e importe superior a 50000 euros
SELECT num_contrato, nombre, duracion_meses, importe_contrato
FROM patrocinador
WHERE duracion_meses >= 9 AND importe_contrato > 50000
ORDER BY importe_contrato DESC;

-- q3: Cadenas de radio con su empresa de medios propietaria y su emisora sede central
SELECT c.nombre_cadena, c.director_cadena, em.nombre AS empresa_medios, e.nombre AS emisora_sede, e.provincia
FROM cadena_radio c
INNER JOIN empresa_medios em ON c.nif_empresa_medios = em.nif
LEFT JOIN emisora e ON c.nif_emisora_sede = e.nif
ORDER BY c.nombre_cadena ASC;

-- q4: Coste semanal calculado de la publicidad por programa y patrocinador
SELECT pp.nombre_programa, pa.nombre AS patrocinador, pp.segundos_semana,
       pr.precio_segundo, (pp.segundos_semana * pr.precio_segundo) AS coste_semanal
FROM publicidad_programa pp
INNER JOIN programa pr ON pp.nombre_programa = pr.nombre_programa
INNER JOIN patrocinador pa ON pp.num_contrato = pa.num_contrato
ORDER BY coste_semanal DESC;

-- q5: Ingresos semanales totales por programa con mas de un patrocinador
SELECT pr.nombre_programa, COUNT(pp.num_contrato) AS num_patrocinadores,
       SUM(pp.segundos_semana) AS total_segundos,
       SUM(pp.segundos_semana * pr.precio_segundo) AS ingreso_semanal_total
FROM programa pr
INNER JOIN publicidad_programa pp ON pr.nombre_programa = pp.nombre_programa
GROUP BY pr.nombre_programa
HAVING COUNT(pp.num_contrato) > 1
ORDER BY ingreso_semanal_total DESC;
