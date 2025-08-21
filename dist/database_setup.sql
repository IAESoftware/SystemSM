-- Script SQL para crear la base de datos SystemSM
-- Generado automáticamente el: 2025-08-19 09:22:50
-- Desde: D:/SystemSMPython/Recursos/Datos/SystemSM - copia.db
-- Versión SQLite: 3.49.1

BEGIN TRANSACTION;

-- Eliminar tablas existentes (en orden inverso por dependencias)
DROP TABLE IF EXISTS VENTAS;
DROP TABLE IF EXISTS TEMA;
DROP TABLE IF EXISTS SUELDOS;
DROP TABLE IF EXISTS PROVEEDORES;
DROP TABLE IF EXISTS PRODUCTOS;
DROP TABLE IF EXISTS PRESUPUESTOS;
DROP TABLE IF EXISTS PERSONAL;
DROP TABLE IF EXISTS OPERACIONES_CAJA;
DROP TABLE IF EXISTS OCUPACION;
DROP TABLE IF EXISTS NOMINA;
DROP TABLE IF EXISTS MONEDAS;
DROP TABLE IF EXISTS MARCAS;
DROP TABLE IF EXISTS GRUPOS;
DROP TABLE IF EXISTS EMPRESA;
DROP TABLE IF EXISTS DEVOLUCIONES;
DROP TABLE IF EXISTS DETALLE_NOMINA;
DROP TABLE IF EXISTS DETALLES_VENTA;
DROP TABLE IF EXISTS DETALLES_PRESUPUESTOS;
DROP TABLE IF EXISTS DETALLES_DEVOLUCION;
DROP TABLE IF EXISTS DETALLES_COMPRAS;
DROP TABLE IF EXISTS DESCUENTOS;
DROP TABLE IF EXISTS DENOMINACIONES;
DROP TABLE IF EXISTS CUENTAS_POR_COBRAR;
DROP TABLE IF EXISTS CONSTANTES;
DROP TABLE IF EXISTS COMPRAS;
DROP TABLE IF EXISTS CLIENTES;
DROP TABLE IF EXISTS CAMBIO;
DROP TABLE IF EXISTS CAJA;
DROP TABLE IF EXISTS APLICACION;
DROP TABLE IF EXISTS AJUSTES_INVENTARIO;
DROP TABLE IF EXISTS AJUSTES_COSTOS;
DROP TABLE IF EXISTS ABONOS_CREDITOS;

-- Eliminar triggers existentes
DROP TRIGGER IF EXISTS EMPRESA;

-- Crear tablas
CREATE TABLE ABONOS_CREDITOS (
            Abono_id INTEGER PRIMARY KEY AUTOINCREMENT,
            Credito_id INTEGER NOT NULL,
            Fecha TEXT NOT NULL,
            Monto REAL NOT NULL,
            Forma_pago TEXT NOT NULL,
            Moneda TEXT NOT NULL,
            FOREIGN KEY (Credito_id) REFERENCES CUENTAS_POR_COBRAR(Credito_id)
        );

CREATE TABLE AJUSTES_COSTOS (
                Ajuste_id INTEGER PRIMARY KEY AUTOINCREMENT,
                Fecha TEXT NOT NULL,
                Producto_id TEXT NOT NULL,
                Descripcion TEXT NOT NULL,
                Costo_anterior REAL NOT NULL,
                Costo_nuevo REAL NOT NULL,
                Diferencia REAL NOT NULL,
                Motivo TEXT NOT NULL,
                Usuario TEXT NOT NULL,
                FOREIGN KEY (Producto_id) REFERENCES PRODUCTOS(Codigo)
            );

CREATE TABLE AJUSTES_INVENTARIO (
                Ajuste_id INTEGER PRIMARY KEY AUTOINCREMENT,
                Fecha TEXT NOT NULL,
                Producto_id TEXT NOT NULL,
                Descripcion TEXT NOT NULL,
                Cantidad_anterior REAL NOT NULL,
                Cantidad_nueva REAL NOT NULL,
                Diferencia REAL NOT NULL,
                Motivo TEXT NOT NULL,
                Usuario TEXT NOT NULL,
                FOREIGN KEY (Producto_id) REFERENCES PRODUCTOS(Codigo)
            );

