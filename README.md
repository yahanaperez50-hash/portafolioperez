# Portafolio Shirley Pérez Ramos

Aplicación web JSP + MySQL desplegada con Docker (Tomcat 9) en Railway.

## Variables de entorno necesarias (Railway)

Cuando conectes el servicio MySQL de Railway a esta app, agrega estas variables
de entorno al servicio web (Railway las genera automáticamente al añadir el
plugin de MySQL, solo cópialas):

- `MYSQLHOST`
- `MYSQLPORT`
- `MYSQLDATABASE`
- `MYSQLUSER`
- `MYSQLPASSWORD`

Si no están presentes, la app usa por defecto `localhost:3307` (modo local).

## Base de datos

El archivo `Base_de_datos.sql` (en la raíz del repo) contiene el script de
creación e inserción de datos. Impórtalo en la base de datos MySQL de Railway
antes de usar la app.
