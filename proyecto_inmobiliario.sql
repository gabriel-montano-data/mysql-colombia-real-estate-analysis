-- =============================================
-- PROYECTO INMOBILIARIO - COLOMBIA
-- Autor: Gabriel Montaño
-- Base de datos: proyecto_inmobiliario
-- Descripcion: Analisis de ventas y vacancia
-- =============================================

-- 1. CREAR BASE DE DATOS
CREATE DATABASE IF NOT EXISTS proyecto_inmobiliario;
USE proyecto_inmobiliario;

-- 2. CREAR TABLAS
-- ---------------------------------------------
-- Tabla: Ciudades
-- ---------------------------------------------
CREATE TABLE IF NOT EXISTS Ciudades (
    ID_Ciudad VARCHAR(10) PRIMARY KEY,
    Ciudad VARCHAR(100) NOT NULL,
    Departamento VARCHAR(100) NOT NULL,
    Poblacion INT
);

-- ---------------------------------------------
-- Tabla: Propiedades
-- ---------------------------------------------
CREATE TABLE IF NOT EXISTS Propiedades (
    ID_Propiedad VARCHAR(10) PRIMARY KEY,
    Ciudad VARCHAR(100) NOT NULL,
    Tipo VARCHAR(50) NOT NULL,
    Area_m2 DECIMAL(10,2),
    Precio_Arriendo DECIMAL(12,2),
    Estado VARCHAR(50) NOT NULL
);

-- ---------------------------------------------
-- Tabla: Ventas
-- ---------------------------------------------
CREATE TABLE IF NOT EXISTS Ventas (
    ID_Venta VARCHAR(10) PRIMARY KEY,
    ID_Propiedad VARCHAR(10) NOT NULL,
    Fecha DATE NOT NULL,
    Monto DECIMAL(12,2) NOT NULL,
    Cliente VARCHAR(150) NOT NULL,
    FOREIGN KEY (ID_Propiedad) REFERENCES Propiedades(ID_Propiedad)
);

-- 3. CARGA DE DATOS
-- OJO: Los CSV deben estar en:
-- C:/ProgramData/MySQL/MySQL Server 8.4/Uploads/
-- ---------------------------------------------

-- LIMPIAR TABLAS ANTES DE CARGAR (pa' no duplicar, pana)
SET FOREIGN_KEY_CHECKS = 0;
TRUNCATE TABLE Ventas;
TRUNCATE TABLE Propiedades;
TRUNCATE TABLE Ciudades; 
SET FOREIGN_KEY_CHECKS = 1;


LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.4/Uploads/Ciudades.csv'
INTO TABLE proyecto_inmobiliario.Ciudades
FIELDS TERMINATED BY ';'
ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS;

LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.4/Uploads/Propiedades.csv'
INTO TABLE proyecto_inmobiliario.Propiedades
FIELDS TERMINATED BY ';'
ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS;

LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.4/Uploads/Ventas.csv'
INTO TABLE proyecto_inmobiliario.Ventas
FIELDS TERMINATED BY ';'
ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS;

-- 4. VERIFICACION - TIENE QUE SALIR 20, 20, 20
SELECT 'Ciudades' AS Tabla, COUNT(*) AS Total FROM proyecto_inmobiliario.Ciudades
UNION ALL
SELECT 'Propiedades', COUNT(*) FROM proyecto_inmobiliario.Propiedades
UNION ALL
SELECT 'Ventas', COUNT(*) FROM proyecto_inmobiliario.Ventas;

-- =============================================
-- 5. CONSULTAS DE ANALISIS
-- =============================================

-- 5.1 ¿Cuanto se vendio por ciudad?
SELECT 
    p.Ciudad,
    COUNT(v.ID_Venta) AS Num_Ventas,
    SUM(v.Monto) AS Total_Vendido
FROM proyecto_inmobiliario.Propiedades p
JOIN proyecto_inmobiliario.Ventas v ON p.ID_Propiedad = v.ID_Propiedad
GROUP BY p.Ciudad
ORDER BY Total_Vendido DESC;

-- 5.2 ¿Cual es la tasa de vacancia?
SELECT 
    Estado,
    COUNT(*) AS Cantidad,
    ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM proyecto_inmobiliario.Propiedades), 1) AS Porcentaje
FROM proyecto_inmobiliario.Propiedades
GROUP BY Estado;

-- 5.3 ¿Que tipo de propiedad deja mas plata?
SELECT 
    Tipo,
    COUNT(*) AS Cantidad,
    AVG(Precio_Arriendo) AS Arriendo_Promedio
FROM proyecto_inmobiliario.Propiedades
GROUP BY Tipo
ORDER BY Arriendo_Promedio DESC;

-- 5.4 Top 5 clientes que mas compraron
SELECT 
    Cliente,
    COUNT(*) AS Num_Compras,
    SUM(Monto) AS Total_Comprado
FROM proyecto_inmobiliario.Ventas
GROUP BY Cliente
ORDER BY Total_Comprado DESC
LIMIT 5;