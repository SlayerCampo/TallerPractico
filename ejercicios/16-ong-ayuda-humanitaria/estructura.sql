-- ============================================================================
-- Ejercicio 16: ONG de Ayuda Humanitaria
-- Motor: PostgreSQL 16+ / PGlite
-- Normalización: 3FN
-- ============================================================================

DROP SCHEMA IF EXISTS ej16_ong_ayuda CASCADE;
CREATE SCHEMA ej16_ong_ayuda;
SET search_path TO ej16_ong_ayuda;

-- 1. Sedes de la organización (cada una en una ciudad distinta)
CREATE TABLE sede (
    ciudad    VARCHAR(80)  PRIMARY KEY,
    direccion VARCHAR(200) NOT NULL,
    director  VARCHAR(120) NOT NULL
);

-- 2. Tipos de cuota anual (3FN: separa tipo -> importe_anual para permitir cambios futuros)
CREATE TABLE tipo_cuota (
    tipo          VARCHAR(30)   PRIMARY KEY,
    importe_anual NUMERIC(8, 2) NOT NULL CHECK (importe_anual > 0)
);

-- 3. Socios contribuyentes
CREATE TABLE socio (
    dni         VARCHAR(15)  PRIMARY KEY,
    nombre      VARCHAR(120) NOT NULL,
    direccion   VARCHAR(200) NOT NULL,
    cta_banco   VARCHAR(34)  NOT NULL UNIQUE,
    fecha_pago  DATE         NOT NULL,
    tipo_cuota  VARCHAR(30)  NOT NULL,
    ciudad_sede VARCHAR(80)  NOT NULL,
    FOREIGN KEY (tipo_cuota) REFERENCES tipo_cuota (tipo)
        ON DELETE RESTRICT
        ON UPDATE CASCADE,
    FOREIGN KEY (ciudad_sede) REFERENCES sede (ciudad)
        ON DELETE RESTRICT
        ON UPDATE CASCADE
);

-- 4. Supertipo VOLUNTARIO
CREATE TABLE voluntario (
    dni             VARCHAR(15)  PRIMARY KEY,
    nombre          VARCHAR(120) NOT NULL,
    direccion       VARCHAR(200) NOT NULL,
    tipo_voluntario VARCHAR(20)  NOT NULL CHECK (tipo_voluntario IN ('ADMINISTRATIVO', 'SANITARIO')),
    ciudad_sede     VARCHAR(80)  NOT NULL,
    FOREIGN KEY (ciudad_sede) REFERENCES sede (ciudad)
        ON DELETE RESTRICT
        ON UPDATE CASCADE
);

-- 5. Subtipo VOLUNTARIO_ADMINISTRATIVO
CREATE TABLE voluntario_administrativo (
    dni                 VARCHAR(15) PRIMARY KEY,
    area_administrativa VARCHAR(80) NOT NULL,
    FOREIGN KEY (dni) REFERENCES voluntario (dni)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);

-- 6. Subtipo VOLUNTARIO_SANITARIO
CREATE TABLE voluntario_sanitario (
    dni          VARCHAR(15) PRIMARY KEY,
    profesion    VARCHAR(60) NOT NULL,
    disponible   BOOLEAN     NOT NULL DEFAULT TRUE,
    num_trabajos INTEGER     NOT NULL DEFAULT 0 CHECK (num_trabajos >= 0),
    FOREIGN KEY (dni) REFERENCES voluntario (dni)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);

-- 7. Supertipo ENVÍO
CREATE TABLE envio (
    codigo       VARCHAR(25)  PRIMARY KEY,
    destino      VARCHAR(150) NOT NULL,
    fecha_salida DATE         NOT NULL,
    tipo_envio   VARCHAR(20)  NOT NULL CHECK (tipo_envio IN ('HUMANITARIO', 'ALIMENTOS', 'MEDICAMENTOS'))
);

-- 8. Sedes que organizan cada envío (N:M)
CREATE TABLE sede_envio (
    ciudad_sede  VARCHAR(80) NOT NULL,
    codigo_envio VARCHAR(25) NOT NULL,
    PRIMARY KEY (ciudad_sede, codigo_envio),
    FOREIGN KEY (ciudad_sede) REFERENCES sede (ciudad)
        ON DELETE RESTRICT
        ON UPDATE CASCADE,
    FOREIGN KEY (codigo_envio) REFERENCES envio (codigo)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);

-- 9. Subtipo ENVÍO HUMANITARIO
CREATE TABLE envio_humanitario (
    codigo_envio VARCHAR(25) PRIMARY KEY,
    FOREIGN KEY (codigo_envio) REFERENCES envio (codigo)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);

-- 10. Subtipo ENVÍO DE ALIMENTOS (ayuda material)
CREATE TABLE envio_alimentos (
    codigo_envio VARCHAR(25) PRIMARY KEY,
    FOREIGN KEY (codigo_envio) REFERENCES envio (codigo)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);

-- 11. Subtipo ENVÍO DE MEDICAMENTOS (ayuda material)
CREATE TABLE envio_medicamentos (
    codigo_envio VARCHAR(25) PRIMARY KEY,
    FOREIGN KEY (codigo_envio) REFERENCES envio (codigo)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);

-- 12. Composición de equipo por profesión en envíos humanitarios
CREATE TABLE envio_humanitario_equipo (
    codigo_envio VARCHAR(25) NOT NULL,
    profesion    VARCHAR(60) NOT NULL,
    cantidad     INTEGER     NOT NULL CHECK (cantidad > 0),
    PRIMARY KEY (codigo_envio, profesion),
    FOREIGN KEY (codigo_envio) REFERENCES envio_humanitario (codigo_envio)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);

-- 13. Voluntarios sanitarios asignados a envíos humanitarios (N:M)
CREATE TABLE envio_humanitario_voluntario (
    codigo_envio  VARCHAR(25) NOT NULL,
    dni_sanitario VARCHAR(15) NOT NULL,
    PRIMARY KEY (codigo_envio, dni_sanitario),
    FOREIGN KEY (codigo_envio) REFERENCES envio_humanitario (codigo_envio)
        ON DELETE CASCADE
        ON UPDATE CASCADE,
    FOREIGN KEY (dni_sanitario) REFERENCES voluntario_sanitario (dni)
        ON DELETE RESTRICT
        ON UPDATE CASCADE
);

-- 14. Detalle de alimentos enviados (toneladas por alimento)
CREATE TABLE detalle_envio_alimento (
    codigo_envio VARCHAR(25)   NOT NULL,
    alimento     VARCHAR(80)   NOT NULL,
    toneladas    NUMERIC(8, 2) NOT NULL CHECK (toneladas > 0),
    PRIMARY KEY (codigo_envio, alimento),
    FOREIGN KEY (codigo_envio) REFERENCES envio_alimentos (codigo_envio)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);

-- 15. Detalle de medicamentos enviados (unidades por medicina)
CREATE TABLE detalle_envio_medicamento (
    codigo_envio VARCHAR(25) NOT NULL,
    medicina     VARCHAR(80) NOT NULL,
    unidades     INTEGER     NOT NULL CHECK (unidades > 0),
    PRIMARY KEY (codigo_envio, medicina),
    FOREIGN KEY (codigo_envio) REFERENCES envio_medicamentos (codigo_envio)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);
