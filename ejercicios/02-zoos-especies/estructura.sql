DROP SCHEMA IF EXISTS ej02_zoos CASCADE;
CREATE SCHEMA ej02_zoos;
SET search_path TO ej02_zoos;

-- =============================================================================
-- Ejercicio 2: Zoos y Especies Animales
-- Modelo relacional normalizado en 3FN
-- =============================================================================

CREATE TABLE pais (
    nombre_pais VARCHAR(80) PRIMARY KEY,
    continente  VARCHAR(40) NOT NULL
                CHECK (continente IN ('África', 'América', 'Asia', 'Europa', 'Oceanía', 'Antártida'))
);

CREATE TABLE zoo (
    id_zoo            INT           PRIMARY KEY,
    nombre            VARCHAR(120)  NOT NULL,
    ciudad            VARCHAR(80)   NOT NULL,
    nombre_pais       VARCHAR(80)   NOT NULL
                      REFERENCES pais(nombre_pais)
                      ON DELETE RESTRICT
                      ON UPDATE CASCADE,
    tamano_m2         NUMERIC(12,2) NOT NULL CHECK (tamano_m2 > 0),
    presupuesto_anual NUMERIC(14,2) NOT NULL CHECK (presupuesto_anual >= 0),
    CONSTRAINT uq_zoo_ubicacion UNIQUE (nombre, ciudad, nombre_pais)
);

CREATE TABLE especie (
    nombre_cientifico VARCHAR(120) PRIMARY KEY,
    nombre_vulgar     VARCHAR(100) NOT NULL UNIQUE,
    familia           VARCHAR(80)  NOT NULL,
    peligro_extincion BOOLEAN      NOT NULL DEFAULT FALSE
);

CREATE TABLE animal (
    num_identificacion VARCHAR(30)  PRIMARY KEY,
    id_zoo             INT          NOT NULL
                       REFERENCES zoo(id_zoo)
                       ON DELETE RESTRICT
                       ON UPDATE CASCADE,
    nombre_cientifico  VARCHAR(120) NOT NULL
                       REFERENCES especie(nombre_cientifico)
                       ON DELETE RESTRICT
                       ON UPDATE CASCADE,
    sexo               CHAR(1)      NOT NULL CHECK (sexo IN ('M', 'H')),
    anio_nacimiento    INT          NOT NULL CHECK (anio_nacimiento BETWEEN 1900 AND 2026),
    pais_origen        VARCHAR(80)  NOT NULL
                       REFERENCES pais(nombre_pais)
                       ON DELETE RESTRICT
                       ON UPDATE CASCADE
);
