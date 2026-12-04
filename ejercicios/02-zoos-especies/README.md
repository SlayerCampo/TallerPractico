# Ejercicio 2: Zoos y Especies Animales

## Enunciado

Se quiere diseñar una base de datos relacional que almacene información relativa a los zoos existentes en el mundo, así como las especies animales que éstos albergan. De cada zoo se conoce el nombre, ciudad y país donde se encuentra, tamaño (en m²) y presupuesto anual. De cada especie animal se almacena el nombre vulgar y nombre científico, familia a la que pertenece y si se encuentra en peligro de extinción. Además, se debe guardar información sobre cada animal que los zoos poseen, como su número de identificación, especie, sexo, año de nacimiento, país de origen y continente.

## Normalización

- **1FN:** Todos los atributos almacenan valores atómicos (sin grupos repetitivos de animales por zoo ni de especies).
- **2FN:** Todas las relaciones emplean claves primarias simples (`nombre_pais`, `id_zoo`, `nombre_cientifico`, `num_identificacion`), garantizando dependencia funcional total.
- **3FN:** La dependencia transitiva `pais_origen -> continente` se elimina separando la entidad `pais`, la cual es referenciada tanto por `zoo` (ubicación) como por `animal` (país de origen).

## Reglas de Integridad Referencial

| Tabla origen | Columna FK | Tabla destino | Acepta NULL | ON DELETE | ON UPDATE | Justificación |
| :--- | :--- | :--- | :---: | :--- | :--- | :--- |
| `zoo` | `nombre_pais` | `pais(nombre_pais)` | No | `RESTRICT` | `CASCADE` | No se puede borrar un país si existen zoológicos ubicados en él. |
| `animal` | `id_zoo` | `zoo(id_zoo)` | No | `RESTRICT` | `CASCADE` | Impide eliminar un zoológico mientras albergue animales registrados. |
| `animal` | `nombre_cientifico` | `especie(nombre_cientifico)` | No | `RESTRICT` | `CASCADE` | Protege el catálogo de especies mientras haya ejemplares asociados. |
| `animal` | `pais_origen` | `pais(nombre_pais)` | No | `RESTRICT` | `CASCADE` | Garantiza la integridad del país y continente de origen de cada animal. |

## Archivos SQL

- Estructura DDL: [estructura.sql](./estructura.sql)
- Datos y consultas DML: [operaciones.sql](./operaciones.sql)

## Diagrama Entidad-Relación

```mermaid
erDiagram
    PAIS {
        varchar nombre_pais PK
        varchar continente
    }

    ZOO {
        int id_zoo PK
        varchar nombre
        varchar ciudad
        varchar nombre_pais FK
        numeric tamano_m2
        numeric presupuesto_anual
    }

    ESPECIE {
        varchar nombre_cientifico PK
        varchar nombre_vulgar UK
        varchar familia
        boolean peligro_extincion
    }

    ANIMAL {
        varchar num_identificacion PK
        int id_zoo FK
        varchar nombre_cientifico FK
        varchar sexo
        int anio_nacimiento
        varchar pais_origen FK
    }

    PAIS ||--o{ ZOO : "ubica"
    PAIS ||--o{ ANIMAL : "origen"
    ZOO ||--o{ ANIMAL : "alberga"
    ESPECIE ||--o{ ANIMAL : "clasifica"
```
