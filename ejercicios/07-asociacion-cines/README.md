# Ejercicio 7: Asociación de Cines

## Enunciado

La asociación de cines de una ciudad necesita un servicio telefónico para consultar la cartelera actual: en qué cines se proyecta una película y el horario de sus pases, qué películas de dibujos animados se proyectan y dónde, qué películas ofrece un cine concreto, etc.

Para cada cine se almacena su nombre, dirección (calle y número), teléfono y tarifas según el día (día del espectador, día del jubilado, festivos y vísperas, etc.). Para cada película se registra su título, director, hasta tres protagonistas, género y clasificación por edades. Además, un cine puede disponer de varias salas que proyectan películas distintas, e incluso proyectar distintas películas en diferentes pases de una misma sala.

## Normalización (1FN, 2FN y 3FN)

- **1FN:** Se eliminan los atributos multivaluados separando las tarifas en `tarifa_cine`, los protagonistas en `protagonista_pelicula` (con `CHECK (orden BETWEEN 1 AND 3)`) y los horarios de proyección en `pase`.
- **2FN:** Todas las tablas poseen claves primarias simples o compuestas sin dependencias funcionales parciales; la estructura multisala se aísla en `sala`.
- **3FN:** Se evitan dependencias transitivas manteniendo los datos propios de `cine` y `pelicula` en sus tablas maestras y relacionándolos a través de `sala` y `pase`.

## Reglas de Integridad Referencial

| Tabla Origen | Clave Ajena | Tabla Referenciada | Acepta Nulos | ON DELETE | ON UPDATE |
| --- | --- | --- | --- | --- | --- |
| `tarifa_cine` | `id_cine` | `cine(id_cine)` | No | `CASCADE` | `CASCADE` |
| `sala` | `id_cine` | `cine(id_cine)` | No | `CASCADE` | `CASCADE` |
| `protagonista_pelicula` | `id_pelicula` | `pelicula(id_pelicula)` | No | `CASCADE` | `CASCADE` |
| `pase` | `id_sala` | `sala(id_sala)` | No | `CASCADE` | `CASCADE` |
| `pase` | `id_pelicula` | `pelicula(id_pelicula)` | No | `RESTRICT` | `CASCADE` |

## Archivos SQL

- Estructura DDL: [estructura.sql](./estructura.sql)
- Datos de prueba y consultas: [operaciones.sql](./operaciones.sql)

## Diagrama Entidad-Relación

```mermaid
erDiagram
    CINE {
        int id_cine PK
        varchar nombre UK
        varchar calle
        varchar numero
        varchar telefono
    }
    TARIFA_CINE {
        int id_tarifa PK
        int id_cine FK
        varchar tipo_dia
        numeric precio
    }
    SALA {
        int id_sala PK
        int id_cine FK
        smallint numero_sala
        int aforo
    }
    PELICULA {
        int id_pelicula PK
        varchar titulo UK
        varchar director
        varchar genero
        varchar clasificacion
    }
    PROTAGONISTA_PELICULA {
        int id_pelicula PK,FK
        smallint orden PK
        varchar nombre_actor
    }
    PASE {
        int id_pase PK
        int id_sala FK
        int id_pelicula FK
        time hora_pase
        boolean es_matinal
    }

    CINE ||--o{ TARIFA_CINE : aplica
    CINE ||--o{ SALA : dispone
    SALA ||--o{ PASE : programa
    PELICULA ||--o{ PASE : proyecta
    PELICULA ||--o{ PROTAGONISTA_PELICULA : protagoniza
```
