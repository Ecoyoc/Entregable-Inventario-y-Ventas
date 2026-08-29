-- -----------------------------------------------------------------------------
-- 0. LIMPIEZA PREVENTIVA (Elimina objetos si ya existen para evitar errores)
-- -----------------------------------------------------------------------------
BEGIN
    EXECUTE IMMEDIATE 'DROP TABLE VENTA CASCADE CONSTRAINTS';
EXCEPTION WHEN OTHERS THEN NULL; END;
/
BEGIN
    EXECUTE IMMEDIATE 'DROP TABLE PRODUCTO CASCADE CONSTRAINTS';
EXCEPTION WHEN OTHERS THEN NULL; END;
/
BEGIN
    EXECUTE IMMEDIATE 'DROP TABLE CLIENTE CASCADE CONSTRAINTS';
EXCEPTION WHEN OTHERS THEN NULL; END;
/
BEGIN
    EXECUTE IMMEDIATE 'DROP TABLE CATEGORIA CASCADE CONSTRAINTS';
EXCEPTION WHEN OTHERS THEN NULL; END;
/
BEGIN
    EXECUTE IMMEDIATE 'DROP SEQUENCE SEC_ID_VENTA';
EXCEPTION WHEN OTHERS THEN NULL; END;
/
BEGIN
    EXECUTE IMMEDIATE 'DROP SEQUENCE SEC_ID_PRODUCTO';
EXCEPTION WHEN OTHERS THEN NULL; END;
/
BEGIN
    EXECUTE IMMEDIATE 'DROP SEQUENCE SEC_ID_CLIENTE';
EXCEPTION WHEN OTHERS THEN NULL; END;
/
BEGIN
    EXECUTE IMMEDIATE 'DROP SEQUENCE SEC_ID_CATEGORIA';
EXCEPTION WHEN OTHERS THEN NULL; END;
/

-- -----------------------------------------------------------------------------
-- 1. SECUENCIAS
-- -----------------------------------------------------------------------------
CREATE SEQUENCE SEC_ID_CATEGORIA START WITH 1 INCREMENT BY 1 NOCACHE;
CREATE SEQUENCE SEC_ID_PRODUCTO  START WITH 1 INCREMENT BY 1 NOCACHE;
CREATE SEQUENCE SEC_ID_CLIENTE   START WITH 1 INCREMENT BY 1 NOCACHE;
CREATE SEQUENCE SEC_ID_VENTA     START WITH 1 INCREMENT BY 1 NOCACHE;

-- -----------------------------------------------------------------------------
-- 2. TABLAS
-- -----------------------------------------------------------------------------
CREATE TABLE CATEGORIA (
    ID_CATEGORIA        NUMBER(10)          NOT NULL,
    NOMBRE              VARCHAR2(100)       NOT NULL,
    DESCRIPCION         VARCHAR2(250),
    FECHA_CREACION      DATE DEFAULT SYSDATE NOT NULL,
    FECHA_MODIFICACION  DATE,
    CONSTRAINT PK_CATEGORIA PRIMARY KEY (ID_CATEGORIA)
);

CREATE TABLE PRODUCTO (
    ID_PRODUCTO         NUMBER(10)          NOT NULL,
    NOMBRE              VARCHAR2(150)       NOT NULL,
    PRECIO              NUMBER(12,2)        NOT NULL,
    STOCK               NUMBER(8)           NOT NULL,
    ID_CATEGORIA        NUMBER(10)          NOT NULL,
    DESCRIPCION         VARCHAR2(250),
    ESTATUS             VARCHAR2(20) DEFAULT 'ACTIVO' NOT NULL,
    FECHA_CREACION      DATE DEFAULT SYSDATE NOT NULL,
    FECHA_MODIFICACION  DATE,
    CONSTRAINT PK_PRODUCTO PRIMARY KEY (ID_PRODUCTO),
    CONSTRAINT FK_PRODUCTO_CATEGORIA FOREIGN KEY (ID_CATEGORIA) REFERENCES CATEGORIA (ID_CATEGORIA),
    CONSTRAINT CHK_PRODUCTO_PRECIO CHECK (PRECIO >= 0),
    CONSTRAINT CHK_PRODUCTO_STOCK CHECK (STOCK >= 0)
);

CREATE TABLE CLIENTE (
    ID_CLIENTE          NUMBER(10)          NOT NULL,
    NOMBRE              VARCHAR2(100)       NOT NULL,
    APELLIDOS           VARCHAR2(150)       NOT NULL,
    CORREO              VARCHAR2(150)       NOT NULL,
    TELEFONO            VARCHAR2(20),
    FECHA_REGISTRO      DATE DEFAULT SYSDATE NOT NULL,
    FECHA_CREACION      DATE DEFAULT SYSDATE NOT NULL,
    FECHA_MODIFICACION  DATE,
    CONSTRAINT PK_CLIENTE PRIMARY KEY (ID_CLIENTE),
    CONSTRAINT UQ_CLIENTE_CORREO UNIQUE (CORREO)
);

