USE [GD1C2026]
GO

--Validación: Solo crea el esquema si no existe previamente
IF NOT EXISTS (SELECT * FROM sys.schemas WHERE name = 'NULL_POINTERS')
BEGIN
    EXEC('CREATE SCHEMA [NULL_POINTERS]')
END
GO

SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

-------------------- Creación de tablas ---------------------------

--País
CREATE TABLE [NULL_POINTERS].[Pais] (
    Pais_Id BIGINT IDENTITY(1,1) NOT NULL,
    Pais_Nombre NVARCHAR(255)
) ON [PRIMARY];
GO

--Ciudad
CREATE TABLE [NULL_POINTERS].[Ciudad] (
    Ciudad_Id BIGINT IDENTITY(1,1) NOT NULL,
    Pais_Id BIGINT,
    Ciudad_Nombre NVARCHAR(255)
) ON [PRIMARY];
GO

--Provincia
CREATE TABLE [NULL_POINTERS].[Provincia] (
    Provincia_Id BIGINT IDENTITY(1,1) NOT NULL,
    Provincia_Nombre NVARCHAR(255)
) ON [PRIMARY];
GO

--Localidad
CREATE TABLE [NULL_POINTERS].[Localidad] (
	Localidad_Id BIGINT IDENTITY(1,1) NOT NULL,
	Provincia_Id BIGINT,
    Localidad_Nombre NVARCHAR(255)
) ON [PRIMARY];
GO

--Agencia
CREATE TABLE [NULL_POINTERS].[Agencia] (
	Agencia_Nro_Agencia BIGINT NOT NULL,
	Localidad_Id BIGINT NOT NULL,
	Agencia_Telefono NVARCHAR(255),
	Agencia_Mail NVARCHAR(255),
	Agencia_Direccion NVARCHAR(255)
) ON [PRIMARY];
GO

--Agente
CREATE TABLE [NULL_POINTERS].[Agente] (
	Agente_Legajo BIGINT NOT NULL,
	Agencia_Nro_Agencia BIGINT NOT NULL,
	Localidad_Id BIGINT NOT NULL,
	Agente_Nombre NVARCHAR(255),
	Agente_Apellido NVARCHAR(255),
	Agente_Dni NVARCHAR(255),
	Agente_Fecha_Nac DATE,
	Agente_Telefono NVARCHAR(255),
	Agente_Mail NVARCHAR(255),
	Agente_Direccion NVARCHAR(255)
) ON [PRIMARY];
GO

--Cliente
CREATE TABLE [NULL_POINTERS].[Cliente] (
	Cliente_Id BIGINT IDENTITY(1,1) NOT NULL,
	Localidad_Id BIGINT NOT NULL,
	Cliente_Nombre NVARCHAR(255),
	Cliente_Apellido NVARCHAR(255),
	Cliente_Dni NVARCHAR(255),
	Cliente_Fecha_Nac DATE,
	Cliente_Tel NVARCHAR(255),
	Cliente_Mail NVARCHAR(255),
	Cliente_Direccion NVARCHAR(255)
) ON [PRIMARY];
GO

--Medio de Pago
CREATE TABLE [NULL_POINTERS].[Medio_Pago] (
	Medio_Pago_Id BIGINT IDENTITY(1,1) NOT NULL,
	Medio_Pago_Descripcion NVARCHAR(255)
) ON [PRIMARY];
GO

--Aeropuerto
CREATE TABLE [NULL_POINTERS].[Aeropuerto] (
	Aeropuerto_Codigo NVARCHAR(10) NOT NULL,
	Ciudad_Id BIGINT NOT NULL,
	Aeropuerto_Descripcion NVARCHAR(200)
) ON [PRIMARY];
GO

--Alianza
CREATE TABLE [NULL_POINTERS].[Alianza] (
	Alianza_Id BIGINT IDENTITY(1,1) NOT NULL,
	Alianza_Nombre NVARCHAR(255)
) ON [PRIMARY];
GO

--Aerolinea
CREATE TABLE [NULL_POINTERS].[Aerolinea] (
	Aerolinea_Codigo NVARCHAR(255) NOT NULL,
	Pais_Id BIGINT NOT NULL,
	Alianza_Id BIGINT NOT NULL,
	Aerolinea_Nombre NVARCHAR(255) NOT NULL
) ON [PRIMARY];
GO

--Vuelo
CREATE TABLE [NULL_POINTERS].[Vuelo] (
	Vuelo_Id BIGINT IDENTITY(1,1) NOT NULL,
	Aerolinea_Codigo NVARCHAR(255) NOT NULL,
	Aeropuerto_Salida_Codigo NVARCHAR(10) NOT NULL,
	Aeropuerto_Llegada_Codigo NVARCHAR(10) NOT NULL,
	Vuelo_Fecha_Salida DATE NOT NULL,
	Vuelo_Horario_Salida NVARCHAR(50) NOT NULL,
	Vuelo_Fecha_Llegada DATE NOT NULL,
	Vuelo_Horario_Llegada NVARCHAR(50) NOT NULL,
	Vuelo_Duracion BIGINT,
	Vuelo_Precio DECIMAL,
	Vuelo_Incluye_Carry BIT,
	Vuelo_Incluye_Valija BIT
) ON [PRIMARY];
GO

--Hospedaje
CREATE TABLE [NULL_POINTERS].[Hospedaje] (
	Hospedaje_Id BIGINT IDENTITY(1,1) NOT NULL,
	Ciudad_Id bigint NOT NULL,
	Hospedaje_Nombre NVARCHAR(255) NOT NULL,
	Hospedaje_Direccion NVARCHAR(255),
	Hospedaje_Incluye_Desayuno BIT,
	Hospedaje_Check_In NVARCHAR(50),
	Hospedaje_Check_Out NVARCHAR(50)
) ON [PRIMARY];
GO

--Habitacion
CREATE TABLE [NULL_POINTERS].[Habitacion] (
	Habitacion_Id BIGINT IDENTITY(1,1) NOT NULL,
	Hospedaje_Id BIGINT NOT NULL,
	Habitacion_Nombre NVARCHAR(255),
	Habitacion_Descripcion NVARCHAR(MAX), 
	Habitacion_Precio_Noche DECIMAL NOT NULL
) ON [PRIMARY];
GO 

--Proveedor
CREATE TABLE [NULL_POINTERS].[Proveedor] (
	Proveedor_Id BIGINT IDENTITY(1,1) NOT NULL,
	Proveedor_Nombre NVARCHAR(255) NOT NULL,
	Proveedor_Telefono NVARCHAR(255),
	Proveedor_Mail NVARCHAR(255)
) ON [PRIMARY];
GO

--Excursion
CREATE TABLE [NULL_POINTERS].[Excursion] (
	Excursion_Id BIGINT IDENTITY(1,1) NOT NULL,
	Proveedor_Id BIGINT NOT NULL,
	Excursion_Nombre NVARCHAR(255),
	Excursion_Descripcion NVARCHAR(MAX),
	Excursion_Horario NVARCHAR(50),
	Excursion_Duracion BIGINT,
	Excursion_Precio DECIMAL NOT NULL
) ON [PRIMARY];
GO 

--Solicitud
CREATE TABLE [NULL_POINTERS].[Solicitud] (
	Solicitud_Nro_Solicitud BIGINT NOT NULL,
	Cliente_Id BIGINT NOT NULL,
	Agente_Legajo BIGINT NOT NULL,
	Solicitud_Fecha_Solicitud DATE,
	Solicitud_Fecha_Inicio_Tentativa DATE NOT NULL,
	Solicitud_Fecha_Fin_Tentativa DATE NOT NULL,
	Solicitud_Cant_Pax BIGINT NOT NULL,
	Solicitud_Observaciones NVARCHAR(MAX),
	Solicitud_Presupuesto_Estimado DECIMAL(18, 2) NOT NULL
) ON [PRIMARY];
GO 

--Detalle_Solicitud
CREATE TABLE [NULL_POINTERS].[Detalle_Solicitud](
	Solicitud_Nro_Solicitud BIGINT NOT NULL,
	Ciudad_Id BIGINT NOT NULL,
	Detalle_Solicitud_Cant_Dias_Aprox INT,
	Detalle_Solicitud_Observaciones NVARCHAR(MAX)
) ON [PRIMARY];
GO

--Estado_Propuesta
CREATE TABLE [NULL_POINTERS].[Estado_Propuesta](
	Estado_Propuesta_Id BIGINT IDENTITY(1,1) NOT NULL,
	Estado_Propuesta_Descripcion NVARCHAR(255)
) ON [PRIMARY];
GO

--Propuesta
CREATE TABLE [NULL_POINTERS].[Propuesta](
	Propuesta_Nro_Propuesta BIGINT NOT NULL,
	Solicitud_Nro_Solicitud	BIGINT NOT NULL,
	Agente_Legajo BIGINT NOT NULL,
	Estado_Propuesta_Id BIGINT NOT NULL,
	Propuesta_Fecha_Emision DATE,
	Propuesta_Vigencia_Hasta DATE,
	Propuesta_Fecha_Desde DATE,
	Propuesta_Fecha_Hasta DATE,
	Propuesta_Subtotal DECIMAL(18,2),
	Propuesta_Descuento DECIMAL(18,2),
	Propuesta_Importe_Total DECIMAL(18,2)
) ON [PRIMARY];
GO