CREATE TABLE "APLICACION" (
	"Modelo"	TEXT UNIQUE,
	"Marca"	TEXT,
	PRIMARY KEY("Modelo")
);

CREATE TABLE "CAJA" (
	"Fecha"	TEXT UNIQUE,
	"Sm"	INTEGER,
	"Sf"	INTEGER,
	"Smc"	INTEGER,
	"Sfc"	INTEGER,
	"Abierta"	TEXT,
	"Bs_100"	INTEGER,
	"Bs_50"	INTEGER,
	"Bs_20"	INTEGER,
	"Bs_10"	INTEGER,
	"Total_bs"	INTEGER,
	"Diezm"	INTEGER,
	"Cincom"	INTEGER,
	"Dosm"	INTEGER,
	"Bs_1000"	INTEGER,
	"Bs_500"	INTEGER,
	"Veintem"	INTEGER,
	"Bs_200"	INTEGER,
	"Bs_5"	INTEGER,
	"Bs_2"	INTEGER,
	"Cienm"	INTEGER,
	"Cincuentam"	INTEGER,
	"Bs_1"	INTEGER,
	"Cop_100"	INTEGER,
	"Cop_50"	INTEGER,
	"Cop_20"	INTEGER,
	"Cop_10"	INTEGER,
	"Total_cop"	INTEGER,
	"Cop_10000"	INTEGER,
	"Cop_5000"	INTEGER,
	"Cop_2000"	INTEGER,
	"Cop_1000"	INTEGER,
	"Cop_500"	INTEGER,
	"Cop_20000"	INTEGER,
	"Cop_200"	INTEGER,
	"Cop_5"	INTEGER,
	"Cop_2"	INTEGER,
	"Cop_100000"	INTEGER,
	"Cop_50000"	INTEGER,
	"Cop_1"	INTEGER,
	"Usd_100"	INTEGER,
	"Usd_50"	INTEGER,
	"Usd_20"	INTEGER,
	"Usd_10"	INTEGER,
	"Total_usd"	INTEGER,
	"Diezmd"	INTEGER,
	"Cincomd"	INTEGER,
	"Dosmd"	INTEGER,
	"Mild"	INTEGER,
	"Quinientosd"	INTEGER,
	"Veintemd"	INTEGER,
	"Doscd"	INTEGER,
	"Usd_5"	INTEGER,
	"Usd_2"	INTEGER,
	"Cienmd"	INTEGER,
	"Cincuentamd"	INTEGER,
	"Usd_1"	INTEGER,
	PRIMARY KEY("Fecha")
);

CREATE TABLE "CAMBIO" (
	"ConfigID"	INTEGER CHECK("ConfigID" = 1),
	"MonedaPrincipal"	TEXT NOT NULL,
	"MonedaSecundaria1"	TEXT NOT NULL,
	"MonedaSecundaria2"	TEXT NOT NULL,
	PRIMARY KEY("ConfigID")
);

CREATE TABLE "CLIENTES" (
	"Cedula"	TEXT UNIQUE,
	"Rif"	TEXT,
	"Nombre"	TEXT,
	"Direccion"	TEXT,
	"Telefono"	TEXT,
	PRIMARY KEY("Cedula")
);

CREATE TABLE "COMPRAS" (
	"Factura_id"	TEXT,
	"Proveedor_id"	TEXT,
	"Fecha"	TEXT,
	"Total_dolar"	REAL, "Flete" REAL,
	PRIMARY KEY("Factura_id","Proveedor_id")
);

CREATE TABLE "CONSTANTES" (
	"Nombre"	TEXT UNIQUE,
	"Porcentaje"	REAL,
	"Tipo"	TEXT,
	PRIMARY KEY("Nombre")
);

CREATE TABLE CUENTAS_POR_COBRAR (
            Credito_id INTEGER PRIMARY KEY AUTOINCREMENT,
            Venta_id INTEGER NOT NULL,
            Cliente_id TEXT NOT NULL,
            Fecha TEXT NOT NULL,
            Monto_total REAL NOT NULL,
            Saldo_pendiente REAL NOT NULL,
            Estado TEXT DEFAULT 'Pendiente',
            Plazo_dias INTEGER DEFAULT 0,
            FOREIGN KEY (Venta_id) REFERENCES VENTAS(Venta_id),
            FOREIGN KEY (Cliente_id) REFERENCES CLIENTES(Cedula)
        );

