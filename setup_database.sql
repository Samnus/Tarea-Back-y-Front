-- Crear la base de datos
CREATE DATABASE IF NOT EXISTS universidad CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE universidad;

-- Crear tabla de tipos de sangre
CREATE TABLE IF NOT EXISTS tipos_sangre (
  id_tipo_sangre INT AUTO_INCREMENT PRIMARY KEY,
  sangre VARCHAR(5) NOT NULL
);

-- Crear tabla de estudiantes
CREATE TABLE IF NOT EXISTS estudiantes (
  id_estudiante INT AUTO_INCREMENT PRIMARY KEY,
  carne VARCHAR(4) NOT NULL UNIQUE,
  nombres VARCHAR(100) NOT NULL,
  apellidos VARCHAR(100) NOT NULL,
  direccion VARCHAR(200),
  telefono VARCHAR(20),
  correo_electronico VARCHAR(150),
  id_tipo_sangre INT NOT NULL,
  fecha_nacimiento DATE,
  CONSTRAINT fk_estudiantes_tipos_sangre
    FOREIGN KEY (id_tipo_sangre) REFERENCES tipos_sangre(id_tipo_sangre)
    ON UPDATE CASCADE ON DELETE RESTRICT
);

-- Insertar tipos de sangre iniciales
INSERT IGNORE INTO tipos_sangre (sangre) VALUES 
('A+'),('A-'),('B+'),('B-'),('AB+'),('AB-'),('O+'),('O-');