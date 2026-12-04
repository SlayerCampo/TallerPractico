# Ejercicio 6: Servicio de Estudiantes de la Universidad

## Enunciado

El servicio de estudiantes de la universidad proporciona informes detallados sobre las asignaturas de cada titulación e informes sobre los profesores. Cada departamento agrupa varias áreas de conocimiento, y cada área imparte distintas asignaturas en una o varias titulaciones. Cada profesor pertenece a una única área de conocimiento de un departamento, tiene asignado un despacho y un horario de consultas, e imparte clases en una o varias asignaturas de su área.

De cada asignatura se registra su código, nombre, tipo, curso, duración, créditos teóricos y prácticos, grupos de teoría y laboratorio, si admite libre configuración (y para qué titulaciones), límite de admisión en optativas, asignaturas incompatibles, asignaturas equivalentes y profesores que la imparten en un curso académico.

## Normalización (1FN, 2FN y 3FN)

- **1FN:** Se descomponen los atributos compuestos (`creditos_teo`, `creditos_prac`, `grupos_teo`, `grupos_prac`) y se eliminan los atributos multivaluados llevando los horarios de tutoría a `consulta_profesor` y las relaciones N:M a tablas independientes.
- **2FN:** En todas las tablas con clave primaria compuesta (`docencia`, `asignatura_libre_config`, `asignatura_incompatible`, `asignatura_equivalente`) no existen dependencias funcionales parciales.
- **3FN:** Se eliminan las dependencias transitivas `profesor -> area_conocimiento -> departamento` y `asignatura -> area_conocimiento -> departamento`, evitando almacenar el departamento de forma redundante en `profesor` o `asignatura`.

## Reglas de Integridad Referencial

| Tabla Origen | Clave Ajena | Tabla Referenciada | Acepta Nulos | ON DELETE | ON UPDATE |
| --- | --- | --- | --- | --- | --- |
| `area_conocimiento` | `id_departamento` | `departamento(id_departamento)` | No | `RESTRICT` | `CASCADE` |
| `profesor` | `id_area` | `area_conocimiento(id_area)` | No | `RESTRICT` | `CASCADE` |
| `consulta_profesor` | `id_profesor` | `profesor(id_profesor)` | No | `CASCADE` | `CASCADE` |
| `asignatura` | `id_area` | `area_conocimiento(id_area)` | No | `RESTRICT` | `CASCADE` |
| `asignatura` | `id_titulacion` | `titulacion(id_titulacion)` | No | `RESTRICT` | `CASCADE` |
| `docencia` | `id_profesor` | `profesor(id_profesor)` | No | `CASCADE` | `CASCADE` |
| `docencia` | `codigo_asignatura` | `asignatura(codigo)` | No | `CASCADE` | `CASCADE` |
| `asignatura_libre_config` | `codigo_asignatura` | `asignatura(codigo)` | No | `CASCADE` | `CASCADE` |
| `asignatura_libre_config` | `id_titulacion` | `titulacion(id_titulacion)` | No | `CASCADE` | `CASCADE` |
| `asignatura_incompatible` | `codigo_asignatura` | `asignatura(codigo)` | No | `CASCADE` | `CASCADE` |
| `asignatura_incompatible` | `codigo_incompatible` | `asignatura(codigo)` | No | `CASCADE` | `CASCADE` |
| `asignatura_equivalente` | `codigo_asignatura` | `asignatura(codigo)` | No | `CASCADE` | `CASCADE` |
| `asignatura_equivalente` | `codigo_equivalente` | `asignatura(codigo)` | No | `CASCADE` | `CASCADE` |

## Archivos SQL

- Estructura DDL: [estructura.sql](./estructura.sql)
- Datos de prueba y consultas: [operaciones.sql](./operaciones.sql)

## Diagrama Entidad-Relación

```mermaid
erDiagram
    DEPARTAMENTO {
        int id_departamento PK
        varchar nombre UK
    }
    AREA_CONOCIMIENTO {
        int id_area PK
        varchar nombre UK
        int id_departamento FK
    }
    TITULACION {
        int id_titulacion PK
        varchar nombre UK
    }
    PROFESOR {
        int id_profesor PK
        varchar nombre
        varchar despacho
        int id_area FK
    }
    CONSULTA_PROFESOR {
        int id_consulta PK
        int id_profesor FK
        varchar dia_semana
        time hora_inicio
        time hora_fin
    }
    ASIGNATURA {
        varchar codigo PK
        varchar nombre
        varchar tipo
        smallint curso
        varchar duracion
        numeric creditos_teo
        numeric creditos_prac
        smallint grupos_teo
        smallint grupos_prac
        boolean lib_conf
        int lim_adm
        int id_area FK
        int id_titulacion FK
    }
    DOCENCIA {
        int id_profesor PK,FK
        varchar codigo_asignatura PK,FK
        varchar curso_academico PK
    }
    ASIGNATURA_LIBRE_CONFIG {
        varchar codigo_asignatura PK,FK
        int id_titulacion PK,FK
    }
    ASIGNATURA_INCOMPATIBLE {
        varchar codigo_asignatura PK,FK
        varchar codigo_incompatible PK,FK
    }
    ASIGNATURA_EQUIVALENTE {
        varchar codigo_asignatura PK,FK
        varchar codigo_equivalente PK,FK
    }

    DEPARTAMENTO ||--o{ AREA_CONOCIMIENTO : agrupa
    AREA_CONOCIMIENTO ||--o{ PROFESOR : adscribe
    PROFESOR ||--o{ CONSULTA_PROFESOR : atiende
    AREA_CONOCIMIENTO ||--o{ ASIGNATURA : imparte
    TITULACION ||--o{ ASIGNATURA : pertenece
    PROFESOR ||--o{ DOCENCIA : dicta
    ASIGNATURA ||--o{ DOCENCIA : asignada_a
    ASIGNATURA ||--o{ ASIGNATURA_LIBRE_CONFIG : habilita
    TITULACION ||--o{ ASIGNATURA_LIBRE_CONFIG : admite
    ASIGNATURA ||--o{ ASIGNATURA_INCOMPATIBLE : incompatible_con
    ASIGNATURA ||--o{ ASIGNATURA_EQUIVALENTE : equivalente_a
```
