# Ejercicio 12: Publicidad en Emisoras de Radio

## Enunciado

Una empresa de publicidad necesita controlar los patrocinadores presentes en la programación semanal de emisoras de radio. Las emisoras tienen NIF, nombre, dirección postal, director y una banda hertziana exclusiva dentro de su provincia, pudiendo asociarse en cadenas de radio cuya sede central es una de sus emisoras (con director propio) y que pertenecen a empresas de medios de comunicación. Cada programa de radio (de ámbito de cadena o local de una emisora) se emite en una o más franjas horarias y puede incluir publicidad de distintos patrocinadores identificados por su número de contrato, calculándose el coste semanal a partir de los segundos por semana y el precio por segundo del programa.

## Archivos del ejercicio

- Esquema DDL: [estructura.sql](./estructura.sql)
- Datos y consultas: [operaciones.sql](./operaciones.sql)

## Normalización (1FN, 2FN y 3FN)

- **1FN:** Se separan las múltiples franjas horarias por programa (`franja_horaria`) y las inserciones publicitarias (`publicidad_programa`) en filas atómicas.
- **2FN:** En `publicidad_programa`, `segundos_semana` depende de la clave compuesta `(nombre_programa, num_contrato)`; los atributos del patrocinador y el precio por segundo del programa se mantienen en sus respectivas tablas.
- **3FN:** Se eliminan dependencias transitivas separando `empresa_medios`, `cadena_radio` y `emisora`, y omitiendo el almacenamiento del coste semanal derivado (`segundos_semana * precio_segundo`).

## Reglas de integridad referencial

| Tabla hija | Columna FK | Tabla padre | Admite NULL | ON DELETE | ON UPDATE |
| --- | --- | --- | --- | --- | --- |
| `cadena_radio` | `nif_empresa_medios` | `empresa_medios` | No | `RESTRICT` | `CASCADE` |
| `cadena_radio` | `nif_emisora_sede` | `emisora` | Sí | `SET NULL` | `CASCADE` |
| `emisora` | `nombre_cadena` | `cadena_radio` | Sí | `SET NULL` | `CASCADE` |
| `programa` | `nombre_cadena` | `cadena_radio` | Sí | `CASCADE` | `CASCADE` |
| `programa` | `nif_emisora` | `emisora` | Sí | `CASCADE` | `CASCADE` |
| `franja_horaria` | `nombre_programa` | `programa` | No | `CASCADE` | `CASCADE` |
| `publicidad_programa` | `nombre_programa` | `programa` | No | `CASCADE` | `CASCADE` |
| `publicidad_programa` | `num_contrato` | `patrocinador` | No | `CASCADE` | `CASCADE` |

## Diagrama Entidad-Relación

```mermaid
erDiagram
    EMPRESA_MEDIOS {
        varchar nif PK
        varchar nombre UK
        varchar director
        varchar direccion_postal
    }
    CADENA_RADIO {
        varchar nombre_cadena PK
        varchar director_cadena
        varchar nif_empresa_medios FK
        varchar nif_emisora_sede UK, FK
    }
    EMISORA {
        varchar nif PK
        varchar nombre
        varchar direccion_postal
        varchar provincia UK
        varchar director
        varchar banda_hertziana UK
        varchar nombre_cadena FK
    }
    PROGRAMA {
        varchar nombre_programa PK
        varchar responsable
        numeric precio_segundo
        varchar ambito
        varchar nombre_cadena FK
        varchar nif_emisora FK
    }
    FRANJA_HORARIA {
        int id_franja PK
        varchar nombre_programa FK
        varchar dia_semana
        time hora_inicio
        int duracion_minutos
    }
    PATROCINADOR {
        varchar num_contrato PK
        varchar nombre
        int duracion_meses
        numeric importe_contrato
    }
    PUBLICIDAD_PROGRAMA {
        varchar nombre_programa PK, FK
        varchar num_contrato PK, FK
        int segundos_semana
    }

    EMPRESA_MEDIOS ||--|{ CADENA_RADIO : controla
    CADENA_RADIO |o--o{ EMISORA : agrupa
    EMISORA |o--o| CADENA_RADIO : sede_central
    CADENA_RADIO |o--o{ PROGRAMA : emite_en_cadena
    EMISORA |o--o{ PROGRAMA : emite_local
    PROGRAMA ||--|{ FRANJA_HORARIA : programa
    PROGRAMA ||--o{ PUBLICIDAD_PROGRAMA : inserta
    PATROCINADOR ||--o{ PUBLICIDAD_PROGRAMA : contrata
```
