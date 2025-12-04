
CREATE DATABASE IF NOT EXISTS gestion_tareas
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;

USE gestion_tareas

-- Tabla PROYECTOS
CREATE TABLE proyectos (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    descripcion VARCHAR(500),
    fecha_inicio DATE,
    fecha_fin DATE,
    estado VARCHAR(20) NOT NULL
    -- Valores esperados: 'PLANIFICADO', 'EN_PROGRESO', (usare enums) 'COMPLETADO', 'PAUSADO'
);

-- Tabla USUARIOS
CREATE TABLE usuarios (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE
);

-- Tabla TAREAS
CREATE TABLE tareas (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    titulo VARCHAR(150) NOT NULL,
    descripcion VARCHAR(1000),
    estado VARCHAR(20) NOT NULL,
    -- Valores esperados: 'PENDIENTE', 'EN_PROGRESO', 'COMPLETADA', 'BLOQUEADA'

    prioridad VARCHAR(20) NOT NULL,
    -- Valores esperados: 'BAJA', 'MEDIA', 'ALTA'

    fecha_creacion DATE NOT NULL DEFAULT (CURRENT_DATE),
    fecha_vencimiento DATE,
    
    proyecto_id BIGINT NOT NULL,
    usuario_id BIGINT NULL,

    CONSTRAINT fk_tarea_proyecto
      FOREIGN KEY (proyecto_id) REFERENCES proyectos(id),

    CONSTRAINT fk_tarea_usuario
      FOREIGN KEY (usuario_id) REFERENCES usuarios(id)
);
