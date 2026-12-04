# Ejercicio 16: ONG de Ayuda Humanitaria

## Enunciado
Una organización no gubernamental envía ayuda material (alimentos y medicamentos) y ayuda humanitaria (personal sanitario) a campos de refugiados. Obtiene sus ingresos de las cuotas anuales de sus socios (datos personales, cuenta bancaria, fecha de pago y tipo de cuota configurable). Cada socio y cada voluntario pertenece a una sede ubicada en una ciudad distinta (con dirección y director).

Los voluntarios se dividen de forma total y exclusiva en **administrativos** y **sanitarios** (profesión, disponibilidad y número de trabajos). Cada envío (código único, destino y fecha) es organizado por una o varias sedes y se especializa en **envío humanitario** (equipo requerido por profesión y voluntarios sanitarios que participan) o **envío material**, dividido a su vez en **envío de alimentos** (toneladas por alimento) y **envío de medicamentos** (unidades por medicina).

## Archivos del ejercicio
- Esquema DDL: [estructura.sql](./estructura.sql)
- Datos de prueba y consultas: [operaciones.sql](./operaciones.sql)

## Normalización (1FN, 2FN, 3FN)
- **1FN**: Los atributos multivaluados de envíos (alimentos, medicamentos, equipos por profesión) y las relaciones N:M (`sede_envio`, `envio_humanitario_voluntario`) se representan en tablas separadas con valores atómicos.
- **2FN**: En todas las tablas con clave primaria compuesta, los atributos no clave (`cantidad`, `toneladas`, `unidades`) dependen funcionalmente de toda la clave primaria.
- **3FN**: Se extrae el catálogo `tipo_cuota(tipo, importe_anual)` para eliminar la dependencia transitiva `dni -> tipo_cuota -> importe_anual` en `socio`, permitiendo además añadir o actualizar cuotas sin anomalías. Las jerarquías `(t, e)` de `voluntario` y `envio` se materializan en tablas subtipo que impiden referencias cruzadas inválidas.

## Reglas de Integridad Referencial

| Tabla origen | Clave ajena | Tabla referenciada | Acepta NULL | ON DELETE | ON UPDATE |
| :--- | :--- | :--- | :---: | :--- | :--- |
| `socio` | `tipo_cuota` | `tipo_cuota(tipo)` | No | `RESTRICT` | `CASCADE` |
| `socio` | `ciudad_sede` | `sede(ciudad)` | No | `RESTRICT` | `CASCADE` |
| `voluntario` | `ciudad_sede` | `sede(ciudad)` | No | `RESTRICT` | `CASCADE` |
| `voluntario_administrativo` | `dni` | `voluntario(dni)` | No | `CASCADE` | `CASCADE` |
| `voluntario_sanitario` | `dni` | `voluntario(dni)` | No | `CASCADE` | `CASCADE` |
| `sede_envio` | `ciudad_sede` | `sede(ciudad)` | No | `RESTRICT` | `CASCADE` |
| `sede_envio` | `codigo_envio` | `envio(codigo)` | No | `CASCADE` | `CASCADE` |
| `envio_humanitario` | `codigo_envio` | `envio(codigo)` | No | `CASCADE` | `CASCADE` |
| `envio_alimentos` | `codigo_envio` | `envio(codigo)` | No | `CASCADE` | `CASCADE` |
| `envio_medicamentos` | `codigo_envio` | `envio(codigo)` | No | `CASCADE` | `CASCADE` |
| `envio_humanitario_equipo` | `codigo_envio` | `envio_humanitario(codigo_envio)` | No | `CASCADE` | `CASCADE` |
| `envio_humanitario_voluntario` | `codigo_envio` | `envio_humanitario(codigo_envio)` | No | `CASCADE` | `CASCADE` |
| `envio_humanitario_voluntario` | `dni_sanitario` | `voluntario_sanitario(dni)` | No | `RESTRICT` | `CASCADE` |
| `detalle_envio_alimento` | `codigo_envio` | `envio_alimentos(codigo_envio)` | No | `CASCADE` | `CASCADE` |
| `detalle_envio_medicamento` | `codigo_envio` | `envio_medicamentos(codigo_envio)` | No | `CASCADE` | `CASCADE` |

