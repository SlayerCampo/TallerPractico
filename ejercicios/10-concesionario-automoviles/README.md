# Ejercicio 10: Concesionario de Automóviles

## Enunciado

Un concesionario multimarca desea gestionar sus modelos de automóviles (marca, modelo, precio, descuento y datos técnicos), el catálogo de equipamiento de serie y extras posibles (donde un mismo elemento puede ser de serie en un modelo y extra en otro), el stock de vehículos identificados por su número de bastidor ubicados en el local propio o cedidos a servicios oficiales dependientes, y las ventas realizadas tanto por vendedores del concesionario como por servicios oficiales, registrando el precio cobrado, modo de pago, fecha de entrega, matrícula, origen (stock o fábrica) y extras incluidos.

## Archivos del ejercicio

- Esquema DDL: [estructura.sql](./estructura.sql)
- Datos y consultas: [operaciones.sql](./operaciones.sql)

## Normalización (1FN, 2FN y 3FN)

- **1FN:** Se descomponen los conjuntos de equipamientos y extras vendidos en filas atómicas mediante `modelo_equipamiento` y `venta_extra`.
- **2FN:** En `modelo_equipamiento`, `tipo` y `precio_extra` dependen completamente de `(id_modelo, id_equipamiento)`; en `venta_extra`, `precio_aplicado` depende de `(id_venta, id_equipamiento)`.
- **3FN:** Los atributos técnicos del modelo no se repiten en cada instancia de `automovil`, y los datos de vendedores y servicios oficiales se mantienen en entidades propias evitando dependencias transitivas en `venta`.

## Reglas de integridad referencial

| Tabla hija | Columna FK | Tabla padre | Admite NULL | ON DELETE | ON UPDATE |
| --- | --- | --- | --- | --- | --- |
| `modelo_equipamiento` | `id_modelo` | `modelo` | No | `CASCADE` | `CASCADE` |
| `modelo_equipamiento` | `id_equipamiento` | `equipamiento` | No | `RESTRICT` | `CASCADE` |
| `automovil` | `id_modelo` | `modelo` | No | `RESTRICT` | `CASCADE` |
| `automovil` | `nif_servicio_ubicacion` | `servicio_oficial` | Sí | `SET NULL` | `CASCADE` |
| `venta` | `num_bastidor` | `automovil` | No | `RESTRICT` | `CASCADE` |
| `venta` | `nif_vendedor` | `vendedor` | Sí | `RESTRICT` | `CASCADE` |
| `venta` | `nif_servicio_oficial` | `servicio_oficial` | Sí | `RESTRICT` | `CASCADE` |
| `venta_extra` | `id_venta` | `venta` | No | `CASCADE` | `CASCADE` |
| `venta_extra` | `id_equipamiento` | `equipamiento` | No | `RESTRICT` | `CASCADE` |

## Diagrama Entidad-Relación

```mermaid
erDiagram
    MODELO {
        int id_modelo PK
        varchar marca UK
        varchar nombre_modelo UK
        numeric precio_base
        numeric descuento
        numeric potencia_fiscal
        int cilindrada
        varchar combustible
    }
    EQUIPAMIENTO {
        int id_equipamiento PK
        varchar nombre UK
        varchar descripcion
    }
    MODELO_EQUIPAMIENTO {
        int id_modelo PK, FK
        int id_equipamiento PK, FK
        varchar tipo
        numeric precio_extra
    }
    SERVICIO_OFICIAL {
        varchar nif PK
        varchar nombre
        varchar domicilio
        varchar telefono
    }
    VENDEDOR {
        varchar nif PK
        varchar nombre
        varchar domicilio
        varchar telefono
    }
    AUTOMOVIL {
        varchar num_bastidor PK
        int id_modelo FK
        varchar ubicacion_tipo
        varchar nif_servicio_ubicacion FK
        varchar matricula UK
        varchar origen
    }
    VENTA {
        int id_venta PK
        varchar num_bastidor UK, FK
        varchar nif_vendedor FK
        varchar nif_servicio_oficial FK
        numeric precio_cobrado
        varchar modo_pago
        date fecha_venta
        date fecha_entrega
    }
    VENTA_EXTRA {
        int id_venta PK, FK
        int id_equipamiento PK, FK
        numeric precio_aplicado
    }

    MODELO ||--|{ MODELO_EQUIPAMIENTO : configura
    EQUIPAMIENTO ||--o{ MODELO_EQUIPAMIENTO : compone
    MODELO ||--o{ AUTOMOVIL : fabrica
    SERVICIO_OFICIAL |o--o{ AUTOMOVIL : expone
    AUTOMOVIL ||--o| VENTA : vende
    VENDEDOR |o--o{ VENTA : gestiona
    SERVICIO_OFICIAL |o--o{ VENTA : comercializa
    VENTA ||--o{ VENTA_EXTRA : incluye
    EQUIPAMIENTO ||--o{ VENTA_EXTRA : agrega
```
