DROP SCHEMA IF EXISTS ej03_club_nautico CASCADE;
CREATE SCHEMA ej03_club_nautico;
SET search_path TO ej03_club_nautico;

-- =============================================================================
-- Ejercicio 3: Club Náutico
-- Modelo relacional normalizado en 3FN
-- =============================================================================

CREATE TABLE persona (
    dni       VARCHAR(15)  PRIMARY KEY,
    nombre    VARCHAR(100) NOT NULL,
    apellidos VARCHAR(120) NOT NULL,
    telefono  VARCHAR(20)  NOT NULL,
    direccion VARCHAR(200) NOT NULL
);

CREATE TABLE socio (
    num_socio  INT         PRIMARY KEY CHECK (num_socio > 0),
    dni        VARCHAR(15) NOT NULL UNIQUE
               REFERENCES persona(dni)
               ON DELETE RESTRICT
               ON UPDATE CASCADE,
    fecha_alta DATE        NOT NULL
);

CREATE TABLE barco (
    matricula    VARCHAR(25)   PRIMARY KEY,
    nombre       VARCHAR(100)  NOT NULL,
    num_amarre   INT           NOT NULL UNIQUE CHECK (num_amarre > 0),
    cuota_amarre NUMERIC(10,2) NOT NULL CHECK (cuota_amarre > 0),
    num_socio    INT           NOT NULL
                 REFERENCES socio(num_socio)
                 ON DELETE RESTRICT
                 ON UPDATE CASCADE
);

CREATE TABLE salida (
    id_salida         INT          PRIMARY KEY CHECK (id_salida > 0),
    matricula_barco   VARCHAR(25)  NOT NULL
                      REFERENCES barco(matricula)
                      ON DELETE CASCADE
                      ON UPDATE CASCADE,
    dni_patron        VARCHAR(15)  NOT NULL
                      REFERENCES persona(dni)
                      ON DELETE RESTRICT
                      ON UPDATE CASCADE,
    fecha_hora_salida TIMESTAMP    NOT NULL,
    destino           VARCHAR(150) NOT NULL,
    CONSTRAINT uq_salida_barco_fecha UNIQUE (matricula_barco, fecha_hora_salida)
);
