# Ejercicio 5: Compañía Aérea

## Enunciado

Se desea almacenar la información de una compañía aérea en una base de datos relacional. La compañía cuenta con tres recursos principales: aviones, pilotos y miembros de tripulación. De cada piloto se registra su código, nombre y horas de vuelo, mientras que de cada miembro de tripulación se registra su código y nombre. Todos los pilotos y miembros de tripulación tienen una base a la que regresan tras finalizar su jornada.

Cada vuelo posee un número de vuelo asociado a un origen, un destino y una hora determinada (por ejemplo, `IB-8830` de Palma a Alicante a las 13:50). De cada vuelo ya realizado o programado para los próximos tres meses se debe conocer la fecha, el avión asignado, el piloto y todos los miembros de la tripulación. Cada avión se identifica por un código, tiene un tipo (por ejemplo, `BOEING-747`) y una base donde recibe mantenimiento periódico.

## Normalización (1FN, 2FN y 3FN)

- **1FN:** Todos los atributos son atómicos. La lista variable de miembros de tripulación que participan en cada vuelo se modela en la tabla asociativa `tripulacion_vuelo`.
- **2FN:** La jerarquía total y exclusiva de `persona` se descompone en los subtipos `piloto` y `miembro_tripulacion`, evitando columnas nulas y dependencias parciales.
- **3FN:** Se separa `ruta_vuelo` de `vuelo` porque `num_vuelo` determina funcionalmente `origen`, `destino` y `hora_salida`, eliminando la redundancia entre múltiples fechas del mismo número de vuelo.

## Reglas de Integridad Referencial

| Tabla Origen | Clave Ajena | Tabla Referenciada | Acepta Nulos | ON DELETE | ON UPDATE |
| --- | --- | --- | --- | --- | --- |
| `persona` | `codigo_base` | `base(codigo_base)` | No | `RESTRICT` | `CASCADE` |
| `piloto` | `codigo_persona` | `persona(codigo_persona)` | No | `CASCADE` | `CASCADE` |
| `miembro_tripulacion` | `codigo_persona` | `persona(codigo_persona)` | No | `CASCADE` | `CASCADE` |
| `avion` | `codigo_base_mant` | `base(codigo_base)` | No | `RESTRICT` | `CASCADE` |
| `vuelo` | `num_vuelo` | `ruta_vuelo(num_vuelo)` | No | `RESTRICT` | `CASCADE` |
| `vuelo` | `codigo_avion` | `avion(codigo_avion)` | No | `RESTRICT` | `CASCADE` |
| `vuelo` | `codigo_piloto` | `piloto(codigo_persona)` | No | `RESTRICT` | `CASCADE` |
| `tripulacion_vuelo` | `id_vuelo` | `vuelo(id_vuelo)` | No | `CASCADE` | `CASCADE` |
| `tripulacion_vuelo` | `codigo_miembro` | `miembro_tripulacion(codigo_persona)` | No | `RESTRICT` | `CASCADE` |

## Archivos SQL

- Estructura DDL: [estructura.sql](./estructura.sql)
- Datos de prueba y consultas: [operaciones.sql](./operaciones.sql)

## Diagrama Entidad-Relación

```mermaid
erDiagram
    BASE {
        varchar codigo_base PK
        varchar nombre UK
        varchar ciudad
        varchar pais
    }
    PERSONA {
        varchar codigo_persona PK
        varchar nombre
        varchar tipo_persona
        varchar codigo_base FK
    }
    PILOTO {
        varchar codigo_persona PK,FK
        numeric horas_vuelo
    }
    MIEMBRO_TRIPULACION {
        varchar codigo_persona PK,FK
        varchar rol_cabina
    }
    AVION {
        varchar codigo_avion PK
        varchar tipo
        varchar codigo_base_mant FK
    }
    RUTA_VUELO {
        varchar num_vuelo PK
        varchar origen
        varchar destino
        time hora_salida
    }
    VUELO {
        int id_vuelo PK
        varchar num_vuelo FK
        date fecha
        varchar codigo_avion FK
        varchar codigo_piloto FK
        varchar estado
    }
    TRIPULACION_VUELO {
        int id_vuelo PK,FK
        varchar codigo_miembro PK,FK
    }

    BASE ||--o{ PERSONA : regreso
    BASE ||--o{ AVION : mantenimiento
    PERSONA ||--o| PILOTO : especializa
    PERSONA ||--o| MIEMBRO_TRIPULACION : especializa
    RUTA_VUELO ||--o{ VUELO : programa
    AVION ||--o{ VUELO : opera
    PILOTO ||--o{ VUELO : pilota
    VUELO ||--o{ TRIPULACION_VUELO : asigna
    MIEMBRO_TRIPULACION ||--o{ TRIPULACION_VUELO : participa
```
