# Ejercicio 17: Matronas y Clases de Preparación al Parto

## Enunciado
Las matronas de la Seguridad Social de una ciudad gestionan las clases de preparación al parto. No todas las matronas imparten clases; las que sí lo hacen (subtipo **profesora**) imparten una clase de una hora semanal cada una en un centro diferente (dotado de gimnasio y medios audiovisuales). Todas las matronas tienen un centro de atención, un horario de consulta que puede variar según el día de la semana, y varios centros de salud asignados donde siguen los embarazos de las mujeres adscritas.

Las embarazadas (número de Seguridad Social, nombre, dirección, edad, número de hijos, fecha de alta y semana de gestación al alta) pueden asistir libremente desde la semana 30 a las clases de cualquier centro, firmando una hoja de asistencia en cada fecha sin necesidad de almacenar un contador redundante de clases asistidas.

## Archivos del ejercicio
- Esquema DDL: [estructura.sql](./estructura.sql)
- Datos de prueba y consultas: [operaciones.sql](./operaciones.sql)

## Normalización (1FN, 2FN, 3FN)
- **1FN**: El atributo multivaluado `horario` de la matrona se separa en `horario_matrona`, y el atributo compuesto `gestación` se descompone en los campos atómicos `fecha_alta` y `semana_alta` en `embarazada`.
- **2FN**: En las tablas con clave primaria compuesta (`horario_matrona` y `asistencia_clase`) todos los atributos no clave dependen funcionalmente de toda la clave primaria.
- **3FN**: Se evita la dependencia transitiva `num_ss -> centro_salud -> nombre_matrona` al no almacenar la matrona directamente en `embarazada`, y se omite el número de clases asistidas al ser un dato derivado calculable mediante `COUNT(*)` sobre `asistencia_clase`.

## Reglas de Integridad Referencial

| Tabla origen | Clave ajena | Tabla referenciada | Acepta NULL | ON DELETE | ON UPDATE |
| :--- | :--- | :--- | :---: | :--- | :--- |
| `horario_matrona` | `nombre_matrona` | `matrona(nombre)` | No | `CASCADE` | `CASCADE` |
| `centro_salud` | `nombre_matrona` | `matrona(nombre)` | No | `RESTRICT` | `CASCADE` |
| `matrona_profesora` | `nombre_matrona` | `matrona(nombre)` | No | `CASCADE` | `CASCADE` |
| `clase_preparacion` | `nombre_profesora` | `matrona_profesora(nombre_matrona)` | No | `RESTRICT` | `CASCADE` |
| `embarazada` | `centro_salud` | `centro_salud(nombre)` | No | `RESTRICT` | `CASCADE` |
| `asistencia_clase` | `num_ss` | `embarazada(num_ss)` | No | `CASCADE` | `CASCADE` |
| `asistencia_clase` | `centro_clase` | `clase_preparacion(centro_clase)` | No | `RESTRICT` | `CASCADE` |

## Diagrama Entidad-Relación

```mermaid
erDiagram
    MATRONA {
        varchar nombre PK
        varchar centro_atencion
    }
    HORARIO_MATRONA {
        varchar nombre_matrona PK,FK
        varchar dia_semana PK
        time hora_inicio PK
        time hora_fin
    }
    CENTRO_SALUD {
        varchar nombre PK
        varchar direccion
        varchar nombre_matrona FK
    }
    MATRONA_PROFESORA {
        varchar nombre_matrona PK,FK
    }
    CLASE_PREPARACION {
        varchar centro_clase PK
        varchar nombre_profesora FK,UK
        varchar dia_semana
        time hora_inicio
        boolean tiene_gimnasio
        boolean tiene_audiovisuales
    }
    EMBARAZADA {
        varchar num_ss PK
        varchar nombre
        varchar direccion
        int edad
        int num_hijos
        date fecha_alta
        int semana_alta
        varchar centro_salud FK
    }
    ASISTENCIA_CLASE {
        varchar num_ss PK,FK
        varchar centro_clase PK,FK
        date fecha PK
        int semana_gestacion_clase
    }

    MATRONA ||--|{ HORARIO_MATRONA : "tiene_horario"
    MATRONA ||--|{ CENTRO_SALUD : "lleva"
    MATRONA ||--o| MATRONA_PROFESORA : "es_profesora"
    MATRONA_PROFESORA ||--|| CLASE_PREPARACION : "imparte"
    CENTRO_SALUD ||--o{ EMBARAZADA : "atiende"
    EMBARAZADA ||--o{ ASISTENCIA_CLASE : "asiste"
    CLASE_PREPARACION ||--o{ ASISTENCIA_CLASE : "registra"
```
