# Ejercicio 4: Vídeo Club

## Enunciado

Se desea diseñar una base de datos relacional que almacene la información sobre los préstamos de las películas de un vídeo club. Cuando se hace un préstamo se anota el socio, la fecha y el número único de la cinta (cada película tiene varias copias en cintas distintas), manteniéndose separados los préstamos actuales y los préstamos finalizados (devueltos). Además, se gestionan las fichas de películas (título, género, director y actores), las fichas de socios (código, nombre, dirección, teléfono y sus directores, actores y géneros favoritos) y una lista de espera por película para avisar por orden de llegada al primer socio cuando se devuelva una copia.

## Normalización

- **1FN:** Todos los atributos multivalorados (actores por película, directores/actores/géneros favoritos de cada socio) se descomponen en relaciones asociativas normalizadas.
- **2FN:** En todas las tablas con clave primaria compuesta (`pelicula_actor`, `prestamo_finalizado`, `lista_espera`, `socio_director_fav`, `socio_actor_fav`, `socio_genero_fav`), los atributos no clave dependen de la clave primaria completa.
- **3FN:** No existen dependencias transitivas; `cinta` únicamente referencia a `pelicula(titulo)` y `prestamo_actual` usa `num_cinta` como clave primaria para garantizar cardinalidad `(0,1)` (una cinta no puede estar prestada a dos socios simultáneamente).

## Reglas de Integridad Referencial

| Tabla origen | Columna FK | Tabla destino | Acepta NULL | ON DELETE | ON UPDATE | Justificación |
| :--- | :--- | :--- | :---: | :--- | :--- | :--- |
| `pelicula` | `nombre_director` | `director(nombre)` | No | `RESTRICT` | `CASCADE` | Impide borrar un director mientras existan películas asociadas. |
| `pelicula` | `nombre_genero` | `genero(nombre)` | No | `RESTRICT` | `CASCADE` | Impide borrar un género mientras clasifique películas del catálogo. |
| `pelicula_actor` | `titulo_pelicula` | `pelicula(titulo)` | No | `CASCADE` | `CASCADE` | Al eliminar una película se elimina su reparto asociado. |
| `pelicula_actor` | `nombre_actor` | `actor(nombre)` | No | `RESTRICT` | `CASCADE` | Impide eliminar un actor mientras figure en el reparto de una película. |
| `cinta` | `titulo_pelicula` | `pelicula(titulo)` | No | `RESTRICT` | `CASCADE` | Impide borrar una película mientras existan copias físicas en inventario. |
| `prestamo_actual` | `num_cinta` | `cinta(numero)` | No | `RESTRICT` | `CASCADE` | Impide eliminar una cinta que se encuentra actualmente prestada. |
| `prestamo_actual` | `codigo_socio` | `socio(codigo)` | No | `RESTRICT` | `CASCADE` | Impide dar de baja a un socio con cintas pendientes de devolución. |
| `prestamo_finalizado` | `codigo_socio` | `socio(codigo)` | No | `RESTRICT` | `CASCADE` | Conserva la trazabilidad del historial de préstamos del socio. |
| `prestamo_finalizado` | `num_cinta` | `cinta(numero)` | No | `RESTRICT` | `CASCADE` | Conserva la trazabilidad histórica de préstamos por cinta. |
| `lista_espera` | `titulo_pelicula` | `pelicula(titulo)` | No | `CASCADE` | `CASCADE` | Si se retira una película, se limpia su lista de espera. |
| `lista_espera` | `codigo_socio` | `socio(codigo)` | No | `CASCADE` | `CASCADE` | Si un socio causa baja, se elimina de las listas de espera. |
| `socio_director_fav` | `codigo_socio`, `nombre_director` | `socio`, `director` | No | `CASCADE` | `CASCADE` | Las preferencias del socio se eliminan si desaparece el socio o el director. |
| `socio_actor_fav` | `codigo_socio`, `nombre_actor` | `socio`, `actor` | No | `CASCADE` | `CASCADE` | Las preferencias del socio se eliminan si desaparece el socio o el actor. |
| `socio_genero_fav` | `codigo_socio`, `nombre_genero` | `socio`, `genero` | No | `CASCADE` | `CASCADE` | Las preferencias del socio se eliminan si desaparece el socio o el género. |

## Archivos SQL

- Estructura DDL: [estructura.sql](./estructura.sql)
- Datos y consultas DML: [operaciones.sql](./operaciones.sql)

## Diagrama Entidad-Relación

```mermaid
erDiagram
    DIRECTOR {
        varchar nombre PK
    }

    ACTOR {
        varchar nombre PK
    }

    GENERO {
        varchar nombre PK
    }

    PELICULA {
        varchar titulo PK
        varchar nombre_director FK
        varchar nombre_genero FK
    }

    PELICULA_ACTOR {
        varchar titulo_pelicula PK, FK
        varchar nombre_actor PK, FK
    }

    CINTA {
        int numero PK
        varchar titulo_pelicula FK
    }

    SOCIO {
        int codigo PK
        varchar nombre
        varchar direccion
        varchar telefono
    }

    PRESTAMO_ACTUAL {
        int num_cinta PK, FK
        int codigo_socio FK
        date fecha_prestamo
    }

    PRESTAMO_FINALIZADO {
        int codigo_socio PK, FK
        int num_cinta PK, FK
        date fecha_prestamo PK
        date fecha_devolucion
    }

    LISTA_ESPERA {
        varchar titulo_pelicula PK, FK
        int codigo_socio PK, FK
        timestamp fecha_registro
    }

    SOCIO_DIRECTOR_FAV {
        int codigo_socio PK, FK
        varchar nombre_director PK, FK
    }

    SOCIO_ACTOR_FAV {
        int codigo_socio PK, FK
        varchar nombre_actor PK, FK
    }

    SOCIO_GENERO_FAV {
        int codigo_socio PK, FK
        varchar nombre_genero PK, FK
    }

    DIRECTOR ||--o{ PELICULA : "dirige"
    GENERO ||--o{ PELICULA : "trata"
    PELICULA ||--|{ PELICULA_ACTOR : "reparto"
    ACTOR ||--o{ PELICULA_ACTOR : "actua"
    PELICULA ||--o{ CINTA : "copia"
    CINTA ||--o| PRESTAMO_ACTUAL : "prestamo_actual"
    SOCIO ||--o{ PRESTAMO_ACTUAL : "alquila"
    CINTA ||--o{ PRESTAMO_FINALIZADO : "historial"
    SOCIO ||--o{ PRESTAMO_FINALIZADO : "devuelve"
    PELICULA ||--o{ LISTA_ESPERA : "esperada_por"
    SOCIO ||--o{ LISTA_ESPERA : "espera"
    SOCIO ||--o{ SOCIO_DIRECTOR_FAV : "gusta_dir"
    DIRECTOR ||--o{ SOCIO_DIRECTOR_FAV : "favorito"
    SOCIO ||--o{ SOCIO_ACTOR_FAV : "gusta_act"
    ACTOR ||--o{ SOCIO_ACTOR_FAV : "favorito"
    SOCIO ||--o{ SOCIO_GENERO_FAV : "gusta_gen"
    GENERO ||--o{ SOCIO_GENERO_FAV : "favorito"
```
