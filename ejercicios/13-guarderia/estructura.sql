-- ============================================================================
-- Ejercicio 13: Guardería Infantil
-- Motor: PostgreSQL 16+ / PGlite
-- Normalización: 3FN
-- ============================================================================

DROP SCHEMA IF EXISTS ej13_guarderia CASCADE;
CREATE SCHEMA ej13_guarderia;
SET search_path TO ej13_guarderia;

-- 1. Personas (familiares, conocidos autorizados y pagadores)
CREATE TABLE persona (
    dni         VARCHAR(15)  PRIMARY KEY,
    nombre      VARCHAR(120) NOT NULL,
    direccion   VARCHAR(200) NOT NULL
);

-- 2. Teléfonos de contacto de cada persona (1FN: atributo multivaluado)
CREATE TABLE persona_telefono (
    dni_persona VARCHAR(15) NOT NULL,
    telefono    VARCHAR(20) NOT NULL,
    es_principal BOOLEAN    NOT NULL DEFAULT FALSE,
    PRIMARY KEY (dni_persona, telefono),
    FOREIGN KEY (dni_persona) REFERENCES persona (dni)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);

-- 3. Pagadores (subtipo de persona que abona el coste mensual)
CREATE TABLE pagador (
    dni_persona      VARCHAR(15) PRIMARY KEY,
    cuenta_corriente VARCHAR(34) NOT NULL UNIQUE,
    FOREIGN KEY (dni_persona) REFERENCES persona (dni)
        ON DELETE RESTRICT
        ON UPDATE CASCADE
);

-- 4. Niños matriculados en la guardería
CREATE TABLE nino (
    num_matricula      INTEGER       PRIMARY KEY,
    nombre             VARCHAR(120)  NOT NULL,
    fecha_nacimiento   DATE          NOT NULL,
    fecha_ingreso      DATE          NOT NULL,
    fecha_baja         DATE          NULL,
    cuota_fija_mensual NUMERIC(8, 2) NOT NULL CHECK (cuota_fija_mensual > 0),
    dni_pagador        VARCHAR(15)   NOT NULL,
    CHECK (fecha_ingreso >= fecha_nacimiento),
    CHECK (fecha_baja IS NULL OR fecha_baja >= fecha_ingreso),
    FOREIGN KEY (dni_pagador) REFERENCES pagador (dni_persona)
        ON DELETE RESTRICT
        ON UPDATE CASCADE
);

-- 5. Personas autorizadas para recoger a cada niño (N:M con relación)
CREATE TABLE autorizacion_recogida (
    num_matricula INTEGER     NOT NULL,
    dni_persona   VARCHAR(15) NOT NULL,
    relacion      VARCHAR(60) NOT NULL,
    PRIMARY KEY (num_matricula, dni_persona),
    FOREIGN KEY (num_matricula) REFERENCES nino (num_matricula)
        ON DELETE CASCADE
        ON UPDATE CASCADE,
    FOREIGN KEY (dni_persona) REFERENCES persona (dni)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);

-- 6. Menús diarios de la guardería
CREATE TABLE menu (
    num_menu      INTEGER       PRIMARY KEY,
    descripcion   VARCHAR(150)  NOT NULL,
    precio_diario NUMERIC(6, 2) NOT NULL CHECK (precio_diario > 0)
);

-- 7. Platos disponibles
CREATE TABLE plato (
    nombre_plato VARCHAR(100) PRIMARY KEY,
    tipo_plato   VARCHAR(20)  NOT NULL CHECK (tipo_plato IN ('Primero', 'Segundo', 'Postre'))
);

-- 8. Ingredientes
CREATE TABLE ingrediente (
    nombre_ingrediente VARCHAR(80) PRIMARY KEY,
    es_alergeno        BOOLEAN     NOT NULL DEFAULT FALSE
);

-- 9. Composición de menús (N:M menú - plato)
CREATE TABLE menu_plato (
    num_menu     INTEGER      NOT NULL,
    nombre_plato VARCHAR(100) NOT NULL,
    PRIMARY KEY (num_menu, nombre_plato),
    FOREIGN KEY (num_menu) REFERENCES menu (num_menu)
        ON DELETE CASCADE
        ON UPDATE CASCADE,
    FOREIGN KEY (nombre_plato) REFERENCES plato (nombre_plato)
        ON DELETE RESTRICT
        ON UPDATE CASCADE
);

-- 10. Composición de platos (N:M plato - ingrediente)
CREATE TABLE plato_ingrediente (
    nombre_plato       VARCHAR(100)  NOT NULL,
    nombre_ingrediente VARCHAR(80)   NOT NULL,
    cantidad_gr        NUMERIC(6, 2) NOT NULL CHECK (cantidad_gr > 0),
    PRIMARY KEY (nombre_plato, nombre_ingrediente),
    FOREIGN KEY (nombre_plato) REFERENCES plato (nombre_plato)
        ON DELETE CASCADE
        ON UPDATE CASCADE,
    FOREIGN KEY (nombre_ingrediente) REFERENCES ingrediente (nombre_ingrediente)
        ON DELETE RESTRICT
        ON UPDATE CASCADE
);

-- 11. Alergias registradas por niño (N:M niño - ingrediente)
CREATE TABLE alergia_nino (
    num_matricula      INTEGER     NOT NULL,
    nombre_ingrediente VARCHAR(80) NOT NULL,
    nivel_gravedad     VARCHAR(20) NOT NULL CHECK (nivel_gravedad IN ('Leve', 'Moderada', 'Grave')),
    PRIMARY KEY (num_matricula, nombre_ingrediente),
    FOREIGN KEY (num_matricula) REFERENCES nino (num_matricula)
        ON DELETE CASCADE
        ON UPDATE CASCADE,
    FOREIGN KEY (nombre_ingrediente) REFERENCES ingrediente (nombre_ingrediente)
        ON DELETE RESTRICT
        ON UPDATE CASCADE
);

-- 12. Registro diario de comidas consumidas por cada niño
CREATE TABLE consumo_diario (
    num_matricula INTEGER NOT NULL,
    fecha         DATE    NOT NULL,
    num_menu      INTEGER NOT NULL,
    PRIMARY KEY (num_matricula, fecha),
    FOREIGN KEY (num_matricula) REFERENCES nino (num_matricula)
        ON DELETE CASCADE
        ON UPDATE CASCADE,
    FOREIGN KEY (num_menu) REFERENCES menu (num_menu)
        ON DELETE RESTRICT
        ON UPDATE CASCADE
);