--Detalle_Propuesta_Vuelo
CREATE TABLE [NULL_POINTERS].[Detalle_Propuesta_Vuelo](
	Propuesta_Nro_Propuesta BIGINT NOT NULL,
	Vuelo_Id BIGINT NOT NULL,
	Detalle_Propuesta_Vuelo_Cant_Pasajes INT,
	Detalle_Propuesta_Vuelo_Precio DECIMAL(18,2),
	Detalle_Propuesta_Vuelo_Subtotal DECIMAL(18,2)
) ON [PRIMARY];
GO

--Detalle_Propuesta_Hospedaje
CREATE TABLE [NULL_POINTERS].[Detalle_Propuesta_Hospedaje](
	Propuesta_Nro_Propuesta BIGINT NOT NULL,
	Habitacion_Id BIGINT NOT NULL,
	Detalle_Propuesta_Hospedaje_Fecha_Desde DATE,
	Detalle_Propuesta_Hospedaje_Fecha_Hasta DATE,
	Detalle_Propuesta_Hospedaje_Cant INT,
	Detalle_Propuesta_Hospedaje_Precio DECIMAL(18,2),
	Detalle_Propuesta_Hospedaje_Subtotal DECIMAL(18,2)
) ON [PRIMARY];
GO

--Canal_Venta
CREATE TABLE [NULL_POINTERS].[Canal_Venta](
	Canal_Venta_Id BIGINT IDENTITY(1,1) NOT NULL,
	Canal_Venta_Descripcion NVARCHAR(255)
) ON [PRIMARY];
GO

--Venta
CREATE TABLE [NULL_POINTERS].[Venta](
	Venta_Nro_Venta BIGINT NOT NULL,
	Canal_Venta_Id BIGINT NOT NULL,
	Medio_Pago_Id BIGINT NOT NULL,
	Cliente_Id BIGINT NOT NULL,
	Agente_Legajo BIGINT NOT NULL,
	Venta_Fecha_Venta DATE,
	Venta_Subtotal DECIMAL NOT NULL,     
	Venta_Descuento DECIMAL,     
	Venta_Importe_Total DECIMAL   
) ON [PRIMARY];
GO

--Venta_Propuesta
CREATE TABLE [NULL_POINTERS].[Venta_Propuesta](
	Venta_Nro_Venta BIGINT NOT NULL,
	Propuesta_Nro_Propuesta	BIGINT NOT NULL
) ON [PRIMARY];
GO

--Detalle_Venta_Vuelo
CREATE TABLE [NULL_POINTERS].[Detalle_Venta_Vuelo](
	Detalle_Venta_Vuelo_Cod_Reserva NVARCHAR(255) NOT NULL,
	Venta_Nro_Venta BIGINT NOT NULL,
	Vuelo_Id BIGINT NOT NULL,
	Detalle_Venta_Vuelo_Cantidad_Pasajes INT,
	Detalle_Venta_Vuelo_Precio_Unitario DECIMAL(18,2),
	Detalle_Venta_Vuelo_Subtotal DECIMAL(18,2)
) ON [PRIMARY];
GO

--Detalle_Venta_Hospedaje
CREATE TABLE [NULL_POINTERS].[Detalle_Venta_Hospedaje](
	Detalle_Venta_Hospedaje_Cod_Reserva NVARCHAR(255) NOT NULL,
	Venta_Nro_Venta BIGINT NOT NULL,
	Habitacion_Id BIGINT NOT NULL,
	Detalle_Venta_Hospedaje_Fecha_Desde DATE,
	Detalle_Venta_Hospedaje_Fecha_Hasta DATE,
	Detalle_Venta_Hospedaje_Cantidad INT,
	Detalle_Venta_Hospedaje_Precio_Unitario DECIMAL(18,2),
	Detalle_Venta_Hospedaje_Subtotal DECIMAL(18,2)
) ON [PRIMARY];
GO

--Detalle_Venta_Excursion
CREATE TABLE [NULL_POINTERS].[Detalle_Venta_Excursion](
	Detalle_Venta_Excursion_Cod_Reserva NVARCHAR(255) NOT NULL,
	Venta_Nro_Venta BIGINT NOT NULL,
	Excursion_Id BIGINT NOT NULL,
	Detalle_Venta_Excursion_Fecha_Reserva DATE,
	Detalle_Venta_Excursion_Cant INT,
	Detalle_Venta_Excursion_Precio_Unitario DECIMAL,
	Detalle_Venta_Excursion_Subtotal DECIMAL
) ON [PRIMARY];
GO

--Encuesta
CREATE TABLE [NULL_POINTERS].[Encuesta](
	Encuesta_Codigo_Encuesta BIGINT NOT NULL,
	Cliente_Id BIGINT NOT NULL,
	Agente_Legajo BIGINT NOT NULL,
	Encuesta_Fecha_Encuesta DATE,
	Encuesta_Comentarios NVARCHAR(MAX)
) ON [PRIMARY];
GO

--Aspecto
CREATE TABLE [NULL_POINTERS].[Aspecto](
	Aspecto_Id BIGINT IDENTITY(1,1) NOT NULL,
	Aspecto_Aspecto NVARCHAR(255)
) ON [PRIMARY];
GO

--Detalle_Encuesta
CREATE TABLE [NULL_POINTERS].[Detalle_Encuesta](
	Encuesta_Codigo_Encuesta BIGINT NOT NULL,
	Aspecto_Id BIGINT NOT NULL,
	Detalle_Encuesta_Puntaje INT
) ON [PRIMARY];
GO

-------------------- Creación de Primary Keys (PK) ---------------------------

--Pais
ALTER TABLE [NULL_POINTERS].[Pais]
ADD CONSTRAINT PK_Pais PRIMARY KEY (Pais_Id);

--Ciudad
ALTER TABLE [NULL_POINTERS].[Ciudad]
ADD CONSTRAINT PK_Ciudad PRIMARY KEY (Ciudad_Id);

--Provincia
ALTER TABLE [NULL_POINTERS].[Provincia]
ADD CONSTRAINT PK_Provincia PRIMARY KEY (Provincia_Id);

--Localidad
ALTER TABLE [NULL_POINTERS].[Localidad]
ADD CONSTRAINT PK_Localidad PRIMARY KEY (Localidad_Id);

--Agencia
ALTER TABLE [NULL_POINTERS].[Agencia]
ADD CONSTRAINT PK_Agencia PRIMARY KEY (Agencia_Nro_Agencia);

--Agente
ALTER TABLE [NULL_POINTERS].[Agente]
ADD CONSTRAINT PK_Agente PRIMARY KEY (Agente_Legajo);

--Cliente
ALTER TABLE [NULL_POINTERS].[Cliente]
ADD CONSTRAINT PK_Cliente PRIMARY KEY (Cliente_Id);

--Medio de Pago
ALTER TABLE [NULL_POINTERS].[Medio_Pago]
ADD CONSTRAINT PK_Medio_Pago PRIMARY KEY (Medio_Pago_Id);

--Aeropuerto
ALTER TABLE [NULL_POINTERS].[Aeropuerto]
ADD CONSTRAINT PK_Aeropuerto PRIMARY KEY (Aeropuerto_Codigo);

--Alianza
ALTER TABLE [NULL_POINTERS].[Alianza]
ADD CONSTRAINT PK_Alianza PRIMARY KEY (Alianza_Id);

--Aerolinea
ALTER TABLE [NULL_POINTERS].[Aerolinea]
ADD CONSTRAINT PK_Aerolinea PRIMARY KEY (Aerolinea_Codigo);

--Vuelo
ALTER TABLE [NULL_POINTERS].[Vuelo]
ADD CONSTRAINT PK_Vuelo PRIMARY KEY (Vuelo_Id);

--Hospedaje
ALTER TABLE [NULL_POINTERS].[Hospedaje]
ADD CONSTRAINT PK_Hospedaje PRIMARY KEY (Hospedaje_Id);

--Habitacion
ALTER TABLE [NULL_POINTERS].[Habitacion]
ADD CONSTRAINT PK_Habitacion PRIMARY KEY (Habitacion_Id);

--Proveedor
ALTER TABLE [NULL_POINTERS].[Proveedor]
ADD CONSTRAINT PK_Proveedor PRIMARY KEY (Proveedor_Id);

--Excursion
ALTER TABLE [NULL_POINTERS].[Excursion]
ADD CONSTRAINT PK_Excursion PRIMARY KEY (Excursion_Id);

--Solicitud
ALTER TABLE [NULL_POINTERS].[Solicitud]
ADD CONSTRAINT PK_Solicitud PRIMARY KEY (Solicitud_Nro_Solicitud);

--Detalle_Solicitud
ALTER TABLE [NULL_POINTERS].[Detalle_Solicitud]
ADD CONSTRAINT PK_Detalle_Solicitud PRIMARY KEY (Solicitud_Nro_Solicitud, Ciudad_Id);

--Estado_Propuesta
ALTER TABLE [NULL_POINTERS].[Estado_Propuesta]
ADD CONSTRAINT PK_Estado_Propuesta PRIMARY KEY (Estado_Propuesta_Id);

--Propuesta
ALTER TABLE [NULL_POINTERS].[Propuesta]
ADD CONSTRAINT PK_Propuesta PRIMARY KEY (Propuesta_Nro_Propuesta);

--Detalle_Propuesta_Vuelo
ALTER TABLE [NULL_POINTERS].[Detalle_Propuesta_Vuelo]
ADD CONSTRAINT PK_Detalle_Propuesta_Vuelo PRIMARY KEY (Propuesta_Nro_Propuesta, Vuelo_Id);

