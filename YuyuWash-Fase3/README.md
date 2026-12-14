# YuyuWash — Fase 3: preparación y primer despliegue

Esqueleto académico de la aplicación para confirmar que PHP puede conectarse a MySQL. Esta entrega todavía no contiene registro, inicio de sesión ni CRUD.

## Estructura

```text
YuyuWash-Fase3/
├── .gitignore
├── README.md
├── db.sql
├── conexion.ejemplo.php
├── index.php
├── css/
│   └── estilos.css
├── js/
└── partes/
    ├── cabecera.php
    └── pie.php
```

## Preparación local

1. Instala o inicia PHP 8 y MySQL/MariaDB. Crea una base de datos para el proyecto en tu entorno local.
2. Importa `db.sql` dentro de esa base de datos. En phpMyAdmin puedes seleccionar la base, abrir la pestaña **Importar** y elegir el archivo. El script crea las cuatro tablas, no la base de datos.
3. En esta carpeta, crea una copia de `conexion.ejemplo.php` llamada `conexion.php`.
4. Edita `conexion.php` y reemplaza los valores de ejemplo por el host, usuario, contraseña y nombre de base de datos de tu MySQL local. No compartas ni publiques ese archivo.
5. Desde una terminal, entra a esta carpeta y ejecuta:

   ```bash
   php -S localhost:8000
   ```

6. Abre `http://localhost:8000`. La página debe mostrar **Conexión correcta** y el total de tablas encontradas (4 si importaste el esquema completo).

## Publicación en DomCloud

1. Crea la base de datos y el usuario MySQL desde el panel de DomCloud. Copia los datos de conexión que te indique el panel; no supongas que el host siempre es `localhost`.
2. Importa `db.sql` en la base asignada. Si el panel no permite importar desde un archivo, usa el procedimiento de importación que ofrezca el proveedor.
3. Sube los archivos del proyecto al directorio web asignado por DomCloud. Puedes subirlos mediante el método que permita tu configuración (por ejemplo, Git o administrador de archivos).
4. En el servidor, crea `conexion.php` a partir de `conexion.ejemplo.php` y coloca los datos de conexión reales. **No agregues `conexion.php` al repositorio ni lo compartas en capturas públicas.**
5. Abre la URL de tu sitio y comprueba el mensaje de conexión y el conteo de tablas.
6. Si aparece un error, verifica la base seleccionada, el usuario y contraseña MySQL, los permisos del usuario y que `conexion.php` esté en la raíz junto a `index.php`. Revisa el registro de errores PHP desde el panel.

> La ubicación del directorio web, el host MySQL y el método de despliegue dependen de la configuración de tu cuenta DomCloud; utiliza los valores que te muestra tu panel o tu docente.

## GitHub: primer commit

Antes de subir el proyecto, confirma que `.gitignore` está en la raíz y que `conexion.php` está excluido. Puedes verificarlo con:

```bash
git status --short
git check-ignore conexion.php
```

Si Git ya estaba inicializado, verifica que `conexion.php` no haya sido agregado anteriormente. `.gitignore` no retira automáticamente un archivo que ya se rastrea.

Luego crea el repositorio remoto según las instrucciones de clase y registra esta fase:

```bash
git add .
git status --short
git commit -m "F3: estructura y primer despliegue"
```

No pegues aquí las credenciales reales de MySQL. Si necesitas ayuda con un error, comparte el mensaje ocultando contraseñas, tokens, nombres privados y datos de conexión sensibles.