CREATE TABLE "DENOMINACIONES" (
	"Codigo"	TEXT UNIQUE,
	"Nombre"	TEXT,
	PRIMARY KEY("Codigo")
);

CREATE TABLE DESCUENTOS (
            Descuento_id INTEGER PRIMARY KEY AUTOINCREMENT,
            Venta_id INTEGER NOT NULL,
            Fecha TEXT NOT NULL,
            Monto REAL NOT NULL,
            Motivo TEXT,
            FOREIGN KEY (Venta_id) REFERENCES VENTAS(Venta_id)
        );

CREATE TABLE DETALLES_COMPRAS(
  "Compra_id" INT,
  Producto_id TEXT,
  Cantidad INT,
  Precio_unitario REAL,
  Clasificacion TEXT
);

CREATE TABLE DETALLES_DEVOLUCION (
                Devolucion_id INTEGER,
                Producto_id TEXT,
                Cantidad INTEGER,
                Precio_unitario REAL,
                FOREIGN KEY(Devolucion_id) REFERENCES DEVOLUCIONES(Devolucion_id),
                FOREIGN KEY(Producto_id) REFERENCES PRODUCTOS(Codigo)
            );

CREATE TABLE DETALLES_PRESUPUESTOS(
  "Presupuesto_id" INT,
  Producto_id TEXT,
  Cantidad INT,
  Precio_unitario REAL,
  Clasificacion TEXT
);

CREATE TABLE "DETALLES_VENTA" (
	"Venta_id"	INTEGER,
	"Producto_id"	TEXT,
	"Cantidad"	INTEGER,
	"Precio_unitario"	REAL,
	"Clasificacion"	TEXT
);

CREATE TABLE "DETALLE_NOMINA" (
	"Fecha_inicio"	TEXT,
	"Fecha_fin"	TEXT,
	"Cedula"	TEXT,
	"Cargo"	TEXT,
	"Sueldo"	REAL,
	"Ivss"	REAL,
	"Lph"	REAL,
	"Forzoso"	REAL,
	"Ausencia"	NUMERIC,
	"Subsidio"	REAL,
	PRIMARY KEY("Fecha_inicio","Fecha_fin","Cedula")
);

CREATE TABLE "DEVOLUCIONES" (
	"Devolucion_id"	INTEGER,
	"Venta_id"	INTEGER,
	"Fecha"	TEXT,
	"Total_dolar"	REAL,
	PRIMARY KEY("Devolucion_id" AUTOINCREMENT),
	FOREIGN KEY("Venta_id") REFERENCES "VENTAS"("Venta_id")
);

CREATE TABLE "EMPRESA" (
	"Rif"	TEXT UNIQUE,
	"Nombre"	TEXT,
	"Direccion"	TEXT,
	"Telefono"	TEXT,
	"Inscripcion"	TEXT,
	"Regimen"	TEXT,
	"Riesgo"	TEXT,
	"Patronal"	TEXT,
	"Correo"	TEXT,
	"Ultima"	TEXT,
	PRIMARY KEY("Rif")
);

CREATE TABLE "GRUPOS" (
	"Codigo"	TEXT UNIQUE,
	"Pieza"	TEXT,
	PRIMARY KEY("Codigo")
);

CREATE TABLE "MARCAS" (
	"Codigo"	TEXT UNIQUE,
	"Descripcion"	TEXT,
	PRIMARY KEY("Codigo")
);

CREATE TABLE "MONEDAS" (
	"Denominacion"	TEXT NOT NULL,
	"Tasa"	REAL NOT NULL,
	"Fecha"	TEXT NOT NULL,
	PRIMARY KEY("Denominacion","Fecha")
);

CREATE TABLE "NOMINA" (
	"Fecha_inicio"	TEXT,
	"Fecha_fin"	TEXT,
	"Feriado"	INTEGER,
	"Dias"	INTEGER,
	"Lunes"	INTEGER,
	"Observaciones"	TEXT,
	PRIMARY KEY("Fecha_inicio","Fecha_fin")
);

