# Proyecto: Gestión de Inventario y Registro de Ventas — Unube

##  Descripción del Proyecto
Este repositorio contiene la solución técnica para el módulo de gestión de inventarios y registro de ventas de la plataforma **Unube**. Incluye el modelo relacional normalizado, scripts automatizados con disparadores (Triggers), vistas analíticas, procedimientos almacenados para validación de stock y funciones de cálculo.

---

## 👤 Información del Desarrollador
* **Nombre:** Erick Alberto Coyoc López
* **Rol:** Líder de Implementación / Desarrollador SQL
* **Motor de Base de Datos:** Oracle Database
* **Entorno de Desarrollo:** JetBrains DataGrip

---

## 📁 Estructura del Repositorio

```text
Inube/
├── scripts/
│   ├── 01_creacion_tablas.sql   # Definición de tablas, secuencias y comentarios
│   ├── 02_inserciones.sql        # Carga inicial de datos de prueba
│   ├── 03_vistas.sql             # Vistas de catálogo y detalle de ventas
│   ├── 04_funciones_sp.sql       # Triggers, Stored Procedure de venta y funciones
│   └── 05_pruebas.sql            # Pruebas unitarias de validación e integración
├── evidencias/                   # Capturas de pantalla con los resultados exitosos
├── der/                          # Diagrama Entidad-Relación (DER)
└── README.md                     # Documentación general del proyecto
