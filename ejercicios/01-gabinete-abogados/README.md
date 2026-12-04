# Ejercicio 1: Gabinete de Abogados

## Enunciado

Se quiere diseñar una base de datos relacional para almacenar información sobre los asuntos que lleva un gabinete de abogados. Cada asunto tiene un número de expediente que lo identifica y corresponde a un solo cliente. Del asunto se debe almacenar el período (fecha de inicio y fecha de archivo o finalización), su estado (en trámite, archivado, etc.), así como los datos personales del cliente al que pertenece (DNI, nombre, dirección, etc.). Algunos asuntos son llevados por uno o varios procuradores, de los que nos interesa también los datos personales.

## Normalización

- **1FN:** Todos los atributos son atómicos y monovaluados. La relación muchos a muchos entre asuntos y procuradores se resuelve mediante la tabla `asunto_procurador`, evitando columnas repetitivas.
- **2FN:** Todas las tablas con clave simple cumplen 2FN de forma directa. En `asunto_procurador` (clave compuesta `num_expediente, dni_procurador`), el atributo `fecha_asignacion` depende de la clave completa.
- **3FN:** No existen dependencias transitivas; los datos personales de `cliente` y `procurador` están separados en sus propias tablas y referenciados únicamente por su clave primaria (`dni`).

## Reglas de Integridad Referencial

| Tabla origen | Columna FK | Tabla destino | Acepta NULL | ON DELETE | ON UPDATE | Justificación |
| :--- | :--- | :--- | :---: | :--- | :--- | :--- |
| `asunto` | `dni_cliente` | `cliente(dni)` | No | `RESTRICT` | `CASCADE` | Impide borrar un cliente mientras conserve expedientes históricos registrados. |
| `asunto_procurador` | `num_expediente` | `asunto(num_expediente)` | No | `CASCADE` | `CASCADE` | Si se elimina un expediente, se eliminan automáticamente sus asignaciones. |
| `asunto_procurador` | `dni_procurador` | `procurador(dni)` | No | `RESTRICT` | `CASCADE` | Impide eliminar un procurador mientras figure asignado a algún asunto. |

## Archivos SQL

- Estructura DDL: [estructura.sql](./estructura.sql)
- Datos y consultas DML: [operaciones.sql](./operaciones.sql)

## Diagrama Entidad-Relación

```mermaid
erDiagram
    CLIENTE {
        varchar dni PK
        varchar nombre
        varchar apellidos
        varchar direccion
        varchar telefono
        varchar email UK
    }

    ASUNTO {
        varchar num_expediente PK
        date fecha_inicio
        date fecha_fin
        varchar estado
        varchar descripcion
        varchar dni_cliente FK
    }

    PROCURADOR {
        varchar dni PK
        varchar nombre
        varchar apellidos
        varchar direccion
        varchar telefono
        varchar num_colegiado UK
    }

    ASUNTO_PROCURADOR {
        varchar num_expediente PK, FK
        varchar dni_procurador PK, FK
        date fecha_asignacion
    }

    CLIENTE ||--o{ ASUNTO : "pertenece"
    ASUNTO ||--o{ ASUNTO_PROCURADOR : "llevado_por"
    PROCURADOR ||--o{ ASUNTO_PROCURADOR : "interviene"
```