CREATE TABLE "OCUPACION" (
	"Codigo"	TEXT UNIQUE,
	"Descripcion"	TEXT,
	PRIMARY KEY("Codigo")
);

CREATE TABLE "OPERACIONES_CAJA" (
	"Fecha"	TEXT,
	"Tipo"	TEXT,
	"Clasificacion"	TEXT,
	"Numero"	INTEGER,
	"Forma"	TEXT,
	"Monto"	REAL,
	"Moneda"	TEXT,
	"Descripcion"	TEXT
);

CREATE TABLE PERSONAL (Cedula TEXT PRIMARY KEY UNIQUE, Nombre TEXT, Cargo TEXT, Ingreso TEXT, Activo TEXT, Sexo TEXT, Nacimiento TEXT, Direccion TEXT, Egreso TEXT, Alias TEXT, Clave TEXT);

CREATE TABLE "PRESUPUESTOS" (
	"Presupuesto_id"	INT,
	"Cliente_id"	TEXT,
	"Fecha"	TEXT,
	"Total_dolar"	REAL
);

CREATE TABLE "PRODUCTOS" (
	"Codigo"	TEXT UNIQUE,
	"Descripcion"	TEXT,
	"Proveedor"	TEXT,
	"Aplicacion"	NUMERIC,
	"Pieza"	TEXT,
	"Marca"	TEXT,
	"Utilidad"	NUMERIC,
	"Flete"	INTEGER,
	"Ventas"	NUMERIC,
	"Primera"	TEXT,
	"Precio"	NUMERIC,
	"Costo"	NUMERIC,
	"Existencia"	INTEGER,
	PRIMARY KEY("Codigo")
);

CREATE TABLE "PROVEEDORES" (
	"Codigo"	TEXT UNIQUE,
	"Nombre"	TEXT,
	"Rif"	TEXT,
	"Direccion"	TEXT,
	"Telefono"	TEXT,
	PRIMARY KEY("Codigo")
);

CREATE TABLE "SUELDOS" (
	"Fecha"	TEXT UNIQUE,
	"Monto"	REAL,
	"Cesta"	REAL,
	"Subsidio"	REAL,
	PRIMARY KEY("Fecha")
);

CREATE TABLE "TEMA" (
    "id" INTEGER PRIMARY KEY AUTOINCREMENT,
    "color_principal" TEXT NOT NULL,
    "color_contenedor" TEXT NOT NULL,
    "color_panel" TEXT NOT NULL,
    "color_texto" TEXT NOT NULL,
    "tema_oscuro" INTEGER NOT NULL CHECK (tema_oscuro IN (0, 1))
);

CREATE TABLE "VENTAS" (
	"Venta_id"	INTEGER UNIQUE,
	"Cliente_id"	TEXT,
	"Fecha"	TEXT,
	"Total_local"	REAL,
	"Total_dolar"	REAL,
	"Total_otra_moneda"	REAL,
	PRIMARY KEY("Venta_id" AUTOINCREMENT)
);

-- Crear triggers
CREATE TRIGGER EMPRESA
BEFORE INSERT ON "EMPRESA"
WHEN (SELECT COUNT(*) FROM "EMPRESA") >= 1
BEGIN
    SELECT RAISE(ABORT, 'Solo se permite un registro de empresa');
END;

-- Datos iniciales esenciales
INSERT OR IGNORE INTO CAMBIO (ConfigID, MonedaPrincipal, MonedaSecundaria1, MonedaSecundaria2)
VALUES (1, 'USD', 'EUR', 'COP');

INSERT OR IGNORE INTO TEMA (color_principal, color_contenedor, color_panel, color_texto, tema_oscuro)
VALUES ('#4a6baf', '#f0f0f0', '#ffffff', '#333333', 0);

-- Insertar monedas básicas
INSERT OR IGNORE INTO MONEDAS (Denominacion, Tasa, Fecha)
VALUES 
  ('USD', 1.0, date('now')),
  ('EUR', 1.2, date('now')),
  ('COP', 0.00025, date('now'));

COMMIT;

-- Script ejecutado correctamente
SELECT 'Base de datos SystemSM creada exitosamente!' as Resultado;
