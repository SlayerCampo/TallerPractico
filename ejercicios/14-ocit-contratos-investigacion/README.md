# Ejercicio 14: OCIT — Contratos de Investigación

## Enunciado
Partiendo del esquema relacional en 3FN de convocatorias de ayudas públicas y solicitudes de proyectos de la OCIT (`DEPARTAMENTO`, `GRUPO`, `ORGANISMO`, `CONVOCATORIA` y `SOLICITUD`), se extiende la base de datos para incorporar el **fichero de contratos**. Cuando una solicitud de proyecto se aprueba, se convierte en un contrato y se registra junto con los contratos de investigación que los grupos firman directamente con empresas.

Cada contrato tiene un código único, grupo de investigación, título, fechas de inicio y fin, importe y tipo de IVA, y se vincula bien a una solicitud aprobada (financiada por un organismo) o bien a una empresa (con NIF, tipo, sector, dirección, teléfono, población, código postal y persona responsable). Además, cada departamento es gestionado económicamente por una **unidad de gestión** de la universidad.

## Archivos del ejercicio
- Esquema DDL: [estructura.sql](./estructura.sql)
- Datos de prueba y consultas: [operaciones.sql](./operaciones.sql)

## Normalización (1FN, 2FN, 3FN)
- **1FN**: Cada entidad mantiene atributos escalares atómicos sin grupos repetitivos.
- **2FN**: La relación `convocatoria` posee clave primaria compuesta `(numero, programa)` y todos sus atributos no clave dependen de la clave completa; las demás tablas tienen clave primaria simple.
- **3FN**: En `contrato` no se repiten `departamento`, `unidad_gestion` ni `organismo`, evitando dependencias transitivas: el departamento y su unidad de gestión se derivan de `grupo_investigacion -> departamento -> unidad_gestion`, y el organismo financiador de un proyecto público se obtiene mediante `solicitud -> convocatoria -> organismo`. Un `CHECK` garantiza la exclusividad entre `titulo_solicitud` y `nif_empresa`.

## Reglas de Integridad Referencial

| Tabla origen | Clave ajena | Tabla referenciada | Acepta NULL | ON DELETE | ON UPDATE |
| :--- | :--- | :--- | :---: | :--- | :--- |
| `departamento` | `unidad_gestion` | `unidad_gestion(nombre)` | No | `RESTRICT` | `CASCADE` |
| `grupo_investigacion` | `departamento` | `departamento(nombre)` | No | `RESTRICT` | `CASCADE` |
| `convocatoria` | `organismo` | `organismo(nombre)` | No | `RESTRICT` | `CASCADE` |
| `solicitud` | `(num_conv, prog_conv)` | `convocatoria(numero, programa)` | No | `RESTRICT` | `CASCADE` |
| `solicitud` | `grupo_inv` | `grupo_investigacion(nombre)` | No | `RESTRICT` | `CASCADE` |
| `contrato` | `grupo_inv` | `grupo_investigacion(nombre)` | No | `RESTRICT` | `CASCADE` |
| `contrato` | `titulo_solicitud` | `solicitud(titulo)` | Sí | `RESTRICT` | `CASCADE` |
| `contrato` | `nif_empresa` | `empresa(nif)` | Sí | `RESTRICT` | `CASCADE` |

## Diagrama Entidad-Relación

```mermaid
erDiagram
    UNIDAD_GESTION {
        varchar nombre PK
        varchar responsable
        varchar telefono
    }
    DEPARTAMENTO {
        varchar nombre PK
        varchar unidad_gestion FK
    }
    GRUPO_INVESTIGACION {
        varchar nombre PK
        varchar departamento FK
    }
    ORGANISMO {
        varchar nombre PK
        varchar direccion
        varchar poblacion
        varchar cp
        varchar telefono
    }
    CONVOCATORIA {
        varchar numero PK
        varchar programa PK
        date fecha
        date f_lim
        varchar web
        varchar boe_dogv
        date f_resol
        varchar organismo FK
    }
    SOLICITUD {
        varchar titulo PK
        date f_present
        date f_ini
        date f_fin
        int duracion_meses
        numeric importe
        varchar num_reg UK
        varchar num_conv FK
        varchar prog_conv FK
        boolean aprobada
        varchar grupo_inv FK
    }
    EMPRESA {
        varchar nif PK
        varchar nombre UK
        varchar tipo_empresa
        varchar sector
        varchar direccion
        varchar telefono
        varchar poblacion
        varchar cp
        varchar persona_responsable
    }
    CONTRATO {
        varchar codigo PK
        varchar titulo
        date f_ini
        date f_fin
        numeric importe
        numeric tipo_iva
        varchar grupo_inv FK
        varchar tipo_contrato
        varchar titulo_solicitud FK,UK
        varchar nif_empresa FK
    }

    UNIDAD_GESTION ||--|{ DEPARTAMENTO : "gestiona"
    DEPARTAMENTO ||--|{ GRUPO_INVESTIGACION : "agrupa"
    ORGANISMO ||--|{ CONVOCATORIA : "promueve"
    CONVOCATORIA ||--o{ SOLICITUD : "recibe"
    GRUPO_INVESTIGACION ||--o{ SOLICITUD : "presenta"
    GRUPO_INVESTIGACION ||--o{ CONTRATO : "ejecuta"
    SOLICITUD ||--o| CONTRATO : "origina"
    EMPRESA ||--o{ CONTRATO : "contrata"
```
