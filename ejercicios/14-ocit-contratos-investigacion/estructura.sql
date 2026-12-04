-- ============================================================================
-- Ejercicio 14: OCIT - Contratos de Investigación
-- Motor: PostgreSQL 16+ / PGlite
-- Normalización: 3FN
-- ============================================================================

DROP SCHEMA IF EXISTS ej14_ocit_contratos CASCADE;
CREATE SCHEMA ej14_ocit_contratos;
SET search_path TO ej14_ocit_contratos;

-- 1. Unidades de gestión económica de la universidad
CREATE TABLE unidad_gestion (
    nombre      VARCHAR(120) PRIMARY KEY,
    responsable VARCHAR(120) NOT NULL,
    telefono    VARCHAR(20)  NOT NULL
);

-- 2. Departamentos universitarios (cada uno asignado a una unidad de gestión)
CREATE TABLE departamento (
    nombre         VARCHAR(150) PRIMARY KEY,
    unidad_gestion VARCHAR(120) NOT NULL,
    FOREIGN KEY (unidad_gestion) REFERENCES unidad_gestion (nombre)
        ON DELETE RESTRICT
        ON UPDATE CASCADE
);

-- 3. Grupos de investigación
CREATE TABLE grupo_investigacion (
    nombre       VARCHAR(150) PRIMARY KEY,
    departamento VARCHAR(150) NOT NULL,
    FOREIGN KEY (departamento) REFERENCES departamento (nombre)
        ON DELETE RESTRICT
        ON UPDATE CASCADE
);

-- 4. Organismos públicos promotores de convocatorias
CREATE TABLE organismo (
    nombre    VARCHAR(150) PRIMARY KEY,
    direccion VARCHAR(200) NOT NULL,
    poblacion VARCHAR(100) NOT NULL,
    cp        VARCHAR(10)  NOT NULL,
    telefono  VARCHAR(20)  NOT NULL
);

-- 5. Convocatorias de ayudas públicas
CREATE TABLE convocatoria (
    numero    VARCHAR(30)  NOT NULL,
    programa  VARCHAR(120) NOT NULL,
    fecha     DATE         NOT NULL,
    f_lim     DATE         NOT NULL,
    web       VARCHAR(255) NOT NULL,
    boe_dogv  VARCHAR(60)  NOT NULL,
    f_resol   DATE         NULL,
    organismo VARCHAR(150) NOT NULL,
    PRIMARY KEY (numero, programa),
    CHECK (f_lim >= fecha),
    CHECK (f_resol IS NULL OR f_resol >= f_lim),
    FOREIGN KEY (organismo) REFERENCES organismo (nombre)
        ON DELETE RESTRICT
        ON UPDATE CASCADE
);

-- 6. Solicitudes de proyectos a convocatorias públicas
CREATE TABLE solicitud (
    titulo         VARCHAR(200)   PRIMARY KEY,
    f_present      DATE           NOT NULL,
    f_ini          DATE           NOT NULL,
    f_fin          DATE           NOT NULL,
    duracion_meses INTEGER        NOT NULL CHECK (duracion_meses > 0),
    importe        NUMERIC(12, 2) NOT NULL CHECK (importe > 0),
    num_reg        VARCHAR(40)    NOT NULL UNIQUE,
    num_conv       VARCHAR(30)    NOT NULL,
    prog_conv      VARCHAR(120)   NOT NULL,
    aprobada       BOOLEAN        NOT NULL DEFAULT FALSE,
    grupo_inv      VARCHAR(150)   NOT NULL,
    CHECK (f_fin > f_ini),
    FOREIGN KEY (num_conv, prog_conv) REFERENCES convocatoria (numero, programa)
        ON DELETE RESTRICT
        ON UPDATE CASCADE,
    FOREIGN KEY (grupo_inv) REFERENCES grupo_investigacion (nombre)
        ON DELETE RESTRICT
        ON UPDATE CASCADE
);

-- 7. Empresas contratantes de investigación
CREATE TABLE empresa (
    nif                 VARCHAR(15)  PRIMARY KEY,
    nombre              VARCHAR(150) NOT NULL UNIQUE,
    tipo_empresa        VARCHAR(40)  NOT NULL CHECK (tipo_empresa IN ('SA', 'SL', 'Cooperativa', 'Fundación', 'Pública')),
    sector              VARCHAR(100) NOT NULL,
    direccion           VARCHAR(200) NOT NULL,
    telefono            VARCHAR(20)  NOT NULL,
    poblacion           VARCHAR(100) NOT NULL,
    cp                  VARCHAR(10)  NOT NULL,
    persona_responsable VARCHAR(120) NOT NULL
);

-- 8. Fichero unificado de contratos (solicitudes aprobadas + contratos con empresas)
CREATE TABLE contrato (
    codigo           VARCHAR(30)    PRIMARY KEY,
    titulo           VARCHAR(200)   NOT NULL,
    f_ini            DATE           NOT NULL,
    f_fin            DATE           NOT NULL,
    importe          NUMERIC(12, 2) NOT NULL CHECK (importe > 0),
    tipo_iva         NUMERIC(5, 2)  NOT NULL CHECK (tipo_iva >= 0 AND tipo_iva <= 100),
    grupo_inv        VARCHAR(150)   NOT NULL,
    tipo_contrato    VARCHAR(20)    NOT NULL CHECK (tipo_contrato IN ('PROYECTO_PUBLICO', 'CONTRATO_EMPRESA')),
    titulo_solicitud VARCHAR(200)   NULL UNIQUE,
    nif_empresa      VARCHAR(15)    NULL,
    CHECK (f_fin > f_ini),
    CHECK (
        (tipo_contrato = 'PROYECTO_PUBLICO' AND titulo_solicitud IS NOT NULL AND nif_empresa IS NULL)
        OR
        (tipo_contrato = 'CONTRATO_EMPRESA' AND nif_empresa IS NOT NULL AND titulo_solicitud IS NULL)
    ),
    FOREIGN KEY (grupo_inv) REFERENCES grupo_investigacion (nombre)
        ON DELETE RESTRICT
        ON UPDATE CASCADE,
    FOREIGN KEY (titulo_solicitud) REFERENCES solicitud (titulo)
        ON DELETE RESTRICT
        ON UPDATE CASCADE,
    FOREIGN KEY (nif_empresa) REFERENCES empresa (nif)
        ON DELETE RESTRICT
        ON UPDATE CASCADE
);
