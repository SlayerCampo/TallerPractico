# Ejercicio 15: Agencia Inmobiliaria

## Enunciado
Una agencia inmobiliaria con varias oficinas gestiona inmuebles en venta, en alquiler o ambos. Cada inmueble tiene una referencia única, superficie en m², dirección, precio de venta y/o alquiler, propietario (nombre y teléfono) y, si la agencia dispone de llaves, la oficina donde se custodian.

Los inmuebles se especializan en **viviendas** (pisos nuevos, pisos de ocasión, casas y villas) y **locales comerciales**. De pisos, casas y locales se registra la zona del mapa de la ciudad; de las villas, el tamaño de la parcela y la urbanización. Las viviendas registran cuántas estancias poseen de cada tipo (habitaciones, baños, cocinas, etc.) y tanto viviendas como locales almacenan sus características específicas. Además, se registran las visitas de los clientes con fecha, hora y comentario.

## Archivos del ejercicio
- Esquema DDL: [estructura.sql](./estructura.sql)
- Datos de prueba y consultas: [operaciones.sql](./operaciones.sql)

## Normalización (1FN, 2FN, 3FN)
- **1FN**: Los atributos multivaluados de características y estancias se normalizan en `inmueble_caracteristica` y `vivienda_estancia`.
- **2FN**: En las tablas con clave primaria compuesta (`vivienda_estancia`, `inmueble_caracteristica`, `visita`), los atributos no clave (`cantidad`, `comentario`) dependen de la clave primaria completa.
- **3FN**: La jerarquía de especialización (`inmueble` -> `vivienda` -> `piso` / `casa` / `villa` y `local_comercial`) elimina atributos nulos dependientes del tipo, y las tablas `oficina`, `zona` y `propietario` eliminan repeticiones y dependencias transitivas.

## Reglas de Integridad Referencial

| Tabla origen | Clave ajena | Tabla referenciada | Acepta NULL | ON DELETE | ON UPDATE |
| :--- | :--- | :--- | :---: | :--- | :--- |
| `inmueble` | `id_propietario` | `propietario(id_propietario)` | No | `RESTRICT` | `CASCADE` |
| `inmueble` | `oficina_llaves` | `oficina(nombre_oficina)` | Sí | `SET NULL` | `CASCADE` |
| `vivienda` | `ref` | `inmueble(ref)` | No | `CASCADE` | `CASCADE` |
| `piso` | `ref` | `vivienda(ref)` | No | `CASCADE` | `CASCADE` |
| `piso` | `nombre_zona` | `zona(nombre_zona)` | No | `RESTRICT` | `CASCADE` |
| `casa` | `ref` | `vivienda(ref)` | No | `CASCADE` | `CASCADE` |
| `casa` | `nombre_zona` | `zona(nombre_zona)` | No | `RESTRICT` | `CASCADE` |
| `villa` | `ref` | `vivienda(ref)` | No | `CASCADE` | `CASCADE` |
| `local_comercial` | `ref` | `inmueble(ref)` | No | `CASCADE` | `CASCADE` |
| `local_comercial` | `nombre_zona` | `zona(nombre_zona)` | No | `RESTRICT` | `CASCADE` |
| `vivienda_estancia` | `ref_vivienda` | `vivienda(ref)` | No | `CASCADE` | `CASCADE` |
| `vivienda_estancia` | `tipo_estancia` | `estancia(tipo_estancia)` | No | `RESTRICT` | `CASCADE` |
| `inmueble_caracteristica` | `ref_inmueble` | `inmueble(ref)` | No | `CASCADE` | `CASCADE` |
| `visita` | `ref_inmueble` | `inmueble(ref)` | No | `CASCADE` | `CASCADE` |
| `visita` | `id_cliente` | `cliente(id_cliente)` | No | `CASCADE` | `CASCADE` |

## Diagrama Entidad-Relación

```mermaid
erDiagram
    OFICINA {
        varchar nombre_oficina PK
        varchar direccion
        varchar telefono
    }
    ZONA {
        varchar nombre_zona PK
        varchar descripcion
    }
    PROPIETARIO {
        int id_propietario PK
        varchar nombre
        varchar telefono
    }
    INMUEBLE {
        varchar ref PK
        numeric m2
        varchar direccion
        numeric precio_venta
        numeric precio_alquiler
        varchar tipo_inmueble
        int id_propietario FK
        varchar oficina_llaves FK
    }
    VIVIENDA {
        varchar ref PK,FK
        varchar subtipo_vivienda
    }
    PISO {
        varchar ref PK,FK
        varchar estado_piso
        varchar nombre_zona FK
    }
    CASA {
        varchar ref PK,FK
        int alturas
        varchar nombre_zona FK
    }
    VILLA {
        varchar ref PK,FK
        numeric parcela_m2
        varchar urbanizacion
    }
    LOCAL_COMERCIAL {
        varchar ref PK,FK
        varchar nombre_zona FK
    }
    ESTANCIA {
        varchar tipo_estancia PK
    }
    VIVIENDA_ESTANCIA {
        varchar ref_vivienda PK,FK
        varchar tipo_estancia PK,FK
        int cantidad
    }
    INMUEBLE_CARACTERISTICA {
        varchar ref_inmueble PK,FK
        varchar caracteristica PK
    }
    CLIENTE {
        int id_cliente PK
        varchar nombre
        varchar telefono
    }
    VISITA {
        varchar ref_inmueble PK,FK
        int id_cliente PK,FK
        timestamp fecha_hora PK
        text comentario
    }

    PROPIETARIO ||--|{ INMUEBLE : "posee"
    OFICINA ||--o{ INMUEBLE : "custodia_llaves"
    INMUEBLE ||--o| VIVIENDA : "es_vivienda"
    INMUEBLE ||--o| LOCAL_COMERCIAL : "es_local"
    VIVIENDA ||--o| PISO : "es_piso"
    VIVIENDA ||--o| CASA : "es_casa"
    VIVIENDA ||--o| VILLA : "es_villa"
    ZONA ||--o{ PISO : "ubica"
    ZONA ||--o{ CASA : "ubica"
    ZONA ||--o{ LOCAL_COMERCIAL : "ubica"
    VIVIENDA ||--|{ VIVIENDA_ESTANCIA : "consta_de"
    ESTANCIA ||--o{ VIVIENDA_ESTANCIA : "tipo"
    INMUEBLE ||--o{ INMUEBLE_CARACTERISTICA : "presenta"
    INMUEBLE ||--o{ VISITA : "recibe"
    CLIENTE ||--o{ VISITA : "realiza"
```
