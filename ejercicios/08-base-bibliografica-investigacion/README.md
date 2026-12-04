# Ejercicio 8: Base Bibliográfica de Investigación

## Enunciado

Un grupo de investigación universitario desea diseñar una base de datos bibliográfica para gestionar los artículos científicos de sus áreas de interés y controlar si posee copia física (en las estanterías del laboratorio o en el despacho de algún investigador). De cada artículo se almacena su título, autores, palabras clave, correo electrónico de contacto (opcional) y localización de la copia.

Todo artículo se publica de manera excluyente como **informe técnico** (número, centro, mes y año), en **actas de un congreso** (congreso, tipo nacional/internacional, frecuencia, año inicial, edición, ciudad, país si es internacional y fechas de inicio y fin) o en una **revista científica** (revista, editor, año inicial, frecuencia, temas, número, año y rango de páginas). Además, se registra información de investigadores (centro, correo electrónico opcional y temas de investigación).

## Normalización (1FN, 2FN y 3FN)

- **1FN:** Todos los atributos son atómicos (`pagina_primera`, `pagina_ultima`, `fecha_inicio`, `fecha_fin`) y los atributos multivaluados se separan en `articulo_palabra_clave`, `investigador_tema` y `revista_tema`.
- **2FN:** La jerarquía total y exclusiva `(t, e)` de `articulo` se implementa mediante tablas subtipo (`informe_tecnico`, `articulo_congreso`, `articulo_revista`) con clave primaria heredada de `articulo`.
- **3FN:** Se separan las entidades maestras `congreso` y `revista` de las apariciones de artículos (`articulo_congreso` y `articulo_revista`), eliminando las dependencias transitivas `nombre_congreso -> (tipo, frecuencia, anio_inicio)` y `nombre_revista -> (editor, frecuencia, anio_inicio)`.

## Reglas de Integridad Referencial

| Tabla Origen | Clave Ajena | Tabla Referenciada | Acepta Nulos | ON DELETE | ON UPDATE |
| --- | --- | --- | --- | --- | --- |
| `investigador_tema` | `id_investigador` | `investigador(id_investigador)` | No | `CASCADE` | `CASCADE` |
| `articulo_palabra_clave` | `id_articulo` | `articulo(id_articulo)` | No | `CASCADE` | `CASCADE` |
| `colabora` | `id_articulo` | `articulo(id_articulo)` | No | `CASCADE` | `CASCADE` |
| `colabora` | `id_investigador` | `investigador(id_investigador)` | No | `RESTRICT` | `CASCADE` |
| `informe_tecnico` | `id_articulo` | `articulo(id_articulo)` | No | `CASCADE` | `CASCADE` |
| `articulo_congreso` | `id_articulo` | `articulo(id_articulo)` | No | `CASCADE` | `CASCADE` |
| `articulo_congreso` | `id_congreso` | `congreso(id_congreso)` | No | `RESTRICT` | `CASCADE` |
| `revista_tema` | `id_revista` | `revista(id_revista)` | No | `CASCADE` | `CASCADE` |
| `articulo_revista` | `id_articulo` | `articulo(id_articulo)` | No | `CASCADE` | `CASCADE` |
| `articulo_revista` | `id_revista` | `revista(id_revista)` | No | `RESTRICT` | `CASCADE` |

## Archivos SQL

- Estructura DDL: [estructura.sql](./estructura.sql)
- Datos de prueba y consultas: [operaciones.sql](./operaciones.sql)

## Diagrama Entidad-Relación

```mermaid
erDiagram
    INVESTIGADOR {
        int id_investigador PK
        varchar nombre
        varchar centro
        varchar correo_elec UK
    }
    INVESTIGADOR_TEMA {
        int id_investigador PK,FK
        varchar tema PK
    }
    ARTICULO {
        int id_articulo PK
        varchar titulo UK
        varchar correo_contacto
        boolean tiene_copia
        varchar localizacion
        varchar tipo_publicacion
    }
    ARTICULO_PALABRA_CLAVE {
        int id_articulo PK,FK
        varchar palabra_clave PK
    }
    COLABORA {
        int id_articulo PK,FK
        int id_investigador PK,FK
        smallint orden_autor
    }
    INFORME_TECNICO {
        int id_articulo PK,FK
        varchar numero_informe
        varchar centro_publicacion
        smallint mes
        smallint anio
    }
    CONGRESO {
        int id_congreso PK
        varchar nombre UK
        varchar tipo
        varchar frecuencia
        smallint anio_inicio
    }
    ARTICULO_CONGRESO {
        int id_articulo PK,FK
        int id_congreso FK
        varchar edicion
        varchar ciudad
        varchar pais
        date fecha_inicio
        date fecha_fin
    }
    REVISTA {
        int id_revista PK
        varchar nombre UK
        varchar editor
        smallint anio_inicio
        varchar frecuencia
    }
    REVISTA_TEMA {
        int id_revista PK,FK
        varchar tema PK
    }
    ARTICULO_REVISTA {
        int id_articulo PK,FK
        int id_revista FK
        varchar numero_revista
        smallint anio
        int pagina_primera
        int pagina_ultima
    }

    INVESTIGADOR ||--o{ INVESTIGADOR_TEMA : trabaja_en
    ARTICULO ||--o{ ARTICULO_PALABRA_CLAVE : etiqueta
    ARTICULO ||--o{ COLABORA : tiene_autor
    INVESTIGADOR ||--o{ COLABORA : colabora_en
    ARTICULO ||--o| INFORME_TECNICO : especializa
    ARTICULO ||--o| ARTICULO_CONGRESO : especializa
    ARTICULO ||--o| ARTICULO_REVISTA : especializa
    CONGRESO ||--o{ ARTICULO_CONGRESO : publica
    REVISTA ||--o{ REVISTA_TEMA : trata
    REVISTA ||--o{ ARTICULO_REVISTA : publica
```
