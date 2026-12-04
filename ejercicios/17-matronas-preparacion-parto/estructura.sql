-- ============================================================================
-- Ejercicio 17: Matronas y Clases de Preparación al Parto
-- Motor: PostgreSQL 16+ / PGlite
-- Normalización: 3FN
-- ============================================================================

DROP SCHEMA IF EXISTS ej17_matronas CASCADE;
CREATE SCHEMA ej17_matronas;
SET search_path TO ej17_matronas;

-- 1. Matronas de la Seguridad Social
CREATE TABLE matrona (
    nombre          VARCHAR(120) PRIMARY KEY,
    centro_atencion VARCHAR(120) NOT NULL
);

-- 2. Horario semanal de consulta de cada matrona (1FN: atributo multivaluado)
CREATE TABLE horario_matrona (
    nombre_matrona VARCHAR(120) NOT NULL,
    dia_semana     VARCHAR(15)  NOT NULL CHECK (dia_semana IN ('Lunes', 'Martes', 'Miércoles', 'Jueves', 'Viernes', 'Sábado')),
    hora_inicio    TIME         NOT NULL,
    hora_fin       TIME         NOT NULL,
    PRIMARY KEY (nombre_matrona, dia_semana, hora_inicio),
    CHECK (hora_fin > hora_inicio),
    FOREIGN KEY (nombre_matrona) REFERENCES matrona (nombre)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);

-- 3. Centros de salud asignados a cada matrona (N:1 -> cada centro lo lleva 1 matrona)
CREATE TABLE centro_salud (
    nombre         VARCHAR(120) PRIMARY KEY,
    direccion      VARCHAR(200) NOT NULL,
    nombre_matrona VARCHAR(120) NOT NULL,
    FOREIGN KEY (nombre_matrona) REFERENCES matrona (nombre)
        ON DELETE RESTRICT
        ON UPDATE CASCADE
);

-- 4. Subtipo PROFESORA (especialización parcial de MATRONA: no todas imparten clases)
CREATE TABLE matrona_profesora (
    nombre_matrona VARCHAR(120) PRIMARY KEY,
    FOREIGN KEY (nombre_matrona) REFERENCES matrona (nombre)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);

-- 5. Clases de preparación al parto (1:1 con matrona_profesora, 1 hora semanal en centro distinto)
CREATE TABLE clase_preparacion (
    centro_clase        VARCHAR(120) PRIMARY KEY,
    nombre_profesora    VARCHAR(120) NOT NULL UNIQUE,
    dia_semana          VARCHAR(15)  NOT NULL CHECK (dia_semana IN ('Lunes', 'Martes', 'Miércoles', 'Jueves', 'Viernes', 'Sábado')),
    hora_inicio         TIME         NOT NULL,
    tiene_gimnasio      BOOLEAN      NOT NULL DEFAULT TRUE,
    tiene_audiovisuales BOOLEAN      NOT NULL DEFAULT TRUE,
    FOREIGN KEY (nombre_profesora) REFERENCES matrona_profesora (nombre_matrona)
        ON DELETE RESTRICT
        ON UPDATE CASCADE
);

-- 6. Mujeres embarazadas (adscritas a un centro de salud)
CREATE TABLE embarazada (
    num_ss       VARCHAR(25)  PRIMARY KEY,
    nombre       VARCHAR(120) NOT NULL,
    direccion    VARCHAR(200) NOT NULL,
    edad         INTEGER      NOT NULL CHECK (edad BETWEEN 14 AND 60),
    num_hijos    INTEGER      NOT NULL DEFAULT 0 CHECK (num_hijos >= 0),
    fecha_alta   DATE         NOT NULL,
    semana_alta  INTEGER      NOT NULL CHECK (semana_alta BETWEEN 1 AND 42),
    centro_salud VARCHAR(120) NOT NULL,
    FOREIGN KEY (centro_salud) REFERENCES centro_salud (nombre)
        ON DELETE RESTRICT
        ON UPDATE CASCADE
);

-- 7. Hoja de asistencia a clases de preparación al parto (N:M con fecha, a partir de semana 30)
CREATE TABLE asistencia_clase (
    num_ss                 VARCHAR(25)  NOT NULL,
    centro_clase           VARCHAR(120) NOT NULL,
    fecha                  DATE         NOT NULL,
    semana_gestacion_clase INTEGER      NOT NULL CHECK (semana_gestacion_clase BETWEEN 30 AND 42),
    PRIMARY KEY (num_ss, centro_clase, fecha),
    FOREIGN KEY (num_ss) REFERENCES embarazada (num_ss)
        ON DELETE CASCADE
        ON UPDATE CASCADE,
    FOREIGN KEY (centro_clase) REFERENCES clase_preparacion (centro_clase)
        ON DELETE RESTRICT
        ON UPDATE CASCADE
);
