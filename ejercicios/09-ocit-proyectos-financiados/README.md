# Ejercicio 9: OCIT - Proyectos Financiados

## Enunciado

La OCIT de la UJI requiere una base de datos relacional para gestionar las convocatorias de ayudas públicas a proyectos de investigación, los organismos promotores, las solicitudes presentadas por los grupos de investigación y la participación de los investigadores con sus horas semanales de dedicación. Además, debe reflejar la estructura universitaria de departamentos (con su director), áreas de conocimiento, investigadores y grupos de investigación (con su investigador responsable).

## Archivos del ejercicio

- Esquema DDL: [estructura.sql](./estructura.sql)
- Datos y consultas: [operaciones.sql](./operaciones.sql)

## Normalización (1FN, 2FN y 3FN)

- **1FN:** Se eliminan grupos repetitivos y atributos multivaluados; los investigadores participantes y sus horas semanales por solicitud se modelan en la tabla `participacion`.
- **2FN:** Todas las columnas no clave dependen de la totalidad de la clave primaria. En `participacion`, `horas_semana` depende de `(id_solicitud, id_investigador)` y los atributos de la convocatoria residen exclusivamente en `convocatoria`.
- **3FN:** Se suprimen dependencias transitivas separando `organismo` de `convocatoria`, `departamento` de `area` y evitando almacenar el departamento dentro de `grupo` o `solicitud` (ya que se deriva del investigador responsable/principal y su área).

## Reglas de integridad referencial

| Tabla hija | Columna FK | Tabla padre | Admite NULL | ON DELETE | ON UPDATE |
| --- | --- | --- | --- | --- | --- |
| `convocatoria` | `nombre_organismo` | `organismo` | No | `RESTRICT` | `CASCADE` |
| `departamento` | `id_director` | `investigador` | Sí | `SET NULL` | `CASCADE` |
| `area` | `id_departamento` | `departamento` | No | `RESTRICT` | `CASCADE` |
| `grupo` | `id_responsable` | `investigador` | Sí | `SET NULL` | `CASCADE` |
| `investigador` | `id_area` | `area` | No | `RESTRICT` | `CASCADE` |
| `investigador` | `id_grupo` | `grupo` | No | `RESTRICT` | `CASCADE` |
| `solicitud` | `id_convocatoria` | `convocatoria` | No | `RESTRICT` | `CASCADE` |
| `solicitud` | `id_investigador_principal` | `investigador` | No | `RESTRICT` | `CASCADE` |
| `participacion` | `id_solicitud` | `solicitud` | No | `CASCADE` | `CASCADE` |
| `participacion` | `id_investigador` | `investigador` | No | `RESTRICT` | `CASCADE` |

## Diagrama Entidad-Relación

```mermaid
erDiagram
    ORGANISMO {
        varchar nombre PK
        varchar direccion
        varchar poblacion
        varchar codigo_postal
        varchar telefono
    }
    CONVOCATORIA {
        int id_convocatoria PK
        varchar nombre_organismo FK
        varchar programa UK
        varchar numero UK
        date fecha_publicacion UK
        date fecha_limite
        varchar web
        varchar boe_dogv
        date fecha_resolucion
    }
    DEPARTAMENTO {
        int id_departamento PK
        varchar nombre UK
        int id_director FK
    }
    AREA {
        int id_area PK
        varchar nombre UK
        int id_departamento FK
    }
    GRUPO {
        int id_grupo PK
        varchar nombre UK
        int id_responsable FK
    }
    INVESTIGADOR {
        int id_investigador PK
        varchar nombre
        int id_area FK
        int id_grupo FK
    }
    SOLICITUD {
        int id_solicitud PK
        varchar titulo UK
        int id_convocatoria FK
        int id_investigador_principal FK
        date fecha_presentacion
        boolean aprobada
        numeric importe
        date fecha_inicio
        date fecha_fin
        int duracion_meses
        varchar num_registro UK
    }
    PARTICIPACION {
        int id_solicitud PK, FK
        int id_investigador PK, FK
        numeric horas_semana
    }

    ORGANISMO ||--|{ CONVOCATORIA : promueve
    CONVOCATORIA ||--o{ SOLICITUD : tiene
    DEPARTAMENTO ||--|{ AREA : agrupa
    AREA ||--|{ INVESTIGADOR : adscribe
    GRUPO ||--|{ INVESTIGADOR : integra
    INVESTIGADOR |o--o| DEPARTAMENTO : dirige
    INVESTIGADOR |o--o| GRUPO : responsabiliza
    INVESTIGADOR ||--o{ SOLICITUD : lidera
    SOLICITUD ||--|{ PARTICIPACION : incluye
    INVESTIGADOR ||--o{ PARTICIPACION : participa
```
