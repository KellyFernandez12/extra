<?php
declare(strict_types=1);

/*
 * Copia este archivo como conexion.php y sustituye los valores de ejemplo
 * por los datos que te proporciona tu servidor MySQL.
 * No subas conexion.php a GitHub.
 */
mysqli_report(MYSQLI_REPORT_ERROR | MYSQLI_REPORT_STRICT);

$host = 'localhost';
$usuario = 'TU_USUARIO_MYSQL';
$contrasena = 'TU_CONTRASENA_MYSQL';
$baseDatos = 'TU_BASE_DE_DATOS';

$conexion = new mysqli($host, $usuario, $contrasena, $baseDatos);
$conexion->set_charset('utf8mb4');
