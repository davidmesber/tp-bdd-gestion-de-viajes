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
    Pais_Id bigint IDENTITY(1,1) NOT NULL,
    Pais_Nombre NVARCHAR(255)
) ON [PRIMARY];
GO

--Provincia
CREATE TABLE [NULL_POINTERS].[Provincia] (
    Provincia_Id bigint IDENTITY(1,1) NOT NULL,
    Pais_Id bigint NOT NULL,
    Provincia_Nombre NVARCHAR(255)
) ON [PRIMARY];
GO

--Ciudad
CREATE TABLE [NULL_POINTERS].[Ciudad] (
    Ciudad_Id bigint IDENTITY(1,1) NOT NULL,
    Provincia_Id bigint NOT NULL,
    Ciudad_Nombre NVARCHAR(255)
) ON [PRIMARY];
GO

--Localidad
CREATE TABLE [NULL_POINTERS].[Localidad] (
	Localidad_Id bigint IDENTITY(1,1) NOT NULL,
	Ciudad_Id bigint NOT NULL,
    Localidad_Nombre NVARCHAR(255)
) ON [PRIMARY];
GO

--Dirección
CREATE TABLE [NULL_POINTERS].[Direccion] (
	Direccion_Id bigint IDENTITY(1,1) NOT NULL,
	Localidad_Id bigint	NOT NULL,
    Direccion_Detalle NVARCHAR(255)
) ON [PRIMARY];
GO

--Agencia
CREATE TABLE [NULL_POINTERS].[Agencia] (
	Agencia_Nro_Agencia bigint NOT NULL,
	Direccion_Id bigint NOT NULL,
	Agencia_Telefono NVARCHAR(255),
	Agencia_Mail NVARCHAR(255)
) ON [PRIMARY];
GO

--Agente
CREATE TABLE [NULL_POINTERS].[Agente] (
	Agente_Legajo bigint NOT NULL,
	Direccion_Id bigint	NOT NULL,
	Agencia_Nro_Agencia bigint NOT NULL,
	Agente_Nombre NVARCHAR(255),
	Agente_Apellido NVARCHAR(255),
	Agente_Dni NVARCHAR(255),
	Agente_Fecha_Nac date,
	Agente_Telefono NVARCHAR(255),
	Agente_Mail NVARCHAR(255)
) ON [PRIMARY];
GO

--Cliente
CREATE TABLE [NULL_POINTERS].[Cliente] (
	Cliente_Id bigint IDENTITY(1,1) NOT NULL,
	Direccion_Id bigint	NOT NULL,
	Cliente_Nombre NVARCHAR(255),
	Cliente_Apellido NVARCHAR(255),
	Cliente_Dni NVARCHAR(255),
	Cliente_Fecha_Nac date,
	Cliente_Telefono NVARCHAR(255),
	Cliente_Mail NVARCHAR(255)
) ON [PRIMARY];
GO

--Medio de Pago
CREATE TABLE [NULL_POINTERS].[Medio_Pago] (
	Medio_Pago_Id bigint IDENTITY(1,1) NOT NULL,
	Medio_Pago_Descripcion NVARCHAR(255)
) ON [PRIMARY];
GO

---- yo

--Aeropuerto
CREATE TABLE [NULL_POINTERS].[Aeropuerto] (
	Aeropuerto_Codigo NVARCHAR(10) NOT NULL,
	Ciudad_Id bigint NOT NULL,
	Aeropuerto_Descripcion NVARCHAR(200)
) ON [PRIMARY];
GO

--Alianza
CREATE TABLE [NULL_POINTERS].[Alianza] (
	Alianza_Id bigint IDENTITY(1,1) NOT NULL,
	Alianza_Nombre NVARCHAR(255)
) ON [PRIMARY];
GO

--Aerolinea
CREATE TABLE [NULL_POINTERS].[Aerolinea] (
	Aerolinea_Codigo NVARCHAR(255) NOT NULL,
	Pais_Id bigint NOT NULL,
	Alianza_Id bigint NOT NULL,
	Aerolinea_Nombre NVARCHAR(255) NOT NULL
) ON [PRIMARY];
GO

--Vuelo
CREATE TABLE [NULL_POINTERS].[Vuelo] (
	Vuelo_Codigo NVARCHAR(10) NOT NULL,
	Aerolinea_Codigo NVARCHAR(255) NOT NULL,
	Aeropuerto_Salida_Codigo NVARCHAR(10) NOT NULL,
	Aeropuerto_Llegada_Codigo NVARCHAR(10) NOT NULL,
	Vuelo_Fecha_Salida DATETIME2(6) NOT NULL,
	Vuelo_Horario_Salida NVARCHAR(50) NOT NULL,
	Vuelo_Fecha_Llegada DATETIME2(6) NOT NULL,
	Vuelo_Horario_Llegada NVARCHAR(50) NOT NULL,
	Vuelo_Duracion bigint NOT NULL,
	Vuelo_Precio decimal NOT NULL,
	Vuelo_Incluye_Carry bit NOT NULL,
	Vuelo_Incluye_Valija bit NOT NULL
) ON [PRIMARY];
GO

--Hospedaje
CREATE TABLE [NULL_POINTERS].[Hospedaje] (
	Hospedaje_Id bigint IDENTITY(1,1) NOT NULL,
	Direccion_Id bigint NOT NULL,
	Hospedaje_Nombre NVARCHAR(255) NOT NULL,
	Hospedaje_Incluye_Desayuno bit NOT NULL,
	Hospedaje_Check_In NVARCHAR(50) NOT NULL,
	Hospedaje_Check_Out NVARCHAR(50) NOT NULL
) ON [PRIMARY];
GO

