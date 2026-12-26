# MySQL Colombia Real Estate Analysis

SQL analysis of property sales, rental prices, and vacancy across Colombian cities, built from scratch in MySQL: database design, CSV loading, and business analysis queries.

**Author:** Gabriel Montaño

## Business Questions
- How much was sold in each city?
- What is the vacancy rate of the portfolio?
- Which property type generates the highest average rent?
- Who are the top 5 clients by total purchases?

## Database Schema

| Table | Description | Key Fields |
|---|---|---|
| `Ciudades` | Cities and departments | `ID_Ciudad`, `Ciudad`, `Departamento`, `Poblacion` |
| `Propiedades` | Property inventory | `ID_Propiedad`, `Ciudad`, `Tipo`, `Area_m2`, `Precio_Arriendo`, `Estado` |
| `Ventas` | Sales transactions | `ID_Venta`, `ID_Propiedad` (FK), `Fecha`, `Monto`, `Cliente` |

**Dataset:** 20 cities, 20 properties, 20 sales

## Tools & Skills
- MySQL 8.4
- Database and table design with primary / foreign keys
- `LOAD DATA INFILE` for bulk CSV loading
- `JOIN`, `GROUP BY`, `COUNT`, `SUM`, `AVG`, subqueries, `UNION ALL`

## How to Run
1. Place `Ciudades.csv`, `Propiedades.csv`, and `Ventas.csv` in your MySQL uploads folder:
   `C:/ProgramData/MySQL/MySQL Server 8.4/Uploads/`
2. Run the full SQL script in MySQL Workbench.
3. Verify the load: each table should return **20 rows**.

```sql
SELECT 'Ciudades' AS Tabla, COUNT(*) AS Total FROM Ciudades
UNION ALL
SELECT 'Propiedades', COUNT(*) FROM Propiedades
UNION ALL
SELECT 'Ventas', COUNT(*) FROM Ventas;
```

## Analysis Queries

### 1. Total sales by city
```sql
SELECT p.Ciudad, COUNT(v.ID_Venta) AS Num_Ventas, SUM(v.Monto) AS Total_Vendido
FROM Propiedades p
JOIN Ventas v ON p.ID_Propiedad = v.ID_Propiedad
GROUP BY p.Ciudad
ORDER BY Total_Vendido DESC;
```

### 2. Vacancy rate
```sql
SELECT Estado, COUNT(*) AS Cantidad,
  ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM Propiedades), 1) AS Porcentaje
FROM Propiedades
GROUP BY Estado;
```

### 3. Average rent by property type
```sql
SELECT Tipo, COUNT(*) AS Cantidad, AVG(Precio_Arriendo) AS Arriendo_Promedio
FROM Propiedades
GROUP BY Tipo
ORDER BY Arriendo_Promedio DESC;
```

### 4. Top 5 clients
```sql
SELECT Cliente, COUNT(*) AS Num_Compras, SUM(Monto) AS Total_Comprado
FROM Ventas
GROUP BY Cliente
ORDER BY Total_Comprado DESC
LIMIT 5;
```

## What This Project Shows
- End-to-end SQL workflow: schema design → data loading → validation → analysis
- Translating business questions into queries
- Working with relational data across multiple tables
