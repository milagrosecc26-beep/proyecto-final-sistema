# AulaControl – Sistema de asistencia para academia universitaria

Aplicación PHP con arquitectura MVC sencilla, preparada para Apache/Nginx y MySQL 8/MariaDB.

## Funcionalidades
- Inicio de sesión con roles `ADMIN` y `TEACHER`.
- Dashboard con indicadores diarios.
- CRUD de alumnos (crear, listar/buscar, editar y retirar).
- CRUD de grupos (crear, listar, editar y eliminar cuando no tienen dependencias).
- Registro diario por grupo: presente, tardanza, ausente y justificado.
- Reporte por rango de fechas y grupo, imprimible.
- PDO y consultas preparadas, contraseñas con `password_hash`, CSRF, escape HTML, control por roles y registro de errores.

## Requisitos
PHP 8.2+ con `pdo_mysql`, MySQL 8 o MariaDB, Apache con mod_rewrite o Nginx configurado para enviar rutas a `public/index.php`.

## Instalación local (XAMPP/Laragon)
1. Copia la carpeta `asistencia_academia` en la carpeta web (por ejemplo `C:/laragon/www/`).
2. Crea la base importando `database/academia_asistencia.sql` desde phpMyAdmin o consola.
3. Copia `.env.example` como `.env` y configura `DB_HOST`, `DB_NAME`, `DB_USER`, `DB_PASS` y `APP_URL`.
4. Para Laragon con la carpeta en `http://localhost/asistencia_academia/public`, usa `APP_URL=http://localhost/asistencia_academia/public`.
5. Abre `http://localhost/asistencia_academia/public/`.

### Credenciales de demostración
- Administrador: `admin` / `Admin123*`
- Docente: `docente` / `Docente123*`

Cambia estas contraseñas antes de publicar el sistema en Internet. Los usuarios y datos son ficticios.

## Despliegue AWS (resumen)
1. Usa Ubuntu Server 24.04 LTS, EC2, Security Group con SSH limitado a tu IP, HTTP/HTTPS públicos y MySQL sin exposición pública.
2. Instala Apache/Nginx, PHP 8.2+ y `php-mysql`; instala MySQL/MariaDB y crea un usuario dedicado.
3. Sube el proyecto. Configura el DocumentRoot del sitio hacia la carpeta `public/` (no hacia la raíz del proyecto).
4. Crea la base `academia_asistencia`, importa `database/academia_asistencia.sql` y configura `.env` con credenciales seguras. No subas `.env` al repositorio.
5. Ajusta `APP_URL` a tu dominio, habilita rewrite y verifica que los logs en `storage/logs/` sean escribibles por el usuario del servidor web.
6. Apunta DuckDNS/DNS a la IP pública/Elastic IP. Configura Certbot/Let's Encrypt y redirección HTTP→HTTPS.
7. Comprueba login, CRUD, asistencia, reportes, backup y monitoreo desde una red externa.

Para Apache, habilita `mod_rewrite` y permite `AllowOverride All` en el VirtualHost. El sitio debe apuntar a `.../asistencia_academia/public`.

## Arquitectura
`public/index.php` (front controller) → `routes/web.php` (router) → `app/Controllers` → `app/Models` (PDO) → `app/Views`.

## Variables de entorno
Ver `.env.example`. No publiques `.env`, claves SSH ni contraseñas de AWS.

## Base de datos
Seis tablas relacionadas: `users`, `profiles`, `groups_academy`, `students`, `attendance_sessions`, `attendance_records`. El script SQL incluye datos ficticios de prueba.

## Rutas principales
- `/login`
- `/` dashboard
- `/students` y `/groups`
- `/attendance` registro e historial
- `/attendance/report`

## Nota sobre alcance
Versión académica inicial. Antes de producción real, añade política de contraseñas, rate limiting, auditoría de cambios y pruebas automatizadas. La sesión usa cookie `Secure` automáticamente cuando HTTPS está activo. No es un sistema institucional certificado.