--Detalle_Propuesta_Hospedaje
ALTER TABLE [NULL_POINTERS].[Detalle_Propuesta_Hospedaje]
ADD CONSTRAINT PK_Detalle_Propuesta_Hospedaje PRIMARY KEY (Propuesta_Nro_Propuesta, Habitacion_Id)

--Canal_Venta
ALTER TABLE [NULL_POINTERS].[Canal_Venta]
ADD CONSTRAINT PK_Canal_Venta PRIMARY KEY (Canal_Venta_Id); 

--Venta
ALTER TABLE [NULL_POINTERS].[Venta]
ADD CONSTRAINT PK_Venta PRIMARY KEY (Venta_Nro_Venta);

--Venta_Propuesta
ALTER TABLE [NULL_POINTERS].[Venta_Propuesta]
ADD CONSTRAINT PK_Venta_Propuesta PRIMARY KEY (Venta_Nro_Venta, Propuesta_Nro_Propuesta);

--Detalle_Venta_Vuelo
ALTER TABLE [NULL_POINTERS].[Detalle_Venta_Vuelo]
ADD CONSTRAINT PK_Detalle_Venta_Vuelo PRIMARY KEY (Detalle_Venta_Vuelo_Cod_Reserva);

--Detalle_Venta_Hospedaje
ALTER TABLE [NULL_POINTERS].[Detalle_Venta_Hospedaje]
ADD CONSTRAINT PK_Detalle_Venta_Hospedaje PRIMARY KEY (Detalle_Venta_Hospedaje_Cod_Reserva);

--Detalle_Venta_Excursion
ALTER TABLE [NULL_POINTERS].[Detalle_Venta_Excursion]
ADD CONSTRAINT PK_Detalle_Venta_Excursion PRIMARY KEY (Detalle_Venta_Excursion_Cod_Reserva);

--Encuesta
ALTER TABLE [NULL_POINTERS].[Encuesta]
ADD CONSTRAINT PK_Encuesta PRIMARY KEY (Encuesta_Codigo_Encuesta);

--Aspecto
ALTER TABLE [NULL_POINTERS].[Aspecto]
ADD CONSTRAINT PK_Aspecto PRIMARY KEY (Aspecto_Id);

--Detalle_Encuesta
ALTER TABLE [NULL_POINTERS].[Detalle_Encuesta]
ADD CONSTRAINT PK_Detalle_Encuesta PRIMARY KEY (Encuesta_Codigo_Encuesta, Aspecto_Id);


-------------------- Creación de Foreign Keys (FK) ---------------------------

--Ciudad
ALTER TABLE [NULL_POINTERS].[Ciudad]
ADD CONSTRAINT FK_Ciudad_Pais 
FOREIGN KEY (Pais_Id) REFERENCES [NULL_POINTERS].[Pais](Pais_Id);

--Localidad
ALTER TABLE [NULL_POINTERS].[Localidad]
ADD CONSTRAINT FK_Localidad_Provincia 
FOREIGN KEY (Provincia_Id) REFERENCES [NULL_POINTERS].[Provincia](Provincia_Id);

--Agencia
ALTER TABLE [NULL_POINTERS].[Agencia]
ADD CONSTRAINT FK_Agencia_Localidad 
FOREIGN KEY (Localidad_Id) REFERENCES [NULL_POINTERS].[Localidad](Localidad_Id);

--Agente
ALTER TABLE [NULL_POINTERS].[Agente]
ADD CONSTRAINT FK_Agente_Localidad 
FOREIGN KEY (Localidad_Id) REFERENCES [NULL_POINTERS].[Localidad](Localidad_Id);

ALTER TABLE [NULL_POINTERS].[Agente]
ADD CONSTRAINT FK_Agente_Agencia 
FOREIGN KEY (Agencia_Nro_Agencia) REFERENCES [NULL_POINTERS].[Agencia](Agencia_Nro_Agencia);

--Cliente
ALTER TABLE [NULL_POINTERS].[Cliente]
ADD CONSTRAINT FK_Cliente_Localidad 
FOREIGN KEY (Localidad_Id) REFERENCES [NULL_POINTERS].[Localidad](Localidad_Id);

-- Aeropuerto
ALTER TABLE [NULL_POINTERS].[Aeropuerto]
ADD CONSTRAINT FK_Aeropuerto_Ciudad
FOREIGN KEY (Ciudad_Id) REFERENCES [NULL_POINTERS].[Ciudad](Ciudad_Id);

-- Aerolinea
ALTER TABLE [NULL_POINTERS].[Aerolinea]
ADD CONSTRAINT FK_Aerolinea_Pais
FOREIGN KEY (Pais_Id) REFERENCES [NULL_POINTERS].[Pais](Pais_Id);

ALTER TABLE [NULL_POINTERS].[Aerolinea]
ADD CONSTRAINT FK_Aerolinea_Alianza
FOREIGN KEY (Alianza_Id) REFERENCES [NULL_POINTERS].[Alianza](Alianza_Id);

-- Vuelo
ALTER TABLE [NULL_POINTERS].[Vuelo]
ADD CONSTRAINT FK_Vuelo_Aerolinea
FOREIGN KEY (Aerolinea_Codigo) REFERENCES [NULL_POINTERS].[Aerolinea](Aerolinea_Codigo);

ALTER TABLE [NULL_POINTERS].[Vuelo]
ADD CONSTRAINT FK_Vuelo_Aeropuerto_Salida
FOREIGN KEY (Aeropuerto_Salida_Codigo) REFERENCES [NULL_POINTERS].[Aeropuerto](Aeropuerto_Codigo);

ALTER TABLE [NULL_POINTERS].[Vuelo]
ADD CONSTRAINT FK_Vuelo_Aeropuerto_Llegada
FOREIGN KEY (Aeropuerto_Llegada_Codigo) REFERENCES [NULL_POINTERS].[Aeropuerto](Aeropuerto_Codigo);

-- Hospedaje
ALTER TABLE [NULL_POINTERS].[Hospedaje]
ADD CONSTRAINT FK_Hospedaje_Ciudad
FOREIGN KEY (Ciudad_Id) REFERENCES [NULL_POINTERS].[Ciudad](Ciudad_Id);

-- Habitacion
ALTER TABLE [NULL_POINTERS].[Habitacion]
ADD CONSTRAINT FK_Habitacion_Hospedaje
FOREIGN KEY (Hospedaje_Id) REFERENCES [NULL_POINTERS].[Hospedaje](Hospedaje_Id);

-- Excursion
ALTER TABLE [NULL_POINTERS].[Excursion]
ADD CONSTRAINT FK_Excursion_Proveedor
FOREIGN KEY (Proveedor_Id) REFERENCES [NULL_POINTERS].[Proveedor](Proveedor_Id);

-- Solicitud
ALTER TABLE [NULL_POINTERS].[Solicitud]
ADD CONSTRAINT FK_Solicitud_Cliente
FOREIGN KEY (Cliente_Id) REFERENCES [NULL_POINTERS].[Cliente](Cliente_Id);

ALTER TABLE [NULL_POINTERS].[Solicitud]
ADD CONSTRAINT FK_Solicitud_Agente
FOREIGN KEY (Agente_Legajo) REFERENCES [NULL_POINTERS].[Agente](Agente_Legajo);

--Detalle_Solicitud
ALTER TABLE [NULL_POINTERS].[Detalle_Solicitud]
ADD CONSTRAINT FK_Detalle_Solicitud_Solicitud
FOREIGN KEY (Solicitud_Nro_Solicitud) REFERENCES [NULL_POINTERS].[Solicitud](Solicitud_Nro_Solicitud);

ALTER TABLE [NULL_POINTERS].[Detalle_Solicitud]
ADD CONSTRAINT FK_Detalle_Solicitud_Ciudad
FOREIGN KEY (Ciudad_Id) REFERENCES [NULL_POINTERS].[Ciudad](Ciudad_Id);

--Propuesta
ALTER TABLE [NULL_POINTERS].[Propuesta]
ADD CONSTRAINT FK_Propuesta_Solicitud
FOREIGN KEY (Solicitud_Nro_Solicitud) REFERENCES [NULL_POINTERS].[Solicitud](Solicitud_Nro_Solicitud);

ALTER TABLE [NULL_POINTERS].[Propuesta]
ADD CONSTRAINT FK_Propuesta_Agente
FOREIGN KEY (Agente_Legajo) REFERENCES [NULL_POINTERS].[Agente](Agente_Legajo);

ALTER TABLE [NULL_POINTERS].[Propuesta]
ADD CONSTRAINT FK_Propuesta_Estado_Propuesta
FOREIGN KEY (Estado_Propuesta_Id) REFERENCES [NULL_POINTERS].[Estado_Propuesta](Estado_Propuesta_Id);

--Detalle_Propuesta_Vuelo
ALTER TABLE [NULL_POINTERS].[Detalle_Propuesta_Vuelo]
ADD CONSTRAINT FK_Detalle_Propuesta_Vuelo_Propuesta
FOREIGN KEY (Propuesta_Nro_Propuesta) REFERENCES [NULL_POINTERS].[Propuesta](Propuesta_Nro_Propuesta);

ALTER TABLE [NULL_POINTERS].[Detalle_Propuesta_Vuelo]
ADD CONSTRAINT FK_Detalle_Propuesta_Vuelo_Vuelo
FOREIGN KEY (Vuelo_Id) REFERENCES [NULL_POINTERS].[Vuelo](Vuelo_Id);

