DROP SCHEMA IF EXISTS ej01_abogados CASCADE;
CREATE SCHEMA ej01_abogados;
SET search_path TO ej01_abogados;

-- =============================================================================
-- Ejercicio 1: Gabinete de Abogados
-- Modelo relacional normalizado en 3FN
-- =============================================================================

CREATE TABLE cliente (
    dni         VARCHAR(15)  PRIMARY KEY,
    nombre      VARCHAR(100) NOT NULL,
    apellidos   VARCHAR(120) NOT NULL,
    direccion   VARCHAR(200) NOT NULL,
    telefono    VARCHAR(20)  NOT NULL,
    email       VARCHAR(120) UNIQUE
);

CREATE TABLE procurador (
    dni             VARCHAR(15)  PRIMARY KEY,
    nombre          VARCHAR(100) NOT NULL,
    apellidos       VARCHAR(120) NOT NULL,
    direccion       VARCHAR(200) NOT NULL,
    telefono        VARCHAR(20)  NOT NULL,
    num_colegiado   VARCHAR(25)  NOT NULL UNIQUE
);

CREATE TABLE asunto (
    num_expediente  VARCHAR(30)  PRIMARY KEY,
    fecha_inicio    DATE         NOT NULL,
    fecha_fin       DATE,
    estado          VARCHAR(30)  NOT NULL
                    CHECK (estado IN ('En trámite', 'Archivado', 'Pendiente', 'Suspendido')),
    descripcion     VARCHAR(255) NOT NULL,
    dni_cliente     VARCHAR(15)  NOT NULL
                    REFERENCES cliente(dni)
                    ON DELETE RESTRICT
                    ON UPDATE CASCADE,
    CONSTRAINT chk_asunto_fechas
        CHECK (fecha_fin IS NULL OR fecha_fin >= fecha_inicio)
);

CREATE TABLE asunto_procurador (
    num_expediente    VARCHAR(30) NOT NULL
                      REFERENCES asunto(num_expediente)
                      ON DELETE CASCADE
                      ON UPDATE CASCADE,
    dni_procurador    VARCHAR(15) NOT NULL
                      REFERENCES procurador(dni)
                      ON DELETE RESTRICT
                      ON UPDATE CASCADE,
    fecha_asignacion  DATE        NOT NULL,
    PRIMARY KEY (num_expediente, dni_procurador)
);
