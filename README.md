# Análisis Inmobiliario - Colombia 🇨🇴

Análisis de ventas y vacancia inmobiliaria en Colombia utilizando **MySQL**.

Proyecto de análisis de datos con 3 tablas relacionadas: Ciudades, Propiedades y Ventas.

## 📊 Datos

| Tabla | Registros | Descripción |
| --- | --- | --- |
| Ciudades | 20 | Ciudades de Colombia y su población |
| Propiedades | 20 | Propiedades en arriendo / venta |
| Ventas | 20 | Ventas realizadas en 2026 |

## 🗂️ Estructura del Proyecto


## 🛠️ Tecnologías

- MySQL 8.4
- MySQL Workbench
- GitHub

## 🗄️ Modelo de Datos

**Ciudades** (ID_Ciudad, Ciudad, Departamento, Poblacion)
**Propiedades** (ID_Propiedad, Ciudad, Tipo, Area_m2, Precio_Arriendo, Estado)
**Ventas** (ID_Venta, ID_Propiedad, Fecha, Monto, Cliente)

Relación: `Propiedades.ID_Propiedad` → `Ventas.ID_Propiedad`

## 📥 Cómo correr el proyecto

1. Clona el repositorio o descarga los archivos.
2. Copia los archivos `.csv` a la carpeta:
   `C:/ProgramData/MySQL/MySQL Server 8.4/Uploads/`
3. Abre `proyecto_inmobiliario.sql` en MySQL Workbench.
4. Ejecuta todo el script. El script crea la base de datos, las tablas, carga los datos y corre las consultas.

> El script incluye `SET FOREIGN_KEY_CHECKS = 0` para permitir limpiar las tablas antes de la carga sin errores de llave foránea.

## 🔍 Análisis Realizado

### 1. Total vendido por ciudad
Ventas y monto total por ciudad, usando `JOIN` + `GROUP BY`.

### 2. Tasa de vacancia
Porcentaje de propiedades por estado: Disponible, Arrendado, Vendido.

### 3. Arriendo promedio por tipo de propiedad
Comparación de arriendo promedio entre Apartamento, Casa, Oficina y Local Comercial.

### 4. Top 5 clientes
Clientes con mayor monto total comprado.

## 📈 Resultados Destacados

- 20 ciudades analizadas.
- 20 propiedades cargadas.
- 20 ventas registradas.
- Identificación de las ciudades con mayor volumen de ventas.
- Identificación del tipo de propiedad con mayor arriendo promedio.

## 👨‍💻 Autor

**Gabriel Montaño**
Proyecto de análisis de datos - Barranquilla, Colombia.
