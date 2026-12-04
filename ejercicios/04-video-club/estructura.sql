DROP SCHEMA IF EXISTS ej04_video_club CASCADE;
CREATE SCHEMA ej04_video_club;
SET search_path TO ej04_video_club;

-- =============================================================================
-- Ejercicio 4: Vídeo Club
-- Modelo relacional normalizado en 3FN basado en el esquema conceptual
-- =============================================================================

CREATE TABLE director (
    nombre VARCHAR(120) PRIMARY KEY
);

CREATE TABLE actor (
    nombre VARCHAR(120) PRIMARY KEY
);

CREATE TABLE genero (
    nombre VARCHAR(60) PRIMARY KEY
);

CREATE TABLE pelicula (
    titulo          VARCHAR(150) PRIMARY KEY,
    nombre_director VARCHAR(120) NOT NULL
                    REFERENCES director(nombre)
                    ON DELETE RESTRICT
                    ON UPDATE CASCADE,
    nombre_genero   VARCHAR(60)  NOT NULL
                    REFERENCES genero(nombre)
                    ON DELETE RESTRICT
                    ON UPDATE CASCADE
);

CREATE TABLE pelicula_actor (
    titulo_pelicula VARCHAR(150) NOT NULL
                    REFERENCES pelicula(titulo)
                    ON DELETE CASCADE
                    ON UPDATE CASCADE,
    nombre_actor    VARCHAR(120) NOT NULL
                    REFERENCES actor(nombre)
                    ON DELETE RESTRICT
                    ON UPDATE CASCADE,
    PRIMARY KEY (titulo_pelicula, nombre_actor)
);

CREATE TABLE cinta (
    numero          INT          PRIMARY KEY CHECK (numero > 0),
    titulo_pelicula VARCHAR(150) NOT NULL
                    REFERENCES pelicula(titulo)
                    ON DELETE RESTRICT
                    ON UPDATE CASCADE
);

CREATE TABLE socio (
    codigo    INT          PRIMARY KEY CHECK (codigo > 0),
    nombre    VARCHAR(120) NOT NULL,
    direccion VARCHAR(200) NOT NULL,
    telefono  VARCHAR(20)  NOT NULL
);

CREATE TABLE prestamo_actual (
    num_cinta      INT  PRIMARY KEY
                   REFERENCES cinta(numero)
                   ON DELETE RESTRICT
                   ON UPDATE CASCADE,
    codigo_socio   INT  NOT NULL
                   REFERENCES socio(codigo)
                   ON DELETE RESTRICT
                   ON UPDATE CASCADE,
    fecha_prestamo DATE NOT NULL
);

CREATE TABLE prestamo_finalizado (
    codigo_socio     INT  NOT NULL
                     REFERENCES socio(codigo)
                     ON DELETE RESTRICT
                     ON UPDATE CASCADE,
    num_cinta        INT  NOT NULL
                     REFERENCES cinta(numero)
                     ON DELETE RESTRICT
                     ON UPDATE CASCADE,
    fecha_prestamo   DATE NOT NULL,
    fecha_devolucion DATE NOT NULL,
    PRIMARY KEY (codigo_socio, num_cinta, fecha_prestamo),
    CONSTRAINT chk_prestamo_fechas
        CHECK (fecha_devolucion >= fecha_prestamo)
);

CREATE TABLE lista_espera (
    titulo_pelicula VARCHAR(150) NOT NULL
                    REFERENCES pelicula(titulo)
                    ON DELETE CASCADE
                    ON UPDATE CASCADE,
    codigo_socio    INT          NOT NULL
                    REFERENCES socio(codigo)
                    ON DELETE CASCADE
                    ON UPDATE CASCADE,
    fecha_registro  TIMESTAMP    NOT NULL,
    PRIMARY KEY (titulo_pelicula, codigo_socio)
);

CREATE TABLE socio_director_fav (
    codigo_socio    INT          NOT NULL
                    REFERENCES socio(codigo)
                    ON DELETE CASCADE
                    ON UPDATE CASCADE,
    nombre_director VARCHAR(120) NOT NULL
                    REFERENCES director(nombre)
                    ON DELETE CASCADE
                    ON UPDATE CASCADE,
    PRIMARY KEY (codigo_socio, nombre_director)
);

CREATE TABLE socio_actor_fav (
    codigo_socio INT          NOT NULL
                 REFERENCES socio(codigo)
                 ON DELETE CASCADE
                 ON UPDATE CASCADE,
    nombre_actor VARCHAR(120) NOT NULL
                 REFERENCES actor(nombre)
                 ON DELETE CASCADE
                 ON UPDATE CASCADE,
    PRIMARY KEY (codigo_socio, nombre_actor)
);

CREATE TABLE socio_genero_fav (
    codigo_socio  INT         NOT NULL
                  REFERENCES socio(codigo)
                  ON DELETE CASCADE
                  ON UPDATE CASCADE,
    nombre_genero VARCHAR(60) NOT NULL
                  REFERENCES genero(nombre)
                  ON DELETE CASCADE
                  ON UPDATE CASCADE,
    PRIMARY KEY (codigo_socio, nombre_genero)
);
