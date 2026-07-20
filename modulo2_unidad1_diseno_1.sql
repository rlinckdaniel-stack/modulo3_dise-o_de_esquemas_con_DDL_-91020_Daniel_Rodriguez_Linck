-- ============================================================
-- RetailPro | Módulo 2 - Unidad 1: Diseño de estructuras
-- Definición de tablas: clientes y productos
-- Compatible con PostgreSQL y SQL Server
-- ============================================================

-- ------------------------------------------------------------
-- Tabla: clientes
-- ------------------------------------------------------------
CREATE TABLE clientes (
    id_cliente INT,               -- Identificador numérico único del cliente. INT alcanza y sobra para IDs secuenciales.
    nombre VARCHAR(100),          -- Texto corto de longitud variable, con tope de 100 caracteres, suficiente para nombres y apellidos.
    perfil_bio TEXT,              -- Texto libre sin límite práctico de longitud: apto para notas o biografía extensa.
    fecha_registro DATE           -- Solo interesa el día del alta, sin hora, por eso DATE y no DATETIME/TIMESTAMP.
);

-- ------------------------------------------------------------
-- Tabla: productos
-- ------------------------------------------------------------
CREATE TABLE productos (
    id_producto INT,              -- Identificador numérico único del producto.
    descripcion VARCHAR(255),     -- Texto de hasta 255 caracteres, estándar para nombres/descripciones de producto.
    precio DECIMAL(10,2),         -- DECIMAL (no FLOAT) para dinero: evita errores de redondeo por representación binaria.
                                   -- 10 dígitos totales, 2 decimales -> soporta hasta 99.999.999,99.
    esta_activo SMALLINT          -- Bandera 0/1 para indicar si el producto está a la venta.
                                   -- Se usa SMALLINT en lugar de texto ('activo'/'inactivo') porque es más liviano
                                   -- y evita inconsistencias de escritura (mayúsculas, espacios, typos).
);
