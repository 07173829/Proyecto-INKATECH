# InkaRoom: base de datos para alquiler de viviendas universitarias

Base de datos relacional en **SQL Server** para InkaRoom, una plataforma que conecta a estudiantes universitarios con arrendadores de viviendas. Proyecto universitario (UPC).

## Qué incluye

- **17 tablas:** arrendadores, viviendas, universitarios, universidades y carreras, contratos, visitas, reseñas, pagos, comprobantes, descuentos, verificación, auditoría e historial de precios.
- **Más de 400 registros** de prueba para todas las tablas.
- **7 funciones** de análisis: porcentaje de ocupación, ingreso promedio por arrendador, viviendas por ubicación, estadísticas por universidad, viviendas sobre el precio promedio y más.
- **2 procedimientos almacenados** de reportes (arrendadores por ocupación y pagos por método).
- **Trigger** de auditoría que registra cada contrato nuevo.

## Cómo usarlo

Abre `InkaRoom_Final.sql` en SQL Server Management Studio y ejecútalo completo. El script crea la base `InkaRoom`, las tablas, los datos y los objetos de consulta.

## Stack

SQL Server · T-SQL
