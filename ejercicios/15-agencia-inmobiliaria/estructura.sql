-- ============================================================================
-- Ejercicio 15: Agencia Inmobiliaria
-- Motor: PostgreSQL 16+ / PGlite
-- Normalización: 3FN
-- ============================================================================

DROP SCHEMA IF EXISTS ej15_inmobiliaria CASCADE;
CREATE SCHEMA ej15_inmobiliaria;
SET search_path TO ej15_inmobiliaria;

-- 1. Oficinas de la agencia inmobiliaria (custodia de llaves)
CREATE TABLE oficina (
    nombre_oficina VARCHAR(80)  PRIMARY KEY,
    direccion      VARCHAR(200) NOT NULL,
    telefono       VARCHAR(20)  NOT NULL
);

-- 2. Zonas del mapa de la ciudad
CREATE TABLE zona (
    nombre_zona VARCHAR(80)  PRIMARY KEY,
    descripcion VARCHAR(200) NOT NULL
);

-- 3. Propietarios de inmuebles
CREATE TABLE propietario (
    id_propietario INTEGER      PRIMARY KEY,
    nombre         VARCHAR(120) NOT NULL,
    telefono       VARCHAR(20)  NOT NULL,
    UNIQUE (nombre, telefono)
);

-- 4. Supertipo INMUEBLE
CREATE TABLE inmueble (
    ref             VARCHAR(20)    PRIMARY KEY,
    m2              NUMERIC(8, 2)  NOT NULL CHECK (m2 > 0),
    direccion       VARCHAR(200)   NOT NULL,
    precio_venta    NUMERIC(12, 2) NULL CHECK (precio_venta IS NULL OR precio_venta >= 0),
    precio_alquiler NUMERIC(10, 2) NULL CHECK (precio_alquiler IS NULL OR precio_alquiler > 0),
    tipo_inmueble   VARCHAR(15)    NOT NULL CHECK (tipo_inmueble IN ('VIVIENDA', 'LOCAL')),
    id_propietario  INTEGER        NOT NULL,
    oficina_llaves  VARCHAR(80)    NULL,
    CHECK (precio_venta IS NOT NULL OR precio_alquiler IS NOT NULL),
    FOREIGN KEY (id_propietario) REFERENCES propietario (id_propietario)
        ON DELETE RESTRICT
        ON UPDATE CASCADE,
    FOREIGN KEY (oficina_llaves) REFERENCES oficina (nombre_oficina)
        ON DELETE SET NULL
        ON UPDATE CASCADE
);

-- 5. Subtipo VIVIENDA (jerarquía total y exclusiva de INMUEBLE)
CREATE TABLE vivienda (
    ref              VARCHAR(20) PRIMARY KEY,
    subtipo_vivienda VARCHAR(20) NOT NULL CHECK (subtipo_vivienda IN ('PISO', 'CASA', 'VILLA')),
    FOREIGN KEY (ref) REFERENCES inmueble (ref)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);

-- 6. Subtipo PISO (nuevo o de ocasión, ubicado en una zona)
CREATE TABLE piso (
    ref         VARCHAR(20) PRIMARY KEY,
    estado_piso VARCHAR(15) NOT NULL CHECK (estado_piso IN ('NUEVO', 'OCASION')),
    nombre_zona VARCHAR(80) NOT NULL,
    FOREIGN KEY (ref) REFERENCES vivienda (ref)
        ON DELETE CASCADE
        ON UPDATE CASCADE,
    FOREIGN KEY (nombre_zona) REFERENCES zona (nombre_zona)
        ON DELETE RESTRICT
        ON UPDATE CASCADE
);

-- 7. Subtipo CASA (ubicada en una zona)
CREATE TABLE casa (
    ref         VARCHAR(20) PRIMARY KEY,
    alturas     INTEGER     NOT NULL DEFAULT 1 CHECK (alturas >= 1),
    nombre_zona VARCHAR(80) NOT NULL,
    FOREIGN KEY (ref) REFERENCES vivienda (ref)
        ON DELETE CASCADE
        ON UPDATE CASCADE,
    FOREIGN KEY (nombre_zona) REFERENCES zona (nombre_zona)
        ON DELETE RESTRICT
        ON UPDATE CASCADE
);

-- 8. Subtipo VILLA (parcela y urbanización)
CREATE TABLE villa (
    ref          VARCHAR(20)   PRIMARY KEY,
    parcela_m2   NUMERIC(9, 2) NOT NULL CHECK (parcela_m2 > 0),
    urbanizacion VARCHAR(120)  NOT NULL,
    FOREIGN KEY (ref) REFERENCES vivienda (ref)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);

-- 9. Subtipo LOCAL comercial (ubicado en una zona)
CREATE TABLE local_comercial (
    ref         VARCHAR(20) PRIMARY KEY,
    nombre_zona VARCHAR(80) NOT NULL,
    FOREIGN KEY (ref) REFERENCES inmueble (ref)
        ON DELETE CASCADE
        ON UPDATE CASCADE,
    FOREIGN KEY (nombre_zona) REFERENCES zona (nombre_zona)
        ON DELETE RESTRICT
        ON UPDATE CASCADE
);

-- 10. Catálogo de tipos de estancia
CREATE TABLE estancia (
    tipo_estancia VARCHAR(50) PRIMARY KEY
);

-- 11. Estancias por vivienda (N:M con cantidad)
CREATE TABLE vivienda_estancia (
    ref_vivienda  VARCHAR(20) NOT NULL,
    tipo_estancia VARCHAR(50) NOT NULL,
    cantidad      INTEGER     NOT NULL CHECK (cantidad > 0),
    PRIMARY KEY (ref_vivienda, tipo_estancia),
    FOREIGN KEY (ref_vivienda) REFERENCES vivienda (ref)
        ON DELETE CASCADE
        ON UPDATE CASCADE,
    FOREIGN KEY (tipo_estancia) REFERENCES estancia (tipo_estancia)
        ON DELETE RESTRICT
        ON UPDATE CASCADE
);

-- 12. Características específicas de viviendas y locales (1FN: multivaluado)
CREATE TABLE inmueble_caracteristica (
    ref_inmueble   VARCHAR(20)  NOT NULL,
    caracteristica VARCHAR(100) NOT NULL,
    PRIMARY KEY (ref_inmueble, caracteristica),
    FOREIGN KEY (ref_inmueble) REFERENCES inmueble (ref)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);

-- 13. Clientes interesados
CREATE TABLE cliente (
    id_cliente INTEGER      PRIMARY KEY,
    nombre     VARCHAR(120) NOT NULL,
    telefono   VARCHAR(20)  NOT NULL
);

-- 14. Visitas realizadas o programadas (N:M inmueble - cliente con fecha/hora)
CREATE TABLE visita (
    ref_inmueble VARCHAR(20) NOT NULL,
    id_cliente   INTEGER     NOT NULL,
    fecha_hora   TIMESTAMP   NOT NULL,
    comentario   TEXT        NULL,
    PRIMARY KEY (ref_inmueble, id_cliente, fecha_hora),
    FOREIGN KEY (ref_inmueble) REFERENCES inmueble (ref)
        ON DELETE CASCADE
        ON UPDATE CASCADE,
    FOREIGN KEY (id_cliente) REFERENCES cliente (id_cliente)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);
