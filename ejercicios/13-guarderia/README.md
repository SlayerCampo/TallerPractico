# Ejercicio 13: Guardería Infantil

## Enunciado
Una guardería desea controlar los gastos que cada niño realiza a través de su asistencia y de las comidas que consume. De cada niño se registra su número de matrícula, nombre, fecha de nacimiento, fecha de ingreso y fecha de baja (si procede). Los niños sólo pueden ser recogidos por personas autorizadas (con DNI, nombre, dirección, al menos un teléfono de contacto y relación con el niño). El coste mensual lo abona un pagador (con DNI, nombre, dirección, teléfono y cuenta corriente), quien también puede estar autorizado para recoger al niño.

La guardería ofrece menús identificados por número, compuestos por platos e ingredientes identificados por nombre. Se controlan las alergias de cada niño a determinados ingredientes y el menú que consume cada día para calcular su cargo mensual (cuota fija mensual + coste de las comidas realizadas).

## Archivos del ejercicio
- Esquema DDL: [estructura.sql](./estructura.sql)
- Datos de prueba y consultas: [operaciones.sql](./operaciones.sql)

## Normalización (1FN, 2FN, 3FN)
- **1FN**: Se eliminan atributos multivaluados separando los teléfonos de contacto en `persona_telefono` y descomponiendo las listas de alergias, platos por menú e ingredientes por plato en relaciones atómicas.
- **2FN**: En todas las tablas con clave primaria compuesta (`persona_telefono`, `autorizacion_recogida`, `menu_plato`, `plato_ingrediente`, `alergia_nino`, `consumo_diario`) cada atributo no clave depende funcionalmente de toda la clave primaria.
- **3FN**: Se evita duplicar datos personales mediante la generalización `persona` -> `pagador`, y el número de comidas y el importe mensual total se calculan mediante consultas agregadas sobre `consumo_diario` y `menu`, eliminando dependencias transitivas y redundancias derivadas.

## Reglas de Integridad Referencial

| Tabla origen | Clave ajena | Tabla referenciada | Acepta NULL | ON DELETE | ON UPDATE |
| :--- | :--- | :--- | :---: | :--- | :--- |
| `persona_telefono` | `dni_persona` | `persona(dni)` | No | `CASCADE` | `CASCADE` |
| `pagador` | `dni_persona` | `persona(dni)` | No | `RESTRICT` | `CASCADE` |
| `nino` | `dni_pagador` | `pagador(dni_persona)` | No | `RESTRICT` | `CASCADE` |
| `autorizacion_recogida` | `num_matricula` | `nino(num_matricula)` | No | `CASCADE` | `CASCADE` |
| `autorizacion_recogida` | `dni_persona` | `persona(dni)` | No | `CASCADE` | `CASCADE` |
| `menu_plato` | `num_menu` | `menu(num_menu)` | No | `CASCADE` | `CASCADE` |
| `menu_plato` | `nombre_plato` | `plato(nombre_plato)` | No | `RESTRICT` | `CASCADE` |
| `plato_ingrediente` | `nombre_plato` | `plato(nombre_plato)` | No | `CASCADE` | `CASCADE` |
| `plato_ingrediente` | `nombre_ingrediente` | `ingrediente(nombre_ingrediente)` | No | `RESTRICT` | `CASCADE` |
| `alergia_nino` | `num_matricula` | `nino(num_matricula)` | No | `CASCADE` | `CASCADE` |
| `alergia_nino` | `nombre_ingrediente` | `ingrediente(nombre_ingrediente)` | No | `RESTRICT` | `CASCADE` |
| `consumo_diario` | `num_matricula` | `nino(num_matricula)` | No | `CASCADE` | `CASCADE` |
| `consumo_diario` | `num_menu` | `menu(num_menu)` | No | `RESTRICT` | `CASCADE` |

## Diagrama Entidad-Relación

```mermaid
erDiagram
    PERSONA {
        varchar dni PK
        varchar nombre
        varchar direccion
    }
    PERSONA_TELEFONO {
        varchar dni_persona PK,FK
        varchar telefono PK
        boolean es_principal
    }
    PAGADOR {
        varchar dni_persona PK,FK
        varchar cuenta_corriente UK
    }
    NINO {
        int num_matricula PK
        varchar nombre
        date fecha_nacimiento
        date fecha_ingreso
        date fecha_baja
        numeric cuota_fija_mensual
        varchar dni_pagador FK
    }
    AUTORIZACION_RECOGIDA {
        int num_matricula PK,FK
        varchar dni_persona PK,FK
        varchar relacion
    }
    MENU {
        int num_menu PK
        varchar descripcion
        numeric precio_diario
    }
    PLATO {
        varchar nombre_plato PK
        varchar tipo_plato
    }
    INGREDIENTE {
        varchar nombre_ingrediente PK
        boolean es_alergeno
    }
    MENU_PLATO {
        int num_menu PK,FK
        varchar nombre_plato PK,FK
    }
    PLATO_INGREDIENTE {
        varchar nombre_plato PK,FK
        varchar nombre_ingrediente PK,FK
        numeric cantidad_gr
    }
    ALERGIA_NINO {
        int num_matricula PK,FK
        varchar nombre_ingrediente PK,FK
        varchar nivel_gravedad
    }
    CONSUMO_DIARIO {
        int num_matricula PK,FK
        date fecha PK
        int num_menu FK
    }

    PERSONA ||--|{ PERSONA_TELEFONO : "tiene"
    PERSONA ||--o| PAGADOR : "actua_como"
    PAGADOR ||--|{ NINO : "abona"
    NINO ||--|{ AUTORIZACION_RECOGIDA : "recogido_por"
    PERSONA ||--o{ AUTORIZACION_RECOGIDA : "autorizada_en"
    NINO ||--o{ ALERGIA_NINO : "padece"
    INGREDIENTE ||--o{ ALERGIA_NINO : "provoca"
    NINO ||--o{ CONSUMO_DIARIO : "consume"
    MENU ||--o{ CONSUMO_DIARIO : "servido_en"
    MENU ||--|{ MENU_PLATO : "incluye"
    PLATO ||--o{ MENU_PLATO : "forma_parte"
    PLATO ||--|{ PLATO_INGREDIENTE : "contiene"
    INGREDIENTE ||--o{ PLATO_INGREDIENTE : "usado_en"
```