--Detalle_Propuesta_Hospedaje
ALTER TABLE [NULL_POINTERS].[Detalle_Propuesta_Hospedaje]
ADD CONSTRAINT FK_Detalle_Propuesta_Hospedaje_Propuesta
FOREIGN KEY (Propuesta_Nro_Propuesta) REFERENCES [NULL_POINTERS].[Propuesta](Propuesta_Nro_Propuesta);

ALTER TABLE [NULL_POINTERS].[Detalle_Propuesta_Hospedaje]
ADD CONSTRAINT FK_Detalle_Propuesta_Hospedaje_Habitacion
FOREIGN KEY (Habitacion_Id) REFERENCES [NULL_POINTERS].[Habitacion](Habitacion_Id);

--Venta
ALTER TABLE [NULL_POINTERS].[Venta]
ADD CONSTRAINT FK_Venta_Canal_Venta
FOREIGN KEY (Canal_Venta_Id) REFERENCES [NULL_POINTERS].[Canal_Venta](Canal_Venta_Id);

ALTER TABLE [NULL_POINTERS].[Venta]
ADD CONSTRAINT FK_Venta_Medio_Pago
FOREIGN KEY (Medio_Pago_Id) REFERENCES [NULL_POINTERS].[Medio_Pago](Medio_Pago_Id);

ALTER TABLE [NULL_POINTERS].[Venta]
ADD CONSTRAINT FK_Venta_Cliente
FOREIGN KEY (Cliente_Id) REFERENCES [NULL_POINTERS].[Cliente](Cliente_Id);

ALTER TABLE [NULL_POINTERS].[Venta]
ADD CONSTRAINT FK_Venta_Agente
FOREIGN KEY (Agente_Legajo) REFERENCES [NULL_POINTERS].[Agente](Agente_Legajo);

--Venta_Propuesta
ALTER TABLE [NULL_POINTERS].[Venta_Propuesta]
ADD CONSTRAINT FK_Venta_Propuesta_Venta
FOREIGN KEY (Venta_Nro_Venta) REFERENCES [NULL_POINTERS].[Venta](Venta_Nro_Venta);

ALTER TABLE [NULL_POINTERS].[Venta_Propuesta]
ADD CONSTRAINT FK_Venta_Propuesta_Propuesta
FOREIGN KEY (Propuesta_Nro_Propuesta) REFERENCES [NULL_POINTERS].[Propuesta](Propuesta_Nro_Propuesta);

--Detalle_Venta_Vuelo
ALTER TABLE [NULL_POINTERS].[Detalle_Venta_Vuelo]
ADD CONSTRAINT FK_Detalle_Venta_Vuelo_Venta
FOREIGN KEY (Venta_Nro_Venta) REFERENCES [NULL_POINTERS].[Venta](Venta_Nro_Venta);

ALTER TABLE [NULL_POINTERS].[Detalle_Venta_Vuelo]
ADD CONSTRAINT FK_Detalle_Venta_Vuelo_Vuelo
FOREIGN KEY (Vuelo_Id) REFERENCES [NULL_POINTERS].[Vuelo](Vuelo_Id);

--Detalle_Venta_Hospedaje
ALTER TABLE [NULL_POINTERS].[Detalle_Venta_Hospedaje]
ADD CONSTRAINT FK_Detalle_Venta_Hospedaje_Venta
FOREIGN KEY (Venta_Nro_Venta) REFERENCES [NULL_POINTERS].[Venta](Venta_Nro_Venta);

ALTER TABLE [NULL_POINTERS].[Detalle_Venta_Hospedaje]
ADD CONSTRAINT FK_Detalle_Venta_Hospedaje_Habitacion
FOREIGN KEY (Habitacion_Id) REFERENCES [NULL_POINTERS].[Habitacion](Habitacion_Id);

--Detalle_Venta_Excursion
ALTER TABLE [NULL_POINTERS].[Detalle_Venta_Excursion]
ADD CONSTRAINT FK_Detalle_Venta_Excursion_Venta
FOREIGN KEY (Venta_Nro_Venta) REFERENCES [NULL_POINTERS].[Venta](Venta_Nro_Venta);

ALTER TABLE [NULL_POINTERS].[Detalle_Venta_Excursion]
ADD CONSTRAINT FK_Detalle_Venta_Excursion_Excursion
FOREIGN KEY (Excursion_Id) REFERENCES [NULL_POINTERS].[Excursion](Excursion_Id);

--Encuesta
ALTER TABLE [NULL_POINTERS].[Encuesta]
ADD CONSTRAINT FK_Encuesta_Cliente
FOREIGN KEY (Cliente_Id) REFERENCES [NULL_POINTERS].[Cliente](Cliente_Id);

ALTER TABLE [NULL_POINTERS].[Encuesta]
ADD CONSTRAINT FK_Encuesta_Agente
FOREIGN KEY (Agente_Legajo) REFERENCES [NULL_POINTERS].[Agente](Agente_Legajo);

--Detalle_Encuesta
ALTER TABLE [NULL_POINTERS].[Detalle_Encuesta]
ADD CONSTRAINT FK_Detalle_Encuesta_Encuesta
FOREIGN KEY (Encuesta_Codigo_Encuesta) REFERENCES [NULL_POINTERS].[Encuesta](Encuesta_Codigo_Encuesta);

ALTER TABLE [NULL_POINTERS].[Detalle_Encuesta]
ADD CONSTRAINT FK_Detalle_Encuesta_Aspecto
FOREIGN KEY (Aspecto_Id) REFERENCES [NULL_POINTERS].[Aspecto](Aspecto_Id);

--------------------------- Migración de tablas --------------------------------------------------------

--Pais
GO
CREATE PROCEDURE [NULL_POINTERS].[Migrar_Pais]
AS
BEGIN
    INSERT INTO [NULL_POINTERS].[Pais] (
        Pais_Nombre
    )

    SELECT DISTINCT Aerolinea_Pais COLLATE Latin1_General_CI_AI
    FROM gd_esquema.Maestra
    WHERE Aerolinea_Pais IS NOT NULL
    
    UNION
    
    SELECT DISTINCT Aeropuerto_Salida_Pais COLLATE Latin1_General_CI_AI
    FROM gd_esquema.Maestra
    WHERE Aeropuerto_Salida_Pais IS NOT NULL

	UNION

	SELECT DISTINCT Aeropuerto_Llegada_Pais COLLATE Latin1_General_CI_AI
    FROM gd_esquema.Maestra
    WHERE Aeropuerto_Llegada_Pais IS NOT NULL
    
    UNION
    
    SELECT DISTINCT Hospedaje_Pais COLLATE Latin1_General_CI_AI
    FROM gd_esquema.Maestra
    WHERE Hospedaje_Pais IS NOT NULL;

END;
GO


--Ciudad
CREATE PROCEDURE [NULL_POINTERS].[Migrar_Ciudad]
AS
BEGIN
    INSERT INTO [NULL_POINTERS].[Ciudad] (
        Ciudad_Nombre,
		Pais_Id
    )
    
    SELECT DISTINCT 
		m.Aeropuerto_Salida_Ciudad COLLATE Latin1_General_CI_AI, 
		p.Pais_Id 
    FROM gd_esquema.Maestra m
	JOIN [NULL_POINTERS].[Pais] p
		ON p.Pais_Nombre COLLATE Latin1_General_CI_AI = m.Aeropuerto_Salida_Pais COLLATE Latin1_General_CI_AI
    WHERE m.Aeropuerto_Salida_Ciudad IS NOT NULL AND m.Aeropuerto_Salida_Pais IS NOT NULL
    
    UNION
    
    SELECT DISTINCT 
		m.Aeropuerto_Llegada_Ciudad COLLATE Latin1_General_CI_AI, 
		p.Pais_Id 
    FROM gd_esquema.Maestra m
	JOIN [NULL_POINTERS].[Pais] p
		ON p.Pais_Nombre COLLATE Latin1_General_CI_AI = m.Aeropuerto_Llegada_Pais COLLATE Latin1_General_CI_AI
    WHERE m.Aeropuerto_Llegada_Ciudad IS NOT NULL AND m.Aeropuerto_Llegada_Pais IS NOT NULL

	UNION

	SELECT DISTINCT 
		m.Hospedaje_Ciudad COLLATE Latin1_General_CI_AI, 
		p.Pais_Id
    FROM gd_esquema.Maestra m
	JOIN [NULL_POINTERS].[Pais] p
		ON p.Pais_Nombre COLLATE Latin1_General_CI_AI = m.Hospedaje_Pais COLLATE Latin1_General_CI_AI
	WHERE m.Hospedaje_Ciudad IS NOT NULL AND m.Hospedaje_Pais IS NOT NULL
	
	UNION

	SELECT DISTINCT 
		m.Detalle_Solicitud_Ciudad COLLATE Latin1_General_CI_AI, 
		p.Pais_Id
    FROM gd_esquema.Maestra m
	JOIN [NULL_POINTERS].[Ciudad] ciu 
		ON ciu.Ciudad_Nombre = m.Detalle_Solicitud_Ciudad 
	JOIN [NULL_POINTERS].[Pais] p
		ON p.Pais_Id = ciu.Pais_Id
	WHERE Detalle_Solicitud_Ciudad IS NOT NULL;
    
END;
GO