CREATE TABLE VENTA (
    ID_VENTA            NUMBER(10)          NOT NULL,
    ID_CLIENTE          NUMBER(10)          NOT NULL,
    ID_PRODUCTO         NUMBER(10)          NOT NULL,
    CANTIDAD            NUMBER(6)           NOT NULL,
    FECHA_VENTA         DATE DEFAULT SYSDATE NOT NULL,
    USUARIO_REGISTRO    VARCHAR2(50) DEFAULT USER NOT NULL,
    FECHA_CREACION      DATE DEFAULT SYSDATE NOT NULL,
    FECHA_MODIFICACION  DATE,
    CONSTRAINT PK_VENTA PRIMARY KEY (ID_VENTA),
    CONSTRAINT FK_VENTA_CLIENTE FOREIGN KEY (ID_CLIENTE) REFERENCES CLIENTE (ID_CLIENTE),
    CONSTRAINT FK_PRODUCTO_VENTA FOREIGN KEY (ID_PRODUCTO) REFERENCES PRODUCTO (ID_PRODUCTO),
    CONSTRAINT CHK_VENTA_CANTIDAD CHECK (CANTIDAD > 0)
);

-- -----------------------------------------------------------------------------
-- 3. COMENTARIOS (COMMENT ON)
-- -----------------------------------------------------------------------------
COMMENT ON TABLE CATEGORIA IS 'Tabla que almacena las categorías de los productos en el inventario.';
COMMENT ON COLUMN CATEGORIA.ID_CATEGORIA IS 'Identificador único de la categoría (Clave Primaria).';
COMMENT ON COLUMN CATEGORIA.NOMBRE IS 'Nombre genérico o clasificatorio de la categoría.';
COMMENT ON COLUMN CATEGORIA.DESCRIPCION IS 'Detalle o alcance de los productos pertenecientes a la categoría.';
COMMENT ON COLUMN CATEGORIA.FECHA_CREACION IS 'Fecha y hora en que se creó el registro (Auditoría).';
COMMENT ON COLUMN CATEGORIA.FECHA_MODIFICACION IS 'Fecha y hora de la última actualización del registro (Auditoría).';

COMMENT ON TABLE PRODUCTO IS 'Tabla que almacena la información técnica, comercial y stock de los productos.';
COMMENT ON COLUMN PRODUCTO.ID_PRODUCTO IS 'Identificador único del producto (Clave Primaria).';
COMMENT ON COLUMN PRODUCTO.NOMBRE IS 'Nombre comercial del producto.';
COMMENT ON COLUMN PRODUCTO.PRECIO IS 'Precio unitario del producto expresado en moneda local.';
COMMENT ON COLUMN PRODUCTO.STOCK IS 'Cantidad de unidades disponibles en el inventario actual.';
COMMENT ON COLUMN PRODUCTO.ID_CATEGORIA IS 'Clave foránea que referencia a la categoría asociada.';
COMMENT ON COLUMN PRODUCTO.DESCRIPCION IS 'Especificaciones o resumen detallado del producto.';
COMMENT ON COLUMN PRODUCTO.ESTATUS IS 'Estado operativo del producto (ej. ACTIVO, INACTIVO).';
COMMENT ON COLUMN PRODUCTO.FECHA_CREACION IS 'Fecha y hora de alta en el sistema (Auditoría).';
COMMENT ON COLUMN PRODUCTO.FECHA_MODIFICACION IS 'Fecha y hora de última modificación (Auditoría).';

COMMENT ON TABLE CLIENTE IS 'Tabla que registra el catálogo general de clientes habilitados para compras.';
COMMENT ON COLUMN CLIENTE.ID_CLIENTE IS 'Identificador único del cliente (Clave Primaria).';
COMMENT ON COLUMN CLIENTE.NOMBRE IS 'Nombre(s) del cliente.';
COMMENT ON COLUMN CLIENTE.APELLIDOS IS 'Apellidos del cliente.';
COMMENT ON COLUMN CLIENTE.CORREO IS 'Dirección de correo electrónico (Única por cliente).';
COMMENT ON COLUMN CLIENTE.TELEFONO IS 'Número telefónico de contacto.';
COMMENT ON COLUMN CLIENTE.FECHA_REGISTRO IS 'Fecha oficial de incorporación del cliente.';
COMMENT ON COLUMN CLIENTE.FECHA_CREACION IS 'Fecha y hora del registro en base de datos (Auditoría).';
COMMENT ON COLUMN CLIENTE.FECHA_MODIFICACION IS 'Fecha y hora de última actualización (Auditoría).';

COMMENT ON TABLE VENTA IS 'Tabla transaccional que almacena el detalle de compras realizadas por los clientes.';
COMMENT ON COLUMN VENTA.ID_VENTA IS 'Identificador único de la transacción de venta (Clave Primaria).';
COMMENT ON COLUMN VENTA.ID_CLIENTE IS 'Clave foránea que vincula al cliente comprador.';
COMMENT ON COLUMN VENTA.ID_PRODUCTO IS 'Clave foránea que vincula al producto adquirido.';
COMMENT ON COLUMN VENTA.CANTIDAD IS 'Número de piezas vendidas en la transacción.';
COMMENT ON COLUMN VENTA.FECHA_VENTA IS 'Fecha y hora efectiva del movimiento.';
COMMENT ON COLUMN VENTA.USUARIO_REGISTRO IS 'Usuario de la base de datos o sistema que procesó la transacción.';
COMMENT ON COLUMN VENTA.FECHA_CREACION IS 'Fecha y hora de creación de la transacción (Auditoría).';
COMMENT ON COLUMN VENTA.FECHA_MODIFICACION IS 'Fecha y hora de modificación posterior de la venta (Auditoría).';







