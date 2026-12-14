-- YuyuWash: ejecutar dentro de la base de datos creada en el panel del hosting.
-- No incluyas credenciales ni el nombre de una base de datos que no te haya asignado el proveedor.

CREATE TABLE IF NOT EXISTS usuarios (
    id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    correo VARCHAR(150) NOT NULL,
    password_hash VARCHAR(255) NOT NULL,
    creado_en TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE KEY uq_usuarios_correo (correo)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS lavadoras (
    id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    usuario_id INT UNSIGNED NOT NULL,
    marca VARCHAR(80) NOT NULL,
    modelo VARCHAR(100) NOT NULL,
    numero_serie VARCHAR(80) NOT NULL,
    estado ENUM('operativa', 'mantenimiento', 'inactiva') NOT NULL DEFAULT 'operativa',
    creado_en TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE KEY uq_lavadoras_usuario_serie (usuario_id, numero_serie),
    UNIQUE KEY uq_lavadoras_usuario_id (usuario_id, id),
    CONSTRAINT fk_lavadoras_usuario
        FOREIGN KEY (usuario_id) REFERENCES usuarios(id)
        ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS clientes (
    id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    usuario_id INT UNSIGNED NOT NULL,
    nombre VARCHAR(120) NOT NULL,
    telefono VARCHAR(25) NOT NULL,
    correo VARCHAR(150) NULL,
    creado_en TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE KEY uq_clientes_usuario_id (usuario_id, id),
    KEY idx_clientes_usuario_nombre (usuario_id, nombre),
    CONSTRAINT fk_clientes_usuario
        FOREIGN KEY (usuario_id) REFERENCES usuarios(id)
        ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS rentas (
    id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    usuario_id INT UNSIGNED NOT NULL,
    lavadora_id INT UNSIGNED NOT NULL,
    cliente_id INT UNSIGNED NOT NULL,
    fecha_inicio DATETIME NOT NULL,
    fecha_fin DATETIME NOT NULL,
    precio DECIMAL(10,2) NOT NULL,
    estado ENUM('activa', 'completada', 'cancelada') NOT NULL DEFAULT 'activa',
    creado_en TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    KEY idx_rentas_usuario_inicio (usuario_id, fecha_inicio),
    KEY idx_rentas_usuario_estado (usuario_id, estado),
    KEY idx_rentas_usuario_lavadora (usuario_id, lavadora_id),
    KEY idx_rentas_usuario_cliente (usuario_id, cliente_id),
    CONSTRAINT chk_rentas_fechas CHECK (fecha_fin > fecha_inicio),
    CONSTRAINT chk_rentas_precio CHECK (precio >= 0),
    CONSTRAINT fk_rentas_usuario
        FOREIGN KEY (usuario_id) REFERENCES usuarios(id)
        ON UPDATE CASCADE ON DELETE RESTRICT,
    CONSTRAINT fk_rentas_lavadora
        FOREIGN KEY (usuario_id, lavadora_id)
        REFERENCES lavadoras(usuario_id, id)
        ON UPDATE CASCADE ON DELETE RESTRICT,
    CONSTRAINT fk_rentas_cliente
        FOREIGN KEY (usuario_id, cliente_id)
        REFERENCES clientes(usuario_id, id)
        ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