## Diagrama Entidad-Relación

```mermaid
erDiagram
    SEDE {
        varchar ciudad PK
        varchar direccion
        varchar director
    }
    TIPO_CUOTA {
        varchar tipo PK
        numeric importe_anual
    }
    SOCIO {
        varchar dni PK
        varchar nombre
        varchar direccion
        varchar cta_banco UK
        date fecha_pago
        varchar tipo_cuota FK
        varchar ciudad_sede FK
    }
    VOLUNTARIO {
        varchar dni PK
        varchar nombre
        varchar direccion
        varchar tipo_voluntario
        varchar ciudad_sede FK
    }
    VOLUNTARIO_ADMINISTRATIVO {
        varchar dni PK,FK
        varchar area_administrativa
    }
    VOLUNTARIO_SANITARIO {
        varchar dni PK,FK
        varchar profesion
        boolean disponible
        int num_trabajos
    }
    ENVIO {
        varchar codigo PK
        varchar destino
        date fecha_salida
        varchar tipo_envio
    }
    SEDE_ENVIO {
        varchar ciudad_sede PK,FK
        varchar codigo_envio PK,FK
    }
    ENVIO_HUMANITARIO {
        varchar codigo_envio PK,FK
    }
    ENVIO_ALIMENTOS {
        varchar codigo_envio PK,FK
    }
    ENVIO_MEDICAMENTOS {
        varchar codigo_envio PK,FK
    }
    ENVIO_HUMANITARIO_EQUIPO {
        varchar codigo_envio PK,FK
        varchar profesion PK
        int cantidad
    }
    ENVIO_HUMANITARIO_VOLUNTARIO {
        varchar codigo_envio PK,FK
        varchar dni_sanitario PK,FK
    }
    DETALLE_ENVIO_ALIMENTO {
        varchar codigo_envio PK,FK
        varchar alimento PK
        numeric toneladas
    }
    DETALLE_ENVIO_MEDICAMENTO {
        varchar codigo_envio PK,FK
        varchar medicina PK
        int unidades
    }

    SEDE ||--o{ SOCIO : "agrupa"
    TIPO_CUOTA ||--o{ SOCIO : "aplica"
    SEDE ||--o{ VOLUNTARIO : "inscribe"
    VOLUNTARIO ||--o| VOLUNTARIO_ADMINISTRATIVO : "es_administrativo"
    VOLUNTARIO ||--o| VOLUNTARIO_SANITARIO : "es_sanitario"
    SEDE ||--o{ SEDE_ENVIO : "organiza"
    ENVIO ||--|{ SEDE_ENVIO : "organizado_por"
    ENVIO ||--o| ENVIO_HUMANITARIO : "es_humanitario"
    ENVIO ||--o| ENVIO_ALIMENTOS : "es_alimentos"
    ENVIO ||--o| ENVIO_MEDICAMENTOS : "es_medicamentos"
    ENVIO_HUMANITARIO ||--|{ ENVIO_HUMANITARIO_EQUIPO : "requiere"
    ENVIO_HUMANITARIO ||--|{ ENVIO_HUMANITARIO_VOLUNTARIO : "despliega"
    VOLUNTARIO_SANITARIO ||--o{ ENVIO_HUMANITARIO_VOLUNTARIO : "participa"
    ENVIO_ALIMENTOS ||--|{ DETALLE_ENVIO_ALIMENTO : "contiene"
    ENVIO_MEDICAMENTOS ||--|{ DETALLE_ENVIO_MEDICAMENTO : "contiene"
```
