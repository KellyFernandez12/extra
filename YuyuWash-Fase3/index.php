<?php
declare(strict_types=1);

$conexionCorrecta = false;
$numeroTablas = 0;

try {
    require __DIR__ . '/conexion.php';
    $resultado = $conexion->query('SHOW TABLES');
    $numeroTablas = $resultado->num_rows;
    $conexionCorrecta = true;
} catch (Throwable $error) {
    // Los detalles se guardan en el registro del servidor, no se muestran al público.
    error_log('YuyuWash: error de conexión o consulta: ' . $error->getMessage());
}
?>
<!doctype html>
<html lang="es">
<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <meta name="description" content="Página inicial de configuración de YuyuWash.">
    <title>YuyuWash | Preparación</title>
    <link rel="stylesheet" href="css/estilos.css">
</head>
<body>
    <?php require __DIR__ . '/partes/cabecera.php'; ?>

    <main class="contenedor">
        <section class="tarjeta estado" aria-labelledby="titulo-estado">
            <p class="etiqueta">Fase 3 · Preparación</p>
            <h1 id="titulo-estado">Tu proyecto YuyuWash</h1>

            <?php if ($conexionCorrecta): ?>
                <div class="mensaje mensaje-exito" role="status">
                    <strong>Conexión correcta</strong>
                    <span>La aplicación se conectó a MySQL.</span>
                </div>
                <p class="conteo">Tablas encontradas: <strong><?= (int) $numeroTablas ?></strong></p>
                <?php if ($numeroTablas === 0): ?>
                    <p class="nota">La conexión funciona, pero la base de datos todavía no contiene tablas. Importa el archivo <code>db.sql</code>.</p>
                <?php endif; ?>
            <?php else: ?>
                <div class="mensaje mensaje-error" role="alert">
                    <strong>No se pudo conectar</strong>
                    <span>Verifica que exista <code>conexion.php</code> y que sus datos coincidan con los de tu servidor MySQL.</span>
                </div>
                <p class="nota">Por seguridad, los detalles técnicos no se muestran en esta página. Revisa el registro de errores de PHP si el problema continúa.</p>
            <?php endif; ?>
        </section>

        <section class="tarjeta" id="siguiente-paso" aria-labelledby="titulo-paso">
            <h2 id="titulo-paso">Siguiente paso</h2>
            <p>Cuando confirmes la conexión y la importación de las tablas, guarda esta versión en GitHub y continúa con la primera iteración del CRUD.</p>
        </section>
    </main>

    <?php require __DIR__ . '/partes/pie.php'; ?>
</body>
</html>