--Habitacion
CREATE TABLE [NULL_POINTERS].[Habitacion] (
	Habitacion_Id bigint IDENTITY(1,1) NOT NULL,
	Hospedaje_Id bigint NOT NULL,
	Habitacion_Nombre NVARCHAR(255) NOT NULL,
	Habitacion_Descripcion NVARCHAR(MAX) NOT NULL, 
	Habitacion_Precio_Noche decimal NOT NULL
) ON [PRIMARY];
GO 

--Proveedor
CREATE TABLE [NULL_POINTERS].[Proveedor] (
	Proveedor_Id bigint IDENTITY(1,1) NOT NULL,
	Proveedor_Nombre NVARCHAR(255) NOT NULL,
	Proveedor_Telefono NVARCHAR(255) NOT NULL,
	Proveedor_Mail NVARCHAR(255) NOT NULL
) ON [PRIMARY];
GO

--Excursion
CREATE TABLE [NULL_POINTERS].[Excursion] (
	Excursion_Id bigint IDENTITY(1,1) NOT NULL,
	Proveedor_Id bigint NOT NULL,
	Excursion_Nombre NVARCHAR(255) NOT NULL,
	Excursion_Descripcion NVARCHAR(MAX) NOT NULL,
	Excursion_Horario NVARCHAR(50) NOT NULL,
	Excursion_Duracion bigint NOT NULL,
	Excursion_Precio decimal NOT NULL
) ON [PRIMARY];
GO 

--Solicitud
CREATE TABLE [NULL_POINTERS].[Solicitud] (
	Solicitud_Nro_Solicitud bigint IDENTITY(1,1) NOT NULL,
	Cliente_Id bigint NOT NULL,
	Agente_Legajo bigint NOT NULL,
	Solicitud_Fecha_Solicitud DATETIME2(6) NOT NULL,
	Solicitud_Fecha_Inicio_Tentativa DATETIME2(6) NOT NULL,
	Solicitud_Fecha_Fin_Tentativa DATETIME2(6) NOT NULL,
	Solicitud_Cant_Pax bigint NOT NULL,
	Solicitud_Observaciones NVARCHAR(MAX) NOT NULL,
	Solicitud_Presupuesto_Estimado decimal(18, 2) NOT NULL
) ON [PRIMARY];
GO 

-------------------- Creación de Primary Keys (PK) ---------------------------

--Pais
ALTER TABLE [NULL_POINTERS].[Pais]
ADD CONSTRAINT PK_Pais PRIMARY KEY (Pais_Id);

--Provincia
ALTER TABLE [NULL_POINTERS].[Provincia]
ADD CONSTRAINT PK_Provincia PRIMARY KEY (Provincia_Id);

--Ciudad
ALTER TABLE [NULL_POINTERS].[Ciudad]
ADD CONSTRAINT PK_Ciudad PRIMARY KEY (Ciudad_Id);

--Localidad
ALTER TABLE [NULL_POINTERS].[Localidad]
ADD CONSTRAINT PK_Localidad PRIMARY KEY (Localidad_Id);

--Dirección
ALTER TABLE [NULL_POINTERS].[Direccion]
ADD CONSTRAINT PK_Direccion PRIMARY KEY (Direccion_Id);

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
ADD CONSTRAINT PK_Vuelo PRIMARY KEY (Vuelo_Codigo);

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

-------------------- Creación de Foreign Keys (FK) ---------------------------

--Provincia
ALTER TABLE [NULL_POINTERS].[Provincia]
ADD CONSTRAINT FK_Provincia_Pais 
FOREIGN KEY (Pais_Id) REFERENCES [NULL_POINTERS].[Pais](Pais_Id);

--Ciudad
ALTER TABLE [NULL_POINTERS].[Ciudad]
ADD CONSTRAINT FK_Ciudad_Provincia 
FOREIGN KEY (Provincia_Id) REFERENCES [NULL_POINTERS].[Provincia](Provincia_Id);

--Localidad
ALTER TABLE [NULL_POINTERS].[Localidad]
ADD CONSTRAINT FK_Localidad_Ciudad 
FOREIGN KEY (Ciudad_Id) REFERENCES [NULL_POINTERS].[Ciudad](Ciudad_Id);

--Direccion
ALTER TABLE [NULL_POINTERS].[Direccion]
ADD CONSTRAINT FK_Direccion_Localidad 
FOREIGN KEY (Localidad_Id) REFERENCES [NULL_POINTERS].[Localidad](Localidad_Id);

--Agencia
ALTER TABLE [NULL_POINTERS].[Agencia]
ADD CONSTRAINT FK_Agencia_Direccion 
FOREIGN KEY (Direccion_Id) REFERENCES [NULL_POINTERS].[Direccion](Direccion_Id);

--Agente
ALTER TABLE [NULL_POINTERS].[Agente]
ADD CONSTRAINT FK_Agente_Direccion 
FOREIGN KEY (Direccion_Id) REFERENCES [NULL_POINTERS].[Direccion](Direccion_Id);

ALTER TABLE [NULL_POINTERS].[Agente]
ADD CONSTRAINT FK_Agente_Agencia 
FOREIGN KEY (Agencia_Nro_Agencia) REFERENCES [NULL_POINTERS].[Agencia](Agencia_Nro_Agencia);

--Cliente
ALTER TABLE [NULL_POINTERS].[Cliente]
ADD CONSTRAINT FK_Cliente_Direccion 
FOREIGN KEY (Direccion_Id) REFERENCES [NULL_POINTERS].[Direccion](Direccion_Id);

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
ADD CONSTRAINT FK_Hospedaje_Direccion
FOREIGN KEY (Direccion_Id) REFERENCES [NULL_POINTERS].[Direccion](Direccion_Id);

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