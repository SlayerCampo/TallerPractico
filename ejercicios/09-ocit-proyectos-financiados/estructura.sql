DROP SCHEMA IF EXISTS ej09_ocit_proyectos CASCADE;
CREATE SCHEMA ej09_ocit_proyectos;
SET search_path TO ej09_ocit_proyectos;

CREATE TABLE organismo (
    nombre VARCHAR(120) PRIMARY KEY,
    direccion VARCHAR(200) NOT NULL,
    poblacion VARCHAR(80) NOT NULL,
    codigo_postal VARCHAR(10) NOT NULL,
    telefono VARCHAR(20) NOT NULL
);

CREATE TABLE convocatoria (
    id_convocatoria SERIAL PRIMARY KEY,
    nombre_organismo VARCHAR(120) NOT NULL,
    programa VARCHAR(100) NOT NULL,
    numero VARCHAR(30) NOT NULL,
    fecha_publicacion DATE NOT NULL,
    fecha_limite DATE NOT NULL,
    web VARCHAR(200) NOT NULL,
    boe_dogv VARCHAR(50) NOT NULL,
    fecha_resolucion DATE,
    CONSTRAINT uq_convocatoria_prog_num_fecha UNIQUE (programa, numero, fecha_publicacion),
    CONSTRAINT ck_convocatoria_fechas CHECK (fecha_limite >= fecha_publicacion),
    CONSTRAINT ck_convocatoria_resol CHECK (fecha_resolucion IS NULL OR fecha_resolucion >= fecha_limite),
    CONSTRAINT fk_convocatoria_organismo FOREIGN KEY (nombre_organismo)
        REFERENCES organismo (nombre)
        ON DELETE RESTRICT ON UPDATE CASCADE
);

CREATE TABLE departamento (
    id_departamento SERIAL PRIMARY KEY,
    nombre VARCHAR(120) NOT NULL UNIQUE,
    id_director INT UNIQUE
);

CREATE TABLE area (
    id_area SERIAL PRIMARY KEY,
    nombre VARCHAR(120) NOT NULL UNIQUE,
    id_departamento INT NOT NULL,
    CONSTRAINT fk_area_departamento FOREIGN KEY (id_departamento)
        REFERENCES departamento (id_departamento)
        ON DELETE RESTRICT ON UPDATE CASCADE
);

CREATE TABLE grupo (
    id_grupo SERIAL PRIMARY KEY,
    nombre VARCHAR(120) NOT NULL UNIQUE,
    id_responsable INT UNIQUE
);

CREATE TABLE investigador (
    id_investigador SERIAL PRIMARY KEY,
    nombre VARCHAR(120) NOT NULL,
    id_area INT NOT NULL,
    id_grupo INT NOT NULL,
    CONSTRAINT fk_investigador_area FOREIGN KEY (id_area)
        REFERENCES area (id_area)
        ON DELETE RESTRICT ON UPDATE CASCADE,
    CONSTRAINT fk_investigador_grupo FOREIGN KEY (id_grupo)
        REFERENCES grupo (id_grupo)
        ON DELETE RESTRICT ON UPDATE CASCADE
);

ALTER TABLE departamento
    ADD CONSTRAINT fk_departamento_director FOREIGN KEY (id_director)
        REFERENCES investigador (id_investigador)
        ON DELETE SET NULL ON UPDATE CASCADE;

ALTER TABLE grupo
    ADD CONSTRAINT fk_grupo_responsable FOREIGN KEY (id_responsable)
        REFERENCES investigador (id_investigador)
        ON DELETE SET NULL ON UPDATE CASCADE;

CREATE TABLE solicitud (
    id_solicitud SERIAL PRIMARY KEY,
    titulo VARCHAR(200) NOT NULL UNIQUE,
    id_convocatoria INT NOT NULL,
    id_investigador_principal INT NOT NULL,
    fecha_presentacion DATE NOT NULL,
    aprobada BOOLEAN,
    importe NUMERIC(12, 2) NOT NULL CHECK (importe > 0),
    fecha_inicio DATE NOT NULL,
    fecha_fin DATE NOT NULL,
    duracion_meses INT NOT NULL CHECK (duracion_meses > 0),
    num_registro VARCHAR(30) NOT NULL UNIQUE,
    CONSTRAINT ck_solicitud_fechas CHECK (fecha_fin > fecha_inicio),
    CONSTRAINT fk_solicitud_convocatoria FOREIGN KEY (id_convocatoria)
        REFERENCES convocatoria (id_convocatoria)
        ON DELETE RESTRICT ON UPDATE CASCADE,
    CONSTRAINT fk_solicitud_ip FOREIGN KEY (id_investigador_principal)
        REFERENCES investigador (id_investigador)
        ON DELETE RESTRICT ON UPDATE CASCADE
);

CREATE TABLE participacion (
    id_solicitud INT NOT NULL,
    id_investigador INT NOT NULL,
    horas_semana NUMERIC(4, 1) NOT NULL CHECK (horas_semana > 0 AND horas_semana <= 40),
    PRIMARY KEY (id_solicitud, id_investigador),
    CONSTRAINT fk_participacion_solicitud FOREIGN KEY (id_solicitud)
        REFERENCES solicitud (id_solicitud)
        ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT fk_participacion_investigador FOREIGN KEY (id_investigador)
        REFERENCES investigador (id_investigador)
        ON DELETE RESTRICT ON UPDATE CASCADE
);
