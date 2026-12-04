DROP SCHEMA IF EXISTS ej11_centro_salud CASCADE;
CREATE SCHEMA ej11_centro_salud;
SET search_path TO ej11_centro_salud;

CREATE TABLE personal (
    nif VARCHAR(15) PRIMARY KEY,
    nombre VARCHAR(120) NOT NULL,
    direccion VARCHAR(200) NOT NULL,
    telefono VARCHAR(20) NOT NULL,
    poblacion VARCHAR(80) NOT NULL,
    provincia VARCHAR(80) NOT NULL,
    codigo_postal VARCHAR(10) NOT NULL,
    num_ss VARCHAR(20) NOT NULL UNIQUE,
    rol_personal VARCHAR(15) NOT NULL CHECK (rol_personal IN ('MEDICO', 'EMPLEADO'))
);

CREATE TABLE medico (
    nif VARCHAR(15) PRIMARY KEY,
    num_colegiado VARCHAR(20) NOT NULL UNIQUE,
    tipo_medico VARCHAR(15) NOT NULL CHECK (tipo_medico IN ('TITULAR', 'INTERINO', 'SUSTITUTO')),
    CONSTRAINT fk_medico_personal FOREIGN KEY (nif)
        REFERENCES personal (nif)
        ON DELETE CASCADE ON UPDATE CASCADE
);

CREATE TABLE empleado (
    nif VARCHAR(15) PRIMARY KEY,
    categoria VARCHAR(30) NOT NULL CHECK (
        categoria IN ('ATS', 'ATS_ZONA', 'AUXILIAR_ENFERMERIA', 'CELADOR', 'ADMINISTRATIVO')
    ),
    CONSTRAINT fk_empleado_personal FOREIGN KEY (nif)
        REFERENCES personal (nif)
        ON DELETE CASCADE ON UPDATE CASCADE
);

CREATE TABLE horario_consulta (
    id_horario SERIAL PRIMARY KEY,
    nif_medico VARCHAR(15) NOT NULL,
    dia_semana VARCHAR(15) NOT NULL CHECK (
        dia_semana IN ('LUNES', 'MARTES', 'MIERCOLES', 'JUEVES', 'VIERNES', 'SABADO', 'DOMINGO')
    ),
    hora_inicio TIME NOT NULL,
    hora_fin TIME NOT NULL,
    CONSTRAINT ck_horario_rango CHECK (hora_fin > hora_inicio),
    CONSTRAINT uq_horario_medico_dia_ini UNIQUE (nif_medico, dia_semana, hora_inicio),
    CONSTRAINT fk_horario_medico FOREIGN KEY (nif_medico)
        REFERENCES medico (nif)
        ON DELETE CASCADE ON UPDATE CASCADE
);

CREATE TABLE sustitucion (
    id_sustitucion SERIAL PRIMARY KEY,
    nif_medico VARCHAR(15) NOT NULL,
    fecha_alta DATE NOT NULL,
    fecha_baja DATE,
    CONSTRAINT ck_sustitucion_fechas CHECK (fecha_baja IS NULL OR fecha_baja >= fecha_alta),
    CONSTRAINT uq_sustitucion_medico_alta UNIQUE (nif_medico, fecha_alta),
    CONSTRAINT fk_sustitucion_medico FOREIGN KEY (nif_medico)
        REFERENCES medico (nif)
        ON DELETE CASCADE ON UPDATE CASCADE
);

CREATE TABLE vacacion (
    id_vacacion SERIAL PRIMARY KEY,
    nif_personal VARCHAR(15) NOT NULL,
    fecha_inicio DATE NOT NULL,
    fecha_fin DATE NOT NULL,
    estado VARCHAR(15) NOT NULL CHECK (estado IN ('PLANIFICADA', 'DISFRUTADA')),
    CONSTRAINT ck_vacacion_fechas CHECK (fecha_fin >= fecha_inicio),
    CONSTRAINT uq_vacacion_personal_inicio UNIQUE (nif_personal, fecha_inicio),
    CONSTRAINT fk_vacacion_personal FOREIGN KEY (nif_personal)
        REFERENCES personal (nif)
        ON DELETE CASCADE ON UPDATE CASCADE
);

CREATE TABLE paciente (
    nif VARCHAR(15) PRIMARY KEY,
    nombre VARCHAR(120) NOT NULL,
    direccion VARCHAR(200) NOT NULL,
    telefono VARCHAR(20) NOT NULL,
    codigo_postal VARCHAR(10) NOT NULL,
    num_ss VARCHAR(20) NOT NULL UNIQUE,
    nif_medico VARCHAR(15) NOT NULL,
    CONSTRAINT fk_paciente_medico FOREIGN KEY (nif_medico)
        REFERENCES medico (nif)
        ON DELETE RESTRICT ON UPDATE CASCADE
);
