DROP SCHEMA IF EXISTS ej12_radio_publicidad CASCADE;
CREATE SCHEMA ej12_radio_publicidad;
SET search_path TO ej12_radio_publicidad;

CREATE TABLE empresa_medios (
    nif VARCHAR(15) PRIMARY KEY,
    nombre VARCHAR(120) NOT NULL UNIQUE,
    director VARCHAR(120) NOT NULL,
    direccion_postal VARCHAR(200) NOT NULL
);

CREATE TABLE cadena_radio (
    nombre_cadena VARCHAR(100) PRIMARY KEY,
    director_cadena VARCHAR(120) NOT NULL,
    nif_empresa_medios VARCHAR(15) NOT NULL,
    nif_emisora_sede VARCHAR(15) UNIQUE,
    CONSTRAINT fk_cadena_empresa FOREIGN KEY (nif_empresa_medios)
        REFERENCES empresa_medios (nif)
        ON DELETE RESTRICT ON UPDATE CASCADE
);

CREATE TABLE emisora (
    nif VARCHAR(15) PRIMARY KEY,
    nombre VARCHAR(120) NOT NULL,
    direccion_postal VARCHAR(200) NOT NULL,
    provincia VARCHAR(80) NOT NULL,
    director VARCHAR(120) NOT NULL,
    banda_hertziana VARCHAR(30) NOT NULL,
    nombre_cadena VARCHAR(100),
    CONSTRAINT uq_emisora_provincia_banda UNIQUE (provincia, banda_hertziana),
    CONSTRAINT fk_emisora_cadena FOREIGN KEY (nombre_cadena)
        REFERENCES cadena_radio (nombre_cadena)
        ON DELETE SET NULL ON UPDATE CASCADE
);

ALTER TABLE cadena_radio
    ADD CONSTRAINT fk_cadena_emisora_sede FOREIGN KEY (nif_emisora_sede)
        REFERENCES emisora (nif)
        ON DELETE SET NULL ON UPDATE CASCADE;

CREATE TABLE programa (
    nombre_programa VARCHAR(120) PRIMARY KEY,
    responsable VARCHAR(120) NOT NULL,
    precio_segundo NUMERIC(10, 2) NOT NULL CHECK (precio_segundo > 0),
    ambito VARCHAR(10) NOT NULL CHECK (ambito IN ('CADENA', 'LOCAL')),
    nombre_cadena VARCHAR(100),
    nif_emisora VARCHAR(15),
    CONSTRAINT ck_programa_ambito CHECK (
        (ambito = 'CADENA' AND nombre_cadena IS NOT NULL AND nif_emisora IS NULL) OR
        (ambito = 'LOCAL' AND nif_emisora IS NOT NULL AND nombre_cadena IS NULL)
    ),
    CONSTRAINT fk_programa_cadena FOREIGN KEY (nombre_cadena)
        REFERENCES cadena_radio (nombre_cadena)
        ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT fk_programa_emisora FOREIGN KEY (nif_emisora)
        REFERENCES emisora (nif)
        ON DELETE CASCADE ON UPDATE CASCADE
);

CREATE TABLE franja_horaria (
    id_franja SERIAL PRIMARY KEY,
    nombre_programa VARCHAR(120) NOT NULL,
    dia_semana VARCHAR(15) NOT NULL CHECK (
        dia_semana IN ('LUNES', 'MARTES', 'MIERCOLES', 'JUEVES', 'VIERNES', 'SABADO', 'DOMINGO')
    ),
    hora_inicio TIME NOT NULL,
    duracion_minutos INT NOT NULL CHECK (duracion_minutos > 0 AND duracion_minutos <= 720),
    CONSTRAINT uq_franja_programa_dia_hora UNIQUE (nombre_programa, dia_semana, hora_inicio),
    CONSTRAINT fk_franja_programa FOREIGN KEY (nombre_programa)
        REFERENCES programa (nombre_programa)
        ON DELETE CASCADE ON UPDATE CASCADE
);

CREATE TABLE patrocinador (
    num_contrato VARCHAR(30) PRIMARY KEY,
    nombre VARCHAR(120) NOT NULL,
    duracion_meses INT NOT NULL CHECK (duracion_meses > 0),
    importe_contrato NUMERIC(12, 2) NOT NULL CHECK (importe_contrato > 0)
);

CREATE TABLE publicidad_programa (
    nombre_programa VARCHAR(120) NOT NULL,
    num_contrato VARCHAR(30) NOT NULL,
    segundos_semana INT NOT NULL CHECK (segundos_semana > 0),
    PRIMARY KEY (nombre_programa, num_contrato),
    CONSTRAINT fk_pub_programa FOREIGN KEY (nombre_programa)
        REFERENCES programa (nombre_programa)
        ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT fk_pub_patrocinador FOREIGN KEY (num_contrato)
        REFERENCES patrocinador (num_contrato)
        ON DELETE CASCADE ON UPDATE CASCADE
);