--Provincia
CREATE PROCEDURE [NULL_POINTERS].[Migrar_Provincia]
AS
BEGIN
    INSERT INTO [NULL_POINTERS].[Provincia] (
        Provincia_Nombre
    )

	SELECT DISTINCT Agencia_Provincia COLLATE Latin1_General_CI_AI
    FROM gd_esquema.Maestra
    WHERE Agencia_Provincia IS NOT NULL
    
    UNION
    
    SELECT DISTINCT Agente_Provincia COLLATE Latin1_General_CI_AI
    FROM gd_esquema.Maestra
    WHERE Agente_Provincia IS NOT NULL
    
    UNION
    
    SELECT DISTINCT Cliente_Provincia COLLATE Latin1_General_CI_AI
    FROM gd_esquema.Maestra
    WHERE Cliente_Provincia IS NOT NULL;

END;
GO


--Localidad
CREATE PROCEDURE [NULL_POINTERS].[Migrar_Localidad]
AS
BEGIN
    INSERT INTO [NULL_POINTERS].[Localidad] (
        Localidad_Nombre,
		Provincia_Id
    )

	SELECT DISTINCT 
		m.Agencia_Localidad COLLATE Latin1_General_CI_AI, 
		pro.Provincia_Id
    FROM gd_esquema.Maestra m
	JOIN [NULL_POINTERS].[Provincia] pro
		ON pro.Provincia_Nombre COLLATE Latin1_General_CI_AI = m.Agencia_Provincia COLLATE Latin1_General_CI_AI
    WHERE m.Agencia_Localidad IS NOT NULL AND m.Agencia_Provincia IS NOT NULL
    
    UNION
    
    SELECT DISTINCT 
		m.Agente_Localidad COLLATE Latin1_General_CI_AI, 
		prov.Provincia_Id
    FROM gd_esquema.Maestra m
    JOIN [NULL_POINTERS].[Provincia] prov
		ON prov.Provincia_Nombre COLLATE Latin1_General_CI_AI = m.Agente_Provincia COLLATE Latin1_General_CI_AI
	WHERE m.Agente_Localidad IS NOT NULL and m.Agente_Provincia IS NOT NULL

	UNION

	SELECT DISTINCT 
		m.Cliente_Localidad COLLATE Latin1_General_CI_AI, 
		prov.Provincia_Id
    FROM gd_esquema.Maestra m
    JOIN [NULL_POINTERS].[Provincia] prov
		ON prov.Provincia_Nombre COLLATE Latin1_General_CI_AI = m.Cliente_Provincia COLLATE Latin1_General_CI_AI
	WHERE m.Cliente_Localidad IS NOT NULL AND m.Cliente_Provincia IS NOT NULL
END;
GO

--Agencia
CREATE PROCEDURE [NULL_POINTERS].[Migrar_Agencia]
AS
BEGIN
    INSERT INTO [NULL_POINTERS].[Agencia] (
        Agencia_Nro_Agencia,
		Localidad_Id,
		Agencia_Direccion,
		Agencia_Telefono,
		Agencia_Mail
    )

	SELECT DISTINCT 
		m.Agencia_Nro_Agencia, 
		loc.Localidad_Id, 
		m.Agencia_Direccion, 
		m.Agencia_Telefono, 
		REPLACE(m.Agencia_Mail, ' ', '') AS Agencia_Mail
	FROM gd_esquema.Maestra m
	JOIN [NULL_POINTERS].[Provincia] prov
		ON prov.Provincia_Nombre COLLATE Latin1_General_CI_AI = m.Agencia_Provincia COLLATE Latin1_General_CI_AI
	JOIN [NULL_POINTERS].[Localidad] loc
		ON loc.Localidad_Nombre COLLATE Latin1_General_CI_AI = m.Agencia_Localidad COLLATE Latin1_General_CI_AI 
			AND loc.Provincia_Id = prov.Provincia_Id
	WHERE m.Agencia_Nro_Agencia IS NOT NULL
END;
GO

--Agente
CREATE PROCEDURE [NULL_POINTERS].[Migrar_Agente]
AS
BEGIN
    INSERT INTO [NULL_POINTERS].[Agente] (
		Agente_Legajo,
		Agencia_Nro_Agencia,
        Localidad_Id,
		Agente_Nombre,
		Agente_Apellido,
		Agente_Dni,
		Agente_Fecha_Nac,
		Agente_Telefono,
		Agente_Mail,
		Agente_Direccion
    )

	SELECT DISTINCT 
		m.Agente_Legajo, 
		m.Agencia_Nro_Agencia, 
		loc.Localidad_Id, 
		m.Agente_Nombre, 
		m.Agente_Apellido, 
		m.Agente_Dni, 
		m.Agente_Fecha_Nac, 
		m.Agente_Telefono, 
		REPLACE(m.Agente_Mail, ' ', '') AS Agente_Mail,
		m.Agente_Direccion
	FROM gd_esquema.Maestra m
	JOIN [NULL_POINTERS].[Provincia] prov
		ON prov.Provincia_Nombre COLLATE Latin1_General_CI_AI = m.Agente_Provincia COLLATE Latin1_General_CI_AI
	JOIN [NULL_POINTERS].[Localidad] loc
		ON loc.Localidad_Nombre COLLATE Latin1_General_CI_AI = m.Agente_Localidad COLLATE Latin1_General_CI_AI 
			AND loc.Provincia_Id = prov.Provincia_Id
	WHERE loc.Localidad_Id IS NOT NULL AND m.Agente_Dni IS NOT NULL 
END;
GO

--Cliente
CREATE PROCEDURE [NULL_POINTERS].[Migrar_Cliente]
AS
BEGIN
    INSERT INTO [NULL_POINTERS].[Cliente] (
        Localidad_Id,
		Cliente_Nombre,
		Cliente_Apellido,
		Cliente_Dni,
		Cliente_Fecha_Nac,
		Cliente_Tel,
		Cliente_Mail,
		Cliente_Direccion
    )

	SELECT DISTINCT 
		loc.Localidad_Id, 
		m.Cliente_Nombre, 
		m.Cliente_Apellido, 
		m.Cliente_Dni, 
		m.Cliente_Fecha_Nac, 
		m.Cliente_Tel, 
		REPLACE(m.Cliente_Mail, ' ', '') AS Cliente_Mail,
		m.Cliente_Direccion
	FROM gd_esquema.Maestra m
	JOIN [NULL_POINTERS].[Provincia] prov
		ON prov.Provincia_Nombre COLLATE Latin1_General_CI_AI = m.Cliente_Provincia COLLATE Latin1_General_CI_AI
	JOIN [NULL_POINTERS].[Localidad] loc
		ON loc.Localidad_Nombre COLLATE Latin1_General_CI_AI = m.Cliente_Localidad COLLATE Latin1_General_CI_AI 
			AND loc.Provincia_Id = prov.Provincia_Id
	WHERE loc.Localidad_Id IS NOT NULL AND m.Cliente_Dni IS NOT NULL
END;
GO

--Medio de Pago
CREATE PROCEDURE [NULL_POINTERS].[Migrar_Medio_Pago]
AS
BEGIN
    INSERT INTO [NULL_POINTERS].[Medio_Pago] (
        Medio_Pago_Descripcion
    )

	SELECT DISTINCT Venta_Medio_Pago
	FROM gd_esquema.Maestra
	WHERE Venta_Medio_Pago IS NOT NULL
END;
GO

--Aeropuerto
GO
CREATE PROCEDURE [NULL_POINTERS].[Migrar_Aeropuerto]
AS
BEGIN

	INSERT INTO [NULL_POINTERS].[Aeropuerto]
	(
		Aeropuerto_Codigo,
		Ciudad_Id,
		Aeropuerto_Descripcion
	)

	SELECT DISTINCT
		M.Aeropuerto_Salida_Codigo,
		C.Ciudad_Id,
		M.Aeropuerto_Salida_Descripcion
	FROM gd_esquema.Maestra M
	JOIN [NULL_POINTERS].[Pais] P
		ON P.Pais_Nombre COLLATE Latin1_General_CI_AI = M.Aeropuerto_Salida_Pais COLLATE Latin1_General_CI_AI
	JOIN [NULL_POINTERS].[Ciudad] C
		ON C.Ciudad_Nombre COLLATE Latin1_General_CI_AI = M.Aeropuerto_Salida_Ciudad COLLATE Latin1_General_CI_AI 
			AND C.Pais_Id = P.Pais_Id
	WHERE M.Aeropuerto_Salida_Codigo IS NOT NULL

	UNION

	SELECT DISTINCT
		M.Aeropuerto_Llegada_Codigo,
		C.Ciudad_Id,
		M.Aeropuerto_Llegada_Descripcion
	FROM gd_esquema.Maestra M
	JOIN [NULL_POINTERS].[Pais] P
		ON P.Pais_Nombre COLLATE Latin1_General_CI_AI = M.Aeropuerto_Llegada_Pais COLLATE Latin1_General_CI_AI
	JOIN [NULL_POINTERS].[Ciudad] C
		ON C.Ciudad_Nombre COLLATE Latin1_General_CI_AI = M.Aeropuerto_Llegada_Ciudad COLLATE Latin1_General_CI_AI 
			AND C.Pais_Id = P.Pais_Id
	WHERE M.Aeropuerto_Llegada_Codigo IS NOT NULL;

END
GO

--Alianza
GO
CREATE PROCEDURE [NULL_POINTERS].[Migrar_Alianza]
AS
BEGIN

	INSERT INTO [NULL_POINTERS].[Alianza]
	(
		Alianza_Nombre
	)

	SELECT DISTINCT
		M.Aerolinea_Alianza
	FROM gd_esquema.Maestra M
	WHERE M.Aerolinea_Alianza IS NOT NULL

