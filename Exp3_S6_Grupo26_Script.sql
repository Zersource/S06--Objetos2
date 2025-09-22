-- =====================================================

CREATE DATABASE IF NOT EXISTS Cine_DB
DEFAULT CHARACTER SET utf8mb4
DEFAULT COLLATE utf8mb4_general_ci;

-- Base de datos creada
USE Cine_DB;

-- Cartelera 
CREATE TABLE Cartelera (
    id INT AUTO_INCREMENT PRIMARY KEY COMMENT 'Identificador único de la película',
    titulo VARCHAR(150) NOT NULL COMMENT 'Título de la película (máximo 150 caracteres)',
    director VARCHAR(50) NOT NULL COMMENT 'Director de la película (máximo 50 caracteres)',
    anio INT NOT NULL COMMENT 'Año de estreno de la película',
    duracion INT NOT NULL COMMENT 'Duración de la película en minutos',
    genero ENUM(
        'Comedia',
        'Drama', 
        'Acción',
        'Terror',
        'Romance',
        'Ciencia Ficción'
    ) NOT NULL COMMENT 'Género cinematográfico de la película'
) ENGINE=InnoDB 
  DEFAULT CHARSET=utf8mb4 
  COLLATE=utf8mb4_general_ci
  COMMENT='Tabla para almacenar información de películas en cartelera';

-- Datos de prueba para revisar funcionamiento
INSERT INTO Cartelera (titulo, director, anio, duracion, genero) VALUES
('El Padrino', 'Francis Ford Coppola', 1972, 175, 'Drama'),
('Titanic', 'James Cameron', 1997, 195, 'Romance'),
('Batman', 'Tim Burton', 1989, 126, 'Acción'),
('El Exorcista', 'William Friedkin', 1973, 122, 'Terror'),
('La Vida es Bella', 'Roberto Benigni', 1997, 116, 'Comedia'),
('Blade Runner', 'Ridley Scott', 1982, 117, 'Ciencia Ficción');


SELECT 'Datos insertados correctamente en la tabla Cartelera' AS Mensaje;
SELECT COUNT(*) AS Total_Peliculas FROM Cartelera;

-- Estructura
DESCRIBE Cartelera;

-- Verificación de registros
SELECT 
    id,
    titulo,
    director,
    anio,
    duracion,
    genero
FROM Cartelera
ORDER BY anio ASC;


-- =====================================================
