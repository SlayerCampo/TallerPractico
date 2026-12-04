SET search_path TO ej10_concesionario;

INSERT INTO modelo (marca, nombre_modelo, precio_base, descuento, potencia_fiscal, cilindrada, combustible) VALUES
('Audi', 'A3 Sportback', 34500.00, 5.00, 11.20, 1498, 'Gasolina'),
('Audi', 'Q5 S-Line', 56800.00, 3.50, 13.30, 1968, 'Diesel'),
('Volkswagen', 'Golf Life', 28900.00, 4.00, 11.20, 1498, 'Hibrido'),
('Volkswagen', 'Tiguan R-Line', 41200.00, 2.50, 13.30, 1968, 'Diesel'),
('Seat', 'Leon FR', 26400.00, 6.00, 11.15, 1498, 'Gasolina');

INSERT INTO equipamiento (nombre, descripcion) VALUES
('Airbag conductor', 'Sistema de bolsa de aire frontal para el conductor'),
('Cierre centralizado', 'Cierre remoto centralizado con bloqueo automatico'),
('Aire acondicionado', 'Climatizacion automatica bizona'),
('Airbag acompanante', 'Bolsa de aire frontal y lateral para pasajero'),
('Pintura metalizada', 'Acabado exterior multicapa metalizado'),
('Techo panoramico', 'Techo corredizo de cristal tintado');

INSERT INTO modelo_equipamiento (id_modelo, id_equipamiento, tipo, precio_extra) VALUES
(1, 1, 'SERIE', 0.00),
(1, 2, 'SERIE', 0.00),
(1, 3, 'SERIE', 0.00),
(1, 5, 'EXTRA', 850.00),
(1, 6, 'EXTRA', 1450.00),
(2, 1, 'SERIE', 0.00),
(2, 4, 'SERIE', 0.00),
(2, 5, 'EXTRA', 1100.00),
(3, 1, 'SERIE', 0.00),
(3, 3, 'EXTRA', 650.00),
(3, 4, 'EXTRA', 480.00),
(4, 2, 'SERIE', 0.00),
(4, 5, 'EXTRA', 920.00),
(5, 1, 'SERIE', 0.00),
(5, 3, 'EXTRA', 600.00);

INSERT INTO servicio_oficial (nif, nombre, domicilio, telefono) VALUES
('B12345671', 'Auto Castellon Norte SL', 'Avda Valencia 45, Castellon', '964201010'),
('B12345672', 'Motor Vila-real SA', 'Ctra N-340 km 62, Vila-real', '964521122'),
('B12345673', 'Talleres Benicassim Oficial', 'Calle Santo Tomas 18, Benicassim', '964301234'),
('B12345674', 'Vehiculos Vinaros SL', 'Avda Febrer de la Torre 9, Vinaros', '964451987'),
('B12345675', 'Comercial Burriana Motor', 'Camino Onda 22, Burriana', '964512345');

INSERT INTO vendedor (nif, nombre, domicilio, telefono) VALUES
('20451234A', 'Lucia Mendoza Ramos', 'Calle Mayor 14, Castellon', '600112233'),
('20451235B', 'David Sanchis Grau', 'Avda Rey Don Jaime 31, Castellon', '600223344'),
('20451236C', 'Marta Ibanez Torres', 'Calle Enmedio 8, Castellon', '600334455'),
('20451237D', 'Jorge Valls Navarro', 'Plaza Fadrell 5, Castellon', '600445566'),
('20451238E', 'Sonia Ripoll Vidal', 'Avda Lidon 19, Castellon', '600556677');

