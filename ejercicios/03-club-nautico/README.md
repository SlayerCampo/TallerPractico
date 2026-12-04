# Ejercicio 3: Club Náutico

## Enunciado

Se quiere diseñar una base de datos relacional para gestionar los datos de los socios de un club náutico. De cada socio se guardan los datos personales y los datos del barco o barcos que posee: número de matrícula, nombre, número del amarre y cuota que paga por el mismo. Además, se quiere mantener información sobre las salidas realizadas por cada barco, como la fecha y hora de salida, el destino y los datos personales del patrón, que no tiene por qué ser el propietario del barco, ni es necesario que sea socio del club.

## Normalización

- **1FN:** Todos los atributos son atómicos (`nombre` y `apellidos` separados, fecha y hora en tipo `TIMESTAMP`, un barco por fila).
- **2FN:** Cada entidad utiliza una clave primaria simple (`dni`, `num_socio`, `matricula`, `id_salida`), asegurando dependencia funcional completa.
- **3FN:** Se factorizan los datos personales en `persona`, de modo que `socio` referencia a `persona` (relación 1:1 opcional) y `salida` referencia al patrón directamente en `persona`. Así, una misma persona puede ser socio, patrón externo o ambos sin duplicar datos ni generar dependencias transitivas.

## Reglas de Integridad Referencial

| Tabla origen | Columna FK | Tabla destino | Acepta NULL | ON DELETE | ON UPDATE | Justificación |
| :--- | :--- | :--- | :---: | :--- | :--- | :--- |
| `socio` | `dni` | `persona(dni)` | No | `RESTRICT` | `CASCADE` | Impide borrar una persona mientras esté dada de alta como socio. |
| `barco` | `num_socio` | `socio(num_socio)` | No | `RESTRICT` | `CASCADE` | Impide dar de baja a un socio mientras tenga embarcaciones asignadas. |
| `salida` | `matricula_barco` | `barco(matricula)` | No | `CASCADE` | `CASCADE` | Si se elimina una embarcación, se borra su historial de salidas asociado. |
| `salida` | `dni_patron` | `persona(dni)` | No | `RESTRICT` | `CASCADE` | Preserva el historial de patrones que han capitaneado salidas. |

## Archivos SQL

- Estructura DDL: [estructura.sql](./estructura.sql)
- Datos y consultas DML: [operaciones.sql](./operaciones.sql)

## Diagrama Entidad-Relación

```mermaid
erDiagram
    PERSONA {
        varchar dni PK
        varchar nombre
        varchar apellidos
        varchar telefono
        varchar direccion
    }

    SOCIO {
        int num_socio PK
        varchar dni FK, UK
        date fecha_alta
    }

    BARCO {
        varchar matricula PK
        varchar nombre
        int num_amarre UK
        numeric cuota_amarre
        int num_socio FK
    }

    SALIDA {
        int id_salida PK
        varchar matricula_barco FK
        varchar dni_patron FK
        timestamp fecha_hora_salida
        varchar destino
    }

    PERSONA ||--o| SOCIO : "es_socio"
    SOCIO ||--o{ BARCO : "posee"
    BARCO ||--o{ SALIDA : "realiza"
    PERSONA ||--o{ SALIDA : "patronea"
```
