# Off-Side · Base de datos

Script SQL (MySQL / MariaDB) con la base de datos de **Off-Side**, la app para organizar partidos y eventos deportivos.

## Tablas
| Tabla | Descripción |
|---|---|
| `usuarios` | Usuarios registrados |
| `deportes` | Deportes disponibles y número de participantes |
| `instalaciones` | Instalaciones deportivas y su ubicación |
| `sesiones` | Partidos/eventos: fecha, hora, instalación, deporte y organizador |
| `actividades` | Usuarios apuntados a cada sesión |
| `equipo` | Equipos y sus estadísticas |
| `liga` / `torneo` | Competiciones por equipos |
| `material` | Credenciales asociadas a cada usuario |

Los datos de ejemplo están anonimizados.

## Cómo importarla
```bash
mysql -u root -p < offside.sql
```
O impórtala desde phpMyAdmin / MySQL Workbench.

## Proyectos relacionados
- [off-Side-App](https://github.com/javiSaugar/off-Side-App): app móvil Android
- [Off-Side-Web](https://github.com/javiSaugar/Off-Side-Web): web de presentación