INSERT INTO automovil (num_bastidor, id_modelo, ubicacion_tipo, nif_servicio_ubicacion, matricula, origen) VALUES
('WAUZZZ8V1NA000101', 1, 'ENTREGADO', NULL, '4521MKL', 'STOCK'),
('WAUZZZFY2NA000202', 2, 'ENTREGADO', NULL, '4890MNP', 'FABRICA'),
('WVWZZZCD3NW000303', 3, 'ENTREGADO', NULL, '5102MPQ', 'STOCK'),
('WVWZZZ5N4NW000404', 4, 'ENTREGADO', NULL, '5311MRS', 'FABRICA'),
('VSSZZZKL5NR000505', 5, 'ENTREGADO', NULL, '5640MTV', 'STOCK'),
('WAUZZZ8V6NA000606', 1, 'CONCESIONARIO', NULL, NULL, 'STOCK'),
('WVWZZZCD7NW000707', 3, 'SERVICIO_OFICIAL', 'B12345671', NULL, 'STOCK');

INSERT INTO venta (num_bastidor, nif_vendedor, nif_servicio_oficial, precio_cobrado, modo_pago, fecha_venta, fecha_entrega) VALUES
('WAUZZZ8V1NA000101', '20451234A', NULL, 33625.00, 'FINANCIERA', '2024-03-10', '2024-03-15'),
('WAUZZZFY2NA000202', NULL, 'B12345671', 55912.00, 'FINANCIERA', '2024-03-18', '2024-05-02'),
('WVWZZZCD3NW000303', '20451235B', NULL, 28874.00, 'CONTADO', '2024-04-05', '2024-04-08'),
('WVWZZZ5N4NW000404', '20451234A', NULL, 41090.00, 'FINANCIERA', '2024-04-20', '2024-06-10'),
('VSSZZZKL5NR000505', NULL, 'B12345672', 25416.00, 'CONTADO', '2024-05-04', '2024-05-09');

INSERT INTO venta_extra (id_venta, id_equipamiento, precio_aplicado) VALUES
(1, 5, 850.00),
(1, 6, 1450.00),
(2, 5, 1100.00),
(3, 3, 650.00),
(3, 4, 480.00),
(4, 5, 920.00),
(5, 3, 600.00);

-- q1: Modelos con precio base superior a 30000 o descuento mayor o igual al 5%
SELECT marca, nombre_modelo, precio_base, descuento, combustible
FROM modelo
WHERE precio_base > 30000 OR descuento >= 5.00
ORDER BY precio_base DESC;

-- q2: Ventas financiadas con importe cobrado superior a 33000 ordenadas por fecha de venta
SELECT id_venta, num_bastidor, precio_cobrado, modo_pago, fecha_venta, fecha_entrega
FROM venta
WHERE modo_pago = 'FINANCIERA' AND precio_cobrado > 33000
ORDER BY fecha_venta ASC;

-- q3: Detalle de cada venta indicando modelo, matricula, origen y canal de venta
SELECT v.id_venta, m.marca, m.nombre_modelo, a.matricula, a.origen,
       COALESCE(ve.nombre, so.nombre) AS responsable_venta, v.precio_cobrado
FROM venta v
INNER JOIN automovil a ON v.num_bastidor = a.num_bastidor
INNER JOIN modelo m ON a.id_modelo = m.id_modelo
LEFT JOIN vendedor ve ON v.nif_vendedor = ve.nif
LEFT JOIN servicio_oficial so ON v.nif_servicio_oficial = so.nif
ORDER BY v.fecha_venta ASC;

-- q4: Equipamiento configurado como EXTRA para cada modelo con su precio de catalogo
SELECT m.marca, m.nombre_modelo, e.nombre AS equipamiento, me.precio_extra
FROM modelo m
INNER JOIN modelo_equipamiento me ON m.id_modelo = me.id_modelo
INNER JOIN equipamiento e ON me.id_equipamiento = e.id_equipamiento
WHERE me.tipo = 'EXTRA'
ORDER BY m.marca, me.precio_extra DESC;

-- q5: Total de ingresos y promedio de venta por modo de pago con al menos 2 operaciones
SELECT modo_pago, COUNT(*) AS num_ventas, SUM(precio_cobrado) AS total_facturado, ROUND(AVG(precio_cobrado), 2) AS precio_medio
FROM venta
GROUP BY modo_pago
HAVING COUNT(*) >= 2
ORDER BY total_facturado DESC;
