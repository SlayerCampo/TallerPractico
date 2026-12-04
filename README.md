# Taller Práctico: Diseño e Implementación de Bases de Datos Relacionales

**Curso:** Gestión de la Información  
**Modalidad:** Individual  
**Motor SQL:** PostgreSQL 16 (validado y ejecutable en tiempo real con PGlite WASM)  
**Normalización:** Tercera Forma Normal (3FN)  
**Plataforma Interactiva (GitHub Pages):** [Abrir Demo en Vivo](https://slayercampo.github.io/TallerPractico/)

---

## Catálogo de los 17 Casos de Estudio

Cada carpeta contiene su documentación con **Diagrama Entidad-Relación (Mermaid)**, reglas de normalización (1FN, 2FN, 3FN), `estructura.sql` (DDL) y `operaciones.sql` (DML con mínimo 5 registros por tabla y 5 consultas de negocio).

|  #  | Caso de Estudio                       | Esquema PostgreSQL      | Documentación y Diagrama ER                                                | Scripts SQL                                                                                                                                                             |
| :-: | :------------------------------------ | :---------------------- | :------------------------------------------------------------------------- | :---------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| 01  | Gabinete de Abogados                  | `ej01_abogados`         | [README + DER](./ejercicios/01-gabinete-abogados/README.md)                | [estructura.sql](./ejercicios/01-gabinete-abogados/estructura.sql) · [operaciones.sql](./ejercicios/01-gabinete-abogados/operaciones.sql)                               |
| 02  | Zoos y Especies Animales              | `ej02_zoos`             | [README + DER](./ejercicios/02-zoos-especies/README.md)                    | [estructura.sql](./ejercicios/02-zoos-especies/estructura.sql) · [operaciones.sql](./ejercicios/02-zoos-especies/operaciones.sql)                                       |
| 03  | Club Náutico                          | `ej03_club_nautico`     | [README + DER](./ejercicios/03-club-nautico/README.md)                     | [estructura.sql](./ejercicios/03-club-nautico/estructura.sql) · [operaciones.sql](./ejercicios/03-club-nautico/operaciones.sql)                                         |
| 04  | Vídeo Club                            | `ej04_video_club`       | [README + DER](./ejercicios/04-video-club/README.md)                       | [estructura.sql](./ejercicios/04-video-club/estructura.sql) · [operaciones.sql](./ejercicios/04-video-club/operaciones.sql)                                             |
| 05  | Compañía Aérea                        | `ej05_aerolinea`        | [README + DER](./ejercicios/05-compania-aerea/README.md)                   | [estructura.sql](./ejercicios/05-compania-aerea/estructura.sql) · [operaciones.sql](./ejercicios/05-compania-aerea/operaciones.sql)                                     |
| 06  | Servicio de Estudiantes (Universidad) | `ej06_universidad`      | [README + DER](./ejercicios/06-servicio-estudiantes-universidad/README.md) | [estructura.sql](./ejercicios/06-servicio-estudiantes-universidad/estructura.sql) · [operaciones.sql](./ejercicios/06-servicio-estudiantes-universidad/operaciones.sql) |
| 07  | Asociación de Cines                   | `ej07_cines`            | [README + DER](./ejercicios/07-asociacion-cines/README.md)                 | [estructura.sql](./ejercicios/07-asociacion-cines/estructura.sql) · [operaciones.sql](./ejercicios/07-asociacion-cines/operaciones.sql)                                 |
| 08  | Base Bibliográfica de Investigación   | `ej08_bibliografia`     | [README + DER](./ejercicios/08-base-bibliografica-investigacion/README.md) | [estructura.sql](./ejercicios/08-base-bibliografica-investigacion/estructura.sql) · [operaciones.sql](./ejercicios/08-base-bibliografica-investigacion/operaciones.sql) |
| 09  | OCIT — Proyectos Financiados          | `ej09_ocit_proyectos`   | [README + DER](./ejercicios/09-ocit-proyectos-financiados/README.md)       | [estructura.sql](./ejercicios/09-ocit-proyectos-financiados/estructura.sql) · [operaciones.sql](./ejercicios/09-ocit-proyectos-financiados/operaciones.sql)             |
| 10  | Concesionario de Automóviles          | `ej10_concesionario`    | [README + DER](./ejercicios/10-concesionario-automoviles/README.md)        | [estructura.sql](./ejercicios/10-concesionario-automoviles/estructura.sql) · [operaciones.sql](./ejercicios/10-concesionario-automoviles/operaciones.sql)               |
| 11  | Centro de Salud                       | `ej11_centro_salud`     | [README + DER](./ejercicios/11-centro-salud/README.md)                     | [estructura.sql](./ejercicios/11-centro-salud/estructura.sql) · [operaciones.sql](./ejercicios/11-centro-salud/operaciones.sql)                                         |
| 12  | Publicidad en Emisoras de Radio       | `ej12_radio_publicidad` | [README + DER](./ejercicios/12-publicidad-emisoras-radio/README.md)        | [estructura.sql](./ejercicios/12-publicidad-emisoras-radio/estructura.sql) · [operaciones.sql](./ejercicios/12-publicidad-emisoras-radio/operaciones.sql)               |
| 13  | Guardería Infantil                    | `ej13_guarderia`        | [README + DER](./ejercicios/13-guarderia/README.md)                        | [estructura.sql](./ejercicios/13-guarderia/estructura.sql) · [operaciones.sql](./ejercicios/13-guarderia/operaciones.sql)                                               |
| 14  | OCIT — Contratos de Investigación     | `ej14_ocit_contratos`   | [README + DER](./ejercicios/14-ocit-contratos-investigacion/README.md)     | [estructura.sql](./ejercicios/14-ocit-contratos-investigacion/estructura.sql) · [operaciones.sql](./ejercicios/14-ocit-contratos-investigacion/operaciones.sql)         |
| 15  | Agencia Inmobiliaria                  | `ej15_inmobiliaria`     | [README + DER](./ejercicios/15-agencia-inmobiliaria/README.md)             | [estructura.sql](./ejercicios/15-agencia-inmobiliaria/estructura.sql) · [operaciones.sql](./ejercicios/15-agencia-inmobiliaria/operaciones.sql)                         |
| 16  | ONG de Ayuda Humanitaria              | `ej16_ong_ayuda`        | [README + DER](./ejercicios/16-ong-ayuda-humanitaria/README.md)            | [estructura.sql](./ejercicios/16-ong-ayuda-humanitaria/estructura.sql) · [operaciones.sql](./ejercicios/16-ong-ayuda-humanitaria/operaciones.sql)                       |
| 17  | Matronas y Preparación al Parto       | `ej17_matronas`         | [README + DER](./ejercicios/17-matronas-preparacion-parto/README.md)       | [estructura.sql](./ejercicios/17-matronas-preparacion-parto/estructura.sql) · [operaciones.sql](./ejercicios/17-matronas-preparacion-parto/operaciones.sql)             |

---

## Ejecutar localmente con `pnpm`

```bash
pnpm install
pnpm run validate:sql   # Valida los 17 ejercicios en PostgreSQL real (PGlite)
pnpm run dev            # Levanta la plataforma web interactiva
pnpm run build          # Genera el build estático para GitHub Pages
```
