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
) ON [PRIMARY]
GO

--Dirección
CREATE TABLE [NULL_POINTERS].[Direccion] (
	Direccion_Id bigint IDENTITY(1,1) NOT NULL,
	Localidad_Id bigint	NOT NULL,
    Direccion_Detalle NVARCHAR(255)
) ON [PRIMARY]
GO

--Agencia
CREATE TABLE [NULL_POINTERS].[Agencia] (
	Agencia_Nro_Agencia bigint NOT NULL,
	Direccion_Id bigint NOT NULL,
	Agencia_Telefono NVARCHAR(255),
	Agencia_Mail NVARCHAR(255)
) ON [PRIMARY]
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
) ON [PRIMARY]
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
) ON [PRIMARY]
GO

--Medio de Pago
CREATE TABLE [NULL_POINTERS].[Medio_Pago] (
	Medio_Pago_Id bigint IDENTITY(1,1) NOT NULL,
	Medio_Pago_Descripcion NVARCHAR(255)
) ON [PRIMARY]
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