END
GO

--Aerolinea
GO
CREATE PROCEDURE [NULL_POINTERS].[Migrar_Aerolinea]
AS
BEGIN

	INSERT INTO [NULL_POINTERS].[Aerolinea]
	(
		Aerolinea_Codigo,
		Pais_Id,
		Alianza_Id,
		Aerolinea_Nombre
	)

	SELECT DISTINCT
		M.Aerolinea_Codigo,
		P.Pais_Id,
		A.Alianza_Id,
		M.Aerolinea_Nombre

	FROM gd_esquema.Maestra M

	JOIN [NULL_POINTERS].[Pais] P
		ON P.Pais_Nombre COLLATE Latin1_General_CI_AI = M.Aerolinea_Pais COLLATE Latin1_General_CI_AI

	JOIN [NULL_POINTERS].[Alianza] A
		ON A.Alianza_Nombre = M.Aerolinea_Alianza

	WHERE M.Aerolinea_Codigo IS NOT NULL
		AND M.Aerolinea_Nombre IS NOT NULL
		AND M.Aerolinea_Pais IS NOT NULL
		AND M.Aerolinea_Alianza IS NOT NULL

END
GO

--Vuelo
GO
CREATE PROCEDURE [NULL_POINTERS].[Migrar_Vuelo]
AS
BEGIN

	INSERT INTO [NULL_POINTERS].[Vuelo]
	(
		Aerolinea_Codigo,
		Aeropuerto_Salida_Codigo,
		Aeropuerto_Llegada_Codigo,
		Vuelo_Fecha_Salida,
		Vuelo_Horario_Salida,
		Vuelo_Fecha_Llegada,
		Vuelo_Horario_Llegada,
		Vuelo_Duracion,
		Vuelo_Precio,
		Vuelo_Incluye_Carry,
		Vuelo_Incluye_Valija
	)

	SELECT DISTINCT
		M.Aerolinea_Codigo,
		M.Aeropuerto_Salida_Codigo,
		M.Aeropuerto_Llegada_Codigo,
		M.Vuelo_Fecha_Salida,
		M.Vuelo_Horario_Salida,
		M.Vuelo_Fecha_Llegada,
		M.Vuelo_Horario_Llegada,
		M.Vuelo_Duracion,
		M.Vuelo_Precio,
		M.Vuelo_Incluye_Carry,
		M.Vuelo_Incluye_Valija

	FROM gd_esquema.Maestra M

	WHERE M.Aerolinea_Codigo IS NOT NULL
		AND M.Aeropuerto_Salida_Codigo IS NOT NULL
		AND M.Aeropuerto_Llegada_Codigo IS NOT NULL
		AND M.Vuelo_Fecha_Salida IS NOT NULL

END
GO

--Hospedaje
GO
CREATE PROCEDURE [NULL_POINTERS].[Migrar_Hospedaje]
AS
BEGIN

	INSERT INTO [NULL_POINTERS].[Hospedaje]
	(
		Ciudad_Id,
		Hospedaje_Nombre,
		Hospedaje_Direccion,
		Hospedaje_Incluye_Desayuno,
		Hospedaje_Check_In,
		Hospedaje_Check_Out
	)

	SELECT DISTINCT
		C.Ciudad_Id,
		M.Hospedaje_Nombre,
		M.Hospedaje_Direccion,
		M.Hospedaje_Incluye_Desayuno,
		M.Hospedaje_Check_In,
		M.Hospedaje_Check_Out
	FROM gd_esquema.Maestra M
	JOIN [NULL_POINTERS].[Pais] P
		ON P.Pais_Nombre COLLATE Latin1_General_CI_AI = M.Hospedaje_Pais COLLATE Latin1_General_CI_AI
	JOIN [NULL_POINTERS].[Ciudad] C
		ON C.Ciudad_Nombre COLLATE Latin1_General_CI_AI = M.Hospedaje_Ciudad COLLATE Latin1_General_CI_AI
			AND C.Pais_Id = P.Pais_Id
	WHERE M.Hospedaje_Nombre IS NOT NULL

END
GO

--Habitacion
GO
CREATE PROCEDURE [NULL_POINTERS].[Migrar_Habitacion]
AS
BEGIN

	INSERT INTO [NULL_POINTERS].[Habitacion]
	(
		Hospedaje_Id,
		Habitacion_Nombre,
		Habitacion_Descripcion,
		Habitacion_Precio_Noche
	)

	SELECT DISTINCT
		H.Hospedaje_Id,
		M.Habitacion_Nombre,
		M.Habitacion_Descripcion,
		M.Habitacion_Precio_Noche

	FROM gd_esquema.Maestra M

	JOIN [NULL_POINTERS].[Hospedaje] H
		ON H.Hospedaje_Nombre = M.Hospedaje_Nombre

	WHERE M.Habitacion_Nombre IS NOT NULL

END
GO

--Proveedor
GO
CREATE PROCEDURE [NULL_POINTERS].[Migrar_Proveedor]
AS
BEGIN

	INSERT INTO [NULL_POINTERS].[Proveedor]
	(
		Proveedor_Nombre,
		Proveedor_Telefono,
		Proveedor_Mail
	)

	SELECT DISTINCT
		M.Proveedor_Nombre,
		M.Proveedor_Telefono,
		REPLACE(M.Proveedor_Mail, ' ', '') AS Proveedor_Mail --Elimina espacios en blanco dentro del campo Mail
	FROM gd_esquema.Maestra M
	WHERE M.Proveedor_Nombre IS NOT NULL
		AND M.Proveedor_Telefono IS NOT NULL
		AND M.Proveedor_Mail IS NOT NULL

END
GO

--Excursion
GO
CREATE PROCEDURE [NULL_POINTERS].[Migrar_Excursion]
AS
BEGIN

	INSERT INTO [NULL_POINTERS].[Excursion]
	(
		Proveedor_Id,
		Excursion_Nombre,
		Excursion_Descripcion,
		Excursion_Horario,
		Excursion_Duracion,
		Excursion_Precio
	)

	SELECT DISTINCT
		P.Proveedor_Id,
		M.Excursion_Nombre,
		M.Excursion_Descripcion,
		M.Excursion_Horario,
		M.Excursion_Duracion,
		M.Excursion_Precio

	FROM gd_esquema.Maestra M

	JOIN [NULL_POINTERS].[Proveedor] P
		ON P.Proveedor_Nombre = M.Proveedor_Nombre
		AND P.Proveedor_Telefono = M.Proveedor_Telefono
		AND P.Proveedor_Mail = REPLACE(M.Proveedor_Mail, ' ', '')

	WHERE M.Excursion_Nombre IS NOT NULL

END
GO

--Solicitud
GO
CREATE PROCEDURE [NULL_POINTERS].[Migrar_Solicitud]
AS
BEGIN

	INSERT INTO [NULL_POINTERS].[Solicitud]
	(
		Solicitud_Nro_Solicitud,
		Cliente_Id,
		Agente_Legajo,
		Solicitud_Fecha_Solicitud,
		Solicitud_Fecha_Inicio_Tentativa,
		Solicitud_Fecha_Fin_Tentativa,
		Solicitud_Cant_Pax,
		Solicitud_Observaciones,
		Solicitud_Presupuesto_Estimado
	)

	SELECT DISTINCT
		M.Solicitud_Nro_Solicitud,
		C.Cliente_Id,
		A.Agente_Legajo,
		M.Solicitud_Fecha_Solicitud,
		M.Solicitud_Fecha_Inicio_Tentativa,
		M.Solicitud_Fecha_Fin_Tentativa,
		M.Solicitud_Cant_Pax,
		M.Solicitud_Observaciones,
		M.Solicitud_Presupuesto_Estimado

	FROM gd_esquema.Maestra M

	JOIN [NULL_POINTERS].[Cliente] C
		ON C.Cliente_Dni = M.Cliente_Dni
		AND C.Cliente_Nombre = M.Cliente_Nombre
        AND C.Cliente_Apellido = M.Cliente_Apellido

	JOIN [NULL_POINTERS].[Agente] A
		ON A.Agente_Legajo = M.Agente_Legajo

	WHERE M.Solicitud_Nro_Solicitud IS NOT NULL
END
GO

--Detalle_Solicitud
CREATE PROCEDURE [NULL_POINTERS].[Migrar_Detalle_Solicitud] 
AS
BEGIN
	INSERT INTO [NULL_POINTERS].[Detalle_Solicitud] (
		Solicitud_Nro_Solicitud, 
		Ciudad_Id, 
		Detalle_Solicitud_Cant_Dias_Aprox, 
		Detalle_Solicitud_Observaciones
	)

	SELECT DISTINCT 
		M.Solicitud_Nro_Solicitud,
		C.Ciudad_Id,
		M.Detalle_Solicitud_Cant_Dias_Aprox,
		M.Detalle_Solicitud_Observaciones
	FROM gd_esquema.Maestra M
	JOIN [NULL_POINTERS].[Ciudad] C
		ON C.Ciudad_Nombre = M.Detalle_Solicitud_Ciudad
	WHERE M.Solicitud_Nro_Solicitud IS NOT NULL;
END
GO

--Estado_Propuesta
CREATE PROCEDURE [NULL_POINTERS].[Migrar_Estado_Propuesta]
AS
BEGIN
	INSERT INTO [NULL_POINTERS].[Estado_Propuesta](
		Estado_Propuesta_Descripcion
	)

	SELECT DISTINCT Propuesta_Estado
	FROM gd_esquema.Maestra
	WHERE Propuesta_Estado IS NOT NULL;
