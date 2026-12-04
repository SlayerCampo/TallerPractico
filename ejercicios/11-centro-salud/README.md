# Ejercicio 11: Centro de Salud

## Enunciado

Un centro de salud necesita almacenar la información de sus médicos (titulares, interinos y sustitutos), el resto de empleados (ATS, ATS de zona, auxiliares de enfermería, celadores y administrativos) y sus pacientes. Cada médico tiene un horario de consulta que puede variar según el día de la semana, y los médicos sustitutos conservan un histórico completo de sus fechas de alta y baja en cada sustitución. Tanto médicos como empleados registran sus períodos de vacaciones planificadas y disfrutadas, mientras que cada paciente tiene asignado un médico responsable.

## Archivos del ejercicio

- Esquema DDL: [estructura.sql](./estructura.sql)
- Datos y consultas: [operaciones.sql](./operaciones.sql)

## Normalización (1FN, 2FN y 3FN)

- **1FN:** Se eliminan atributos multivaluados separando horarios semanales (`horario_consulta`), períodos de sustitución (`sustitucion`) y vacaciones (`vacacion`).
- **2FN:** Todos los atributos no clave dependen íntegramente de su clave primaria; la jerarquía de especialización `personal` -> (`medico`, `empleado`) evita columnas nulas masivas y concentra los atributos comunes.
- **3FN:** No existen dependencias transitivas; `vacacion` referencia al supertipo `personal` para evitar duplicación y `paciente` referencia únicamente al `nif` del médico asignado.

## Reglas de integridad referencial

| Tabla hija | Columna FK | Tabla padre | Admite NULL | ON DELETE | ON UPDATE |
| --- | --- | --- | --- | --- | --- |
| `medico` | `nif` | `personal` | No | `CASCADE` | `CASCADE` |
| `empleado` | `nif` | `personal` | No | `CASCADE` | `CASCADE` |
| `horario_consulta` | `nif_medico` | `medico` | No | `CASCADE` | `CASCADE` |
| `sustitucion` | `nif_medico` | `medico` | No | `CASCADE` | `CASCADE` |
| `vacacion` | `nif_personal` | `personal` | No | `CASCADE` | `CASCADE` |
| `paciente` | `nif_medico` | `medico` | No | `RESTRICT` | `CASCADE` |

## Diagrama Entidad-Relación

```mermaid
erDiagram
    PERSONAL {
        varchar nif PK
        varchar nombre
        varchar direccion
        varchar telefono
        varchar poblacion
        varchar provincia
        varchar codigo_postal
        varchar num_ss UK
        varchar rol_personal
    }
    MEDICO {
        varchar nif PK, FK
        varchar num_colegiado UK
        varchar tipo_medico
    }
    EMPLEADO {
        varchar nif PK, FK
        varchar categoria
    }
    HORARIO_CONSULTA {
        int id_horario PK
        varchar nif_medico FK
        varchar dia_semana
        time hora_inicio
        time hora_fin
    }
    SUSTITUCION {
        int id_sustitucion PK
        varchar nif_medico FK
        date fecha_alta
        date fecha_baja
    }
    VACACION {
        int id_vacacion PK
        varchar nif_personal FK
        date fecha_inicio
        date fecha_fin
        varchar estado
    }
    PACIENTE {
        varchar nif PK
        varchar nombre
        varchar direccion
        varchar telefono
        varchar codigo_postal
        varchar num_ss UK
        varchar nif_medico FK
    }

    PERSONAL ||--o| MEDICO : especializa
    PERSONAL ||--o| EMPLEADO : especializa
    PERSONAL ||--o{ VACACION : solicita
    MEDICO ||--o{ HORARIO_CONSULTA : atiende
    MEDICO ||--o{ SUSTITUCION : registra
    MEDICO ||--o{ PACIENTE : asigna
```
