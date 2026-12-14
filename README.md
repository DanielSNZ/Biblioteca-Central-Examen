# Biblioteca Central Universitaria

Proyecto de examen final - Taller de Base de Datos.
Duoc UC.

## Descripción

Sistema de gestión bibliotecaria que permite administrar
libros, usuarios y préstamos mediante dos microservicios
con bases de datos Oracle y MongoDB.

## Tecnologías utilizadas

- HTML, CSS y JavaScript.
- Node.js y Express.
- MongoDB y MongoDB Compass.
- Oracle Cloud y PL/SQL.
- Git y GitHub.

## 1. Requisitos de instalación

- Node.js.
- Git.
- Visual Studio Code.
- MongoDB Community Server.
- MongoDB Compass.
- Wallet de Oracle.
- Conexión a Internet para Oracle Cloud.

## 2. Descargar el proyecto

Iniciar sesión en GitHub con una cuenta autorizada.

```powershell
git clone https://github.com/DanielSNZ/Biblioteca-Central-Examen.git
cd Biblioteca-Central-Examen
```

Abrir la carpeta del proyecto en Visual Studio Code.

## 3. Configurar MongoDB

Abrir MongoDB Compass y conectarse mediante:

mongodb://localhost:27017/

Crear una base de datos llamada:

biblioteca_central

Crear las siguientes colecciones:

- libros
- usuarios
- prestamos

Importar los archivos JSON correspondientes desde
la carpeta Respaldo-MongoDB utilizando Add Data
y luego Import JSON or CSV file.

Importar cada archivo en su colección correspondiente.
No importar dos veces los mismos datos.

## 4. Ejecutar microservicio MongoDB

Abrir una terminal en la carpeta principal del proyecto.

```powershell
npm.cmd install
node server.js
```

El microservicio MongoDB funciona en el puerto 3000.

Mantener esta terminal abierta.

## 5. Configurar Oracle

El proyecto utiliza una base de datos Oracle Cloud.

La carpeta Wallet y las contraseñas se entregan
por separado por motivos de seguridad.

La base de datos Oracle debe estar disponible.

Los archivos PL/SQL se encuentran en SQL-Oracle.

Si se utiliza la base de datos Oracle original,
no es necesario ejecutar nuevamente los scripts SQL.

## 6. Ejecutar microservicio Oracle

Abrir una segunda terminal en Visual Studio Code.

```powershell
cd microservicio-oracle
npm.cmd install
```

Configurar las variables de entorno:

```powershell
$env:WALLET_DIR = Read-Host "Ruta de la carpeta Wallet"
$env:ORACLE_PASSWORD = Read-Host "Contraseña de Oracle ADMIN"
$env:WALLET_PASSWORD = Read-Host "Contraseña del Wallet"
```

Ingresar los datos correspondientes cuando sean solicitados.

Ejecutar el microservicio:

```powershell
node server.js
```

El microservicio Oracle funciona en el puerto 3001.

Mantener esta terminal abierta.

## 7. Abrir la aplicación

Ingresar desde el navegador a:

http://localhost:3000

Desde la aplicación se puede acceder a las secciones
de MongoDB y Oracle PL/SQL.

## 8. Comprobar los microservicios

MongoDB:

- http://localhost:3000/api/libros
- http://localhost:3000/api/usuarios
- http://localhost:3000/api/prestamos

Oracle:

- http://localhost:3001/api/oracle/estado
- http://localhost:3001/api/oracle/libros
- http://localhost:3001/api/oracle/usuarios
- http://localhost:3001/api/oracle/prestamos

## 9. Arquitectura

Frontend HTML, CSS y JavaScript.

Microservicio MongoDB:
- Puerto 3000.
- Base de datos no relacional.
- Gestión de libros, usuarios y préstamos.

Microservicio Oracle:
- Puerto 3001.
- Base de datos relacional.
- Procedimientos, funciones, packages y triggers.
- Registro de préstamos y cálculo de multas.

Ambas bases de datos funcionan de manera independiente.

## 10. Seguridad

No se incluyen contraseñas, archivos Wallet ni
dependencias node_modules en el repositorio.

Las dependencias se instalan mediante npm.

## Proyecto académico

Taller de Base de Datos - Duoc UC.
Evaluación Final 2026.