END
GO

--Propuesta
CREATE PROCEDURE [NULL_POINTERS].[Migrar_Propuesta]
AS
BEGIN
	INSERT INTO [NULL_POINTERS].[Propuesta] (
		Propuesta_Nro_Propuesta, 
		Solicitud_Nro_Solicitud, 
		Agente_Legajo,
		Estado_Propuesta_Id, 
		Propuesta_Fecha_Emision,
		Propuesta_Vigencia_Hasta, 
		Propuesta_Fecha_Desde, 
		Propuesta_Fecha_Hasta,
		Propuesta_Subtotal, 
		Propuesta_Descuento, 
		Propuesta_Importe_Total
	)

	SELECT DISTINCT 
		M.Propuesta_Nro_Propuesta,
		M.Solicitud_Nro_Solicitud,
		M.Agente_Legajo,
		EP.Estado_Propuesta_Id,  
		M.Propuesta_Fecha_Emision,
		M.Propuesta_Vigencia_Hasta,
		M.Propuesta_Fecha_Desde,
		M.Propuesta_Fecha_Hasta,
		M.Propuesta_Subtotal,
		M.Propuesta_Descuento,
		M.Propuesta_Importe_Total
	FROM gd_esquema.Maestra M
	JOIN [NULL_POINTERS].[Estado_Propuesta] EP 
		ON EP.Estado_Propuesta_Descripcion = M.Propuesta_Estado
	WHERE M.Propuesta_Nro_Propuesta IS NOT NULL;

END
GO

--Detalle_Propuesta_Vuelo
CREATE PROCEDURE [NULL_POINTERS].[Migrar_Detalle_Propuesta_Vuelo]
AS
BEGIN
	INSERT INTO [NULL_POINTERS].[Detalle_Propuesta_Vuelo] (
		Propuesta_Nro_Propuesta, 
		Vuelo_Id, 
		Detalle_Propuesta_Vuelo_Cant_Pasajes, 
		Detalle_Propuesta_Vuelo_Precio, 
		Detalle_Propuesta_Vuelo_Subtotal
	)
	
	SELECT
		M.Propuesta_Nro_Propuesta, 
		V.Vuelo_Id,
		MAX(M.Detalle_Propuesta_Vuelo_Cant_Pasajes), 
		MAX(M.Detalle_Propuesta_Vuelo_Precio), 
		MAX(M.Detalle_Propuesta_Vuelo_Subtotal)
	FROM gd_esquema.Maestra M
	JOIN [NULL_POINTERS].[Vuelo] V
		ON V.Vuelo_Fecha_Salida = M.Vuelo_Fecha_Salida
        AND V.Vuelo_Horario_Salida = M.Vuelo_Horario_Salida
        AND V.Vuelo_Fecha_Llegada = M.Vuelo_Fecha_Llegada
        AND V.Vuelo_Horario_Llegada = M.Vuelo_Horario_Llegada
        AND V.Aeropuerto_Salida_Codigo = M.Aeropuerto_Salida_Codigo 
        AND V.Aeropuerto_Llegada_Codigo = M.Aeropuerto_Llegada_Codigo
        AND V.Aerolinea_Codigo = M.Aerolinea_Codigo
	WHERE M.Propuesta_Nro_Propuesta IS NOT NULL 
		AND M.Aerolinea_Codigo IS NOT NULL
		AND M.Detalle_Propuesta_Vuelo_Precio IS NOT NULL
	GROUP BY
		M.Propuesta_Nro_Propuesta, 
        V.Vuelo_Id;
END
GO

--Detalle_Propuesta_Hospedaje
CREATE PROCEDURE [NULL_POINTERS].[Migrar_Detalle_Propuesta_Hospedaje]
AS
BEGIN
	INSERT INTO [NULL_POINTERS].[Detalle_Propuesta_Hospedaje] (
		Propuesta_Nro_Propuesta, 
		Habitacion_Id, 
		Detalle_Propuesta_Hospedaje_Fecha_Desde, 
		Detalle_Propuesta_Hospedaje_Fecha_Hasta, 
		Detalle_Propuesta_Hospedaje_Cant, 
		Detalle_Propuesta_Hospedaje_Precio, 
		Detalle_Propuesta_Hospedaje_Subtotal
	)
	
	SELECT DISTINCT 
		M.Propuesta_Nro_Propuesta, 
		H.Habitacion_Id, 
		MAX(M.Detalle_Propuesta_Hospedaje_Fecha_Desde), 
		MAX(M.Detalle_Propuesta_Hospedaje_Fecha_Hasta), 
		MAX(M.Detalle_Propuesta_Hospedaje_Cant), 
		MAX(M.Detalle_Propuesta_Hospedaje_Precio), 
		MAX(M.Detalle_Propuesta_Hospedaje_Subtotal)
	FROM gd_esquema.Maestra M
	JOIN [NULL_POINTERS].[Hospedaje] HOS 
		ON HOS.Hospedaje_Nombre = M.Hospedaje_Nombre
	JOIN [NULL_POINTERS].[Habitacion] H 
		ON H.Hospedaje_Id = HOS.Hospedaje_Id  
			AND H.Habitacion_Nombre = M.Habitacion_Nombre
	WHERE M.Propuesta_Nro_Propuesta IS NOT NULL
		AND M.Habitacion_Nombre IS NOT NULL
	GROUP BY
		M.Propuesta_Nro_Propuesta,
		H.Habitacion_Id;
END
GO

--Canal_Venta
CREATE PROCEDURE [NULL_POINTERS].[Migrar_Canal_Venta]
AS
BEGIN
	INSERT INTO [NULL_POINTERS].[Canal_Venta] (
		Canal_Venta_Descripcion
	)
	
	SELECT DISTINCT Venta_Canal_Venta
	FROM gd_esquema.Maestra
	WHERE Venta_Canal_Venta IS NOT NULL;
END
GO

--Venta
CREATE PROCEDURE [NULL_POINTERS].[Migrar_Venta]
AS
BEGIN
	INSERT INTO [NULL_POINTERS].[Venta] (
		Venta_Nro_Venta,
		Canal_Venta_Id, 
		Medio_Pago_Id, 
		Cliente_Id, 
		Agente_Legajo, 
		Venta_Fecha_Venta, 
		Venta_Subtotal, 
		Venta_Descuento, 
		Venta_Importe_Total
	)

	SELECT DISTINCT 
		M.Venta_Nro_Venta, 
		CV.Canal_Venta_Id, 
		MP.Medio_Pago_Id, 
		CLIE.Cliente_Id, 
		M.Agente_Legajo, 
		M.Venta_Fecha_Venta, 
		M.Venta_Subtotal, 
		M.Venta_Descuento, 
		M.Venta_Importe_Total
	FROM gd_esquema.Maestra M
	JOIN [NULL_POINTERS].[Canal_Venta] CV 
		ON M.Venta_Canal_Venta = CV.Canal_Venta_Descripcion
	JOIN [NULL_POINTERS].[Medio_Pago] MP 
		ON M.Venta_Medio_Pago =	MP.Medio_Pago_Descripcion
	JOIN [NULL_POINTERS].[Cliente] CLIE 
		ON M.Cliente_Dni = CLIE.Cliente_Dni
			AND	M.Cliente_Nombre = CLIE.Cliente_Nombre
			AND M.Cliente_Apellido = CLIE.Cliente_Apellido
	WHERE M.Venta_Nro_Venta IS NOT NULL;

END
GO

--Venta_Propuesta
CREATE PROCEDURE [NULL_POINTERS].[Migrar_Venta_Propuesta]
AS
BEGIN
	INSERT INTO [NULL_POINTERS].[Venta_Propuesta] (
		Venta_Nro_Venta, 
		Propuesta_Nro_Propuesta
	)
	SELECT DISTINCT 
		Venta_Nro_Venta, 
		Propuesta_Nro_Propuesta
	FROM gd_esquema.Maestra
	WHERE Venta_Nro_Venta IS NOT NULL 
		AND Propuesta_Nro_Propuesta IS NOT NULL;
END
GO

--Detalle_Venta_Vuelo
CREATE PROCEDURE [NULL_POINTERS].[Migrar_Detalle_Venta_Vuelo]
AS
BEGIN
	INSERT INTO [NULL_POINTERS].[Detalle_Venta_Vuelo] (
		Detalle_Venta_Vuelo_Cod_Reserva, 
		Venta_Nro_Venta,
		Vuelo_Id, 
		Detalle_Venta_Vuelo_Cantidad_Pasajes, 
		Detalle_Venta_Vuelo_Precio_Unitario, 
		Detalle_Venta_Vuelo_Subtotal
	)
	
	SELECT
		M.Detalle_Venta_Vuelo_Cod_Reserva, 
		M.Venta_Nro_Venta,
		V.Vuelo_Id,
		MAX(M.Detalle_Venta_Vuelo_Cantidad_Pasajes), 
		MAX(M.Detalle_Venta_Vuelo_Precio_Unitario), 
		MAX(M.Detalle_Venta_Vuelo_Subtotal)
	FROM gd_esquema.Maestra M
	JOIN [NULL_POINTERS].[Vuelo] V
		ON V.Vuelo_Fecha_Salida = M.Vuelo_Fecha_Salida
        AND V.Vuelo_Horario_Salida = M.Vuelo_Horario_Salida
        AND V.Vuelo_Fecha_Llegada = M.Vuelo_Fecha_Llegada
        AND V.Vuelo_Horario_Llegada = M.Vuelo_Horario_Llegada
        AND V.Aeropuerto_Salida_Codigo = M.Aeropuerto_Salida_Codigo 
        AND V.Aeropuerto_Llegada_Codigo = M.Aeropuerto_Llegada_Codigo
        AND V.Aerolinea_Codigo = M.Aerolinea_Codigo
	WHERE M.Detalle_Venta_Vuelo_Cod_Reserva IS NOT NULL 
		AND M.Aerolinea_Codigo IS NOT NULL
		AND M.Detalle_Venta_Vuelo_Precio_Unitario IS NOT NULL
	GROUP BY
		M.Detalle_Venta_Vuelo_Cod_Reserva,
		M.Venta_Nro_Venta, 
        V.Vuelo_Id;
END
GO

--Detalle_Venta_Hospedaje
CREATE PROCEDURE [NULL_POINTERS].[Migrar_Detalle_Venta_Hospedaje]
AS
BEGIN
    INSERT INTO [NULL_POINTERS].[Detalle_Venta_Hospedaje] (
        Detalle_Venta_Hospedaje_Cod_Reserva, 
        Venta_Nro_Venta,
        Habitacion_Id,
        Detalle_Venta_Hospedaje_Fecha_Desde,
        Detalle_Venta_Hospedaje_Fecha_Hasta,
        Detalle_Venta_Hospedaje_Cantidad,
        Detalle_Venta_Hospedaje_Precio_Unitario,
        Detalle_Venta_Hospedaje_Subtotal
    )
    
    SELECT
        M.Detalle_Venta_Hospedaje_Cod_Reserva, 
        M.Venta_Nro_Venta,
        H.Habitacion_Id,
        MAX(M.Detalle_Venta_Hospedaje_Fecha_Desde),
        MAX(M.Detalle_Venta_Hospedaje_Fecha_Hasta),
        MAX(M.Detalle_Venta_Hospedaje_Cantidad),
        MAX(M.Detalle_Venta_Hospedaje_Precio_Unitario), 
        MAX(M.Detalle_Venta_Hospedaje_Subtotal)
    FROM gd_esquema.Maestra M
    JOIN [NULL_POINTERS].[Hospedaje] HOS 
        ON HOS.Hospedaje_Nombre = M.Hospedaje_Nombre
    JOIN [NULL_POINTERS].[Habitacion] H 
        ON H.Habitacion_Nombre = M.Habitacion_Nombre
			AND H.Hospedaje_Id = HOS.Hospedaje_Id 
    WHERE M.Detalle_Venta_Hospedaje_Cod_Reserva IS NOT NULL 
        AND M.Venta_Nro_Venta IS NOT NULL
        AND M.Detalle_Venta_Hospedaje_Precio_Unitario IS NOT NULL
    GROUP BY
        M.Detalle_Venta_Hospedaje_Cod_Reserva,
        M.Venta_Nro_Venta, 
        H.Habitacion_Id;
END
GO

--Detalle_Venta_Excursion
CREATE PROCEDURE [NULL_POINTERS].[Migrar_Detalle_Venta_Excursion]
AS
BEGIN
	INSERT INTO [NULL_POINTERS].[Detalle_Venta_Excursion] (
		Detalle_Venta_Excursion_Cod_Reserva, 
		Venta_Nro_Venta,
		Excursion_Id,
		Detalle_Venta_Excursion_Fecha_Reserva,
		Detalle_Venta_Excursion_Cant,
		Detalle_Venta_Excursion_Precio_Unitario,
		Detalle_Venta_Excursion_Subtotal
	)
	
	SELECT
		M.Detalle_Venta_Excursion_Cod_Reserva,
		M.Venta_Nro_Venta,
		E.Excursion_Id,
		MAX(M.Detalle_Venta_Excursion_Fecha_Reserva),
		MAX(M.Detalle_Venta_Excursion_Cant),
		MAX(M.Detalle_Venta_Excursion_Precio_Unitario),
		MAX(M.Detalle_Venta_Excursion_Subtotal)
	FROM gd_esquema.Maestra M
	JOIN [NULL_POINTERS].[Proveedor] P
		ON P.Proveedor_Nombre = M.Proveedor_Nombre
	JOIN [NULL_POINTERS].[Excursion] E
		ON E.Excursion_Nombre = M.Excursion_Nombre
			AND E.Proveedor_Id = P.Proveedor_Id
	WHERE M.Detalle_Venta_Excursion_Cod_Reserva IS NOT NULL 
		AND M.Venta_Nro_Venta IS NOT NULL
		AND M.Detalle_Venta_Excursion_Precio_Unitario IS NOT NULL
	GROUP BY
		M.Detalle_Venta_Excursion_Cod_Reserva,
		M.Venta_Nro_Venta, 
        E.Excursion_Id;
END
GO

--Encuesta
CREATE PROCEDURE [NULL_POINTERS].[Migrar_Encuesta]
AS
BEGIN
	INSERT INTO [NULL_POINTERS].[Encuesta] (
		Encuesta_Codigo_Encuesta, 
		Cliente_Id, 
		Agente_Legajo, 
		Encuesta_Fecha_Encuesta, 
		Encuesta_Comentarios
	)
	
	SELECT DISTINCT 
		M.Encuesta_Codigo_Encuesta,
		CLIE.Cliente_Id,
		M.Agente_Legajo,
		M.Encuesta_Fecha_Encuesta,
		M.Encuesta_Comentarios
	FROM gd_esquema.Maestra M
	JOIN [NULL_POINTERS].[Cliente] CLIE 
		ON M.Cliente_Dni = CLIE.Cliente_Dni
			AND	M.Cliente_Nombre = CLIE.Cliente_Nombre
			AND M.Cliente_Apellido = CLIE.Cliente_Apellido
	WHERE M.Encuesta_Codigo_Encuesta IS NOT NULL;

END
GO

--Aspecto
CREATE PROCEDURE [NULL_POINTERS].[Migrar_Aspecto]
AS
BEGIN
	INSERT INTO [NULL_POINTERS].[Aspecto] (
		Aspecto_Aspecto
	)
	
	SELECT DISTINCT Aspecto_Aspecto
	FROM gd_esquema.Maestra
	WHERE Aspecto_Aspecto IS NOT NULL;
END
GO

--Detalle_Encuesta
CREATE PROCEDURE [NULL_POINTERS].[Migrar_Detalle_Encuesta]
AS
BEGIN
	INSERT INTO [NULL_POINTERS].[Detalle_Encuesta] (
		Encuesta_Codigo_Encuesta, 
		Aspecto_Id,
		Detalle_Encuesta_Puntaje
	)
	SELECT DISTINCT 
		M.Encuesta_Codigo_Encuesta,
		A.Aspecto_Id,
		M.Detalle_Encuesta_Puntaje
	FROM gd_esquema.Maestra M
	JOIN [NULL_POINTERS].[Aspecto] A
		ON M.Aspecto_Aspecto = A.Aspecto_Aspecto
	WHERE M.Encuesta_Codigo_Encuesta IS NOT NULL
		AND M.Aspecto_Aspecto IS NOT NULL;
END
GO

-------------------- Ejecución de Procedures ---------------------------

EXEC [NULL_POINTERS].[Migrar_Pais];
EXEC [NULL_POINTERS].[Migrar_Ciudad];
EXEC [NULL_POINTERS].[Migrar_Provincia];
EXEC [NULL_POINTERS].[Migrar_Localidad];
EXEC [NULL_POINTERS].[Migrar_Agencia];
EXEC [NULL_POINTERS].[Migrar_Agente];
EXEC [NULL_POINTERS].[Migrar_Cliente];
EXEC [NULL_POINTERS].[Migrar_Medio_Pago];
EXEC [NULL_POINTERS].[Migrar_Aeropuerto]
EXEC [NULL_POINTERS].[Migrar_Alianza]
EXEC [NULL_POINTERS].[Migrar_Aerolinea]
EXEC [NULL_POINTERS].[Migrar_Vuelo]
EXEC [NULL_POINTERS].[Migrar_Hospedaje]
EXEC [NULL_POINTERS].[Migrar_Habitacion]
EXEC [NULL_POINTERS].[Migrar_Proveedor]
EXEC [NULL_POINTERS].[Migrar_Excursion]
EXEC [NULL_POINTERS].[Migrar_Solicitud]
EXEC [NULL_POINTERS].[Migrar_Detalle_Solicitud]
EXEC [NULL_POINTERS].[Migrar_Estado_Propuesta]
EXEC [NULL_POINTERS].[Migrar_Propuesta]
EXEC [NULL_POINTERS].[Migrar_Detalle_Propuesta_Vuelo]
EXEC [NULL_POINTERS].[Migrar_Detalle_Propuesta_Hospedaje]
EXEC [NULL_POINTERS].[Migrar_Canal_Venta]
EXEC [NULL_POINTERS].[Migrar_Venta]
EXEC [NULL_POINTERS].[Migrar_Venta_Propuesta]
EXEC [NULL_POINTERS].[Migrar_Detalle_Venta_Vuelo]
EXEC [NULL_POINTERS].[Migrar_Detalle_Venta_Hospedaje]
EXEC [NULL_POINTERS].[Migrar_Detalle_Venta_Excursion]
EXEC [NULL_POINTERS].[Migrar_Encuesta]
EXEC [NULL_POINTERS].[Migrar_Aspecto]
EXEC [NULL_POINTERS].[Migrar_Detalle_Encuesta]