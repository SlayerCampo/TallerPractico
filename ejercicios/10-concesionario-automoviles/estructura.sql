DROP SCHEMA IF EXISTS ej10_concesionario CASCADE;
CREATE SCHEMA ej10_concesionario;
SET search_path TO ej10_concesionario;

CREATE TABLE modelo (
    id_modelo SERIAL PRIMARY KEY,
    marca VARCHAR(60) NOT NULL,
    nombre_modelo VARCHAR(80) NOT NULL,
    precio_base NUMERIC(12, 2) NOT NULL CHECK (precio_base > 0),
    descuento NUMERIC(5, 2) NOT NULL DEFAULT 0 CHECK (descuento >= 0 AND descuento <= 50),
    potencia_fiscal NUMERIC(5, 2) NOT NULL CHECK (potencia_fiscal > 0),
    cilindrada INT NOT NULL CHECK (cilindrada > 0),
    combustible VARCHAR(30) NOT NULL,
    CONSTRAINT uq_modelo_marca_nombre UNIQUE (marca, nombre_modelo)
);

CREATE TABLE equipamiento (
    id_equipamiento SERIAL PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL UNIQUE,
    descripcion VARCHAR(200) NOT NULL
);

CREATE TABLE modelo_equipamiento (
    id_modelo INT NOT NULL,
    id_equipamiento INT NOT NULL,
    tipo VARCHAR(10) NOT NULL CHECK (tipo IN ('SERIE', 'EXTRA')),
    precio_extra NUMERIC(10, 2) NOT NULL DEFAULT 0,
    PRIMARY KEY (id_modelo, id_equipamiento),
    CONSTRAINT ck_modelo_equip_precio CHECK (
        (tipo = 'SERIE' AND precio_extra = 0) OR
        (tipo = 'EXTRA' AND precio_extra > 0)
    ),
    CONSTRAINT fk_me_modelo FOREIGN KEY (id_modelo)
        REFERENCES modelo (id_modelo)
        ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT fk_me_equipamiento FOREIGN KEY (id_equipamiento)
        REFERENCES equipamiento (id_equipamiento)
        ON DELETE RESTRICT ON UPDATE CASCADE
);

CREATE TABLE servicio_oficial (
    nif VARCHAR(15) PRIMARY KEY,
    nombre VARCHAR(120) NOT NULL,
    domicilio VARCHAR(200) NOT NULL,
    telefono VARCHAR(20) NOT NULL
);

CREATE TABLE vendedor (
    nif VARCHAR(15) PRIMARY KEY,
    nombre VARCHAR(120) NOT NULL,
    domicilio VARCHAR(200) NOT NULL,
    telefono VARCHAR(20) NOT NULL
);

CREATE TABLE automovil (
    num_bastidor VARCHAR(25) PRIMARY KEY,
    id_modelo INT NOT NULL,
    ubicacion_tipo VARCHAR(20) NOT NULL CHECK (ubicacion_tipo IN ('CONCESIONARIO', 'SERVICIO_OFICIAL', 'ENTREGADO')),
    nif_servicio_ubicacion VARCHAR(15),
    matricula VARCHAR(15) UNIQUE,
    origen VARCHAR(10) NOT NULL CHECK (origen IN ('STOCK', 'FABRICA')),
    CONSTRAINT ck_automovil_ubicacion CHECK (
        (ubicacion_tipo = 'SERVICIO_OFICIAL' AND nif_servicio_ubicacion IS NOT NULL) OR
        (ubicacion_tipo <> 'SERVICIO_OFICIAL' AND nif_servicio_ubicacion IS NULL)
    ),
    CONSTRAINT fk_automovil_modelo FOREIGN KEY (id_modelo)
        REFERENCES modelo (id_modelo)
        ON DELETE RESTRICT ON UPDATE CASCADE,
    CONSTRAINT fk_automovil_servicio FOREIGN KEY (nif_servicio_ubicacion)
        REFERENCES servicio_oficial (nif)
        ON DELETE SET NULL ON UPDATE CASCADE
);

CREATE TABLE venta (
    id_venta SERIAL PRIMARY KEY,
    num_bastidor VARCHAR(25) NOT NULL UNIQUE,
    nif_vendedor VARCHAR(15),
    nif_servicio_oficial VARCHAR(15),
    precio_cobrado NUMERIC(12, 2) NOT NULL CHECK (precio_cobrado > 0),
    modo_pago VARCHAR(15) NOT NULL CHECK (modo_pago IN ('CONTADO', 'FINANCIERA')),
    fecha_venta DATE NOT NULL,
    fecha_entrega DATE NOT NULL,
    CONSTRAINT ck_venta_fechas CHECK (fecha_entrega >= fecha_venta),
    CONSTRAINT ck_venta_canal CHECK (
        (nif_vendedor IS NOT NULL AND nif_servicio_oficial IS NULL) OR
        (nif_vendedor IS NULL AND nif_servicio_oficial IS NOT NULL)
    ),
    CONSTRAINT fk_venta_automovil FOREIGN KEY (num_bastidor)
        REFERENCES automovil (num_bastidor)
        ON DELETE RESTRICT ON UPDATE CASCADE,
    CONSTRAINT fk_venta_vendedor FOREIGN KEY (nif_vendedor)
        REFERENCES vendedor (nif)
        ON DELETE RESTRICT ON UPDATE CASCADE,
    CONSTRAINT fk_venta_servicio FOREIGN KEY (nif_servicio_oficial)
        REFERENCES servicio_oficial (nif)
        ON DELETE RESTRICT ON UPDATE CASCADE
);

CREATE TABLE venta_extra (
    id_venta INT NOT NULL,
    id_equipamiento INT NOT NULL,
    precio_aplicado NUMERIC(10, 2) NOT NULL CHECK (precio_aplicado > 0),
    PRIMARY KEY (id_venta, id_equipamiento),
    CONSTRAINT fk_ve_venta FOREIGN KEY (id_venta)
        REFERENCES venta (id_venta)
        ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT fk_ve_equipamiento FOREIGN KEY (id_equipamiento)
        REFERENCES equipamiento (id_equipamiento)
        ON DELETE RESTRICT ON UPDATE CASCADE
);
