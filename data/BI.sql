BEGIN TRANSACTION;

USE [GD1C2025]
GO

-------------------- Creación de tablas ---------------------------

---------TABLAS DE DIMENSIONES-----------

--Tiempo
CREATE TABLE [NULL_POINTERS].[BI_Dim_Tiempo] (
    Tiempo_Id BIGINT IDENTITY(1,1) NOT NULL,
    Año INT,
    Cuatrimestre INT,
    Mes INT
) ON [PRIMARY];
GO

--Temporada
CREATE TABLE [NULL_POINTERS].[BI_Dim_Temporada] (
    Temporada_Id BIGINT IDENTITY(1,1) NOT NULL,
    Temporada_Detalle NVARCHAR(50)
) ON [PRIMARY];
GO

--Rango_Etario_Cliente
CREATE TABLE [NULL_POINTERS].[BI_Dim_Rango_Etario_Cliente] (
    Rango_Etario_Cliente_Id BIGINT IDENTITY(1,1) NOT NULL,
    Rango_Detalle NVARCHAR(50)
) ON [PRIMARY];
GO

--Rango_Etario_Agente
CREATE TABLE [NULL_POINTERS].[BI_Dim_Rango_Etario_Agente] (
    Rango_Etario_Agente_Id BIGINT IDENTITY(1,1) NOT NULL,
    Rango_Detalle NVARCHAR(50)
) ON [PRIMARY];
GO

--Canal_Venta
CREATE TABLE [NULL_POINTERS].[BI_Dim_Canal_Venta] (
    Canal_Venta_Id BIGINT IDENTITY(1,1) NOT NULL,
    Canal_Venta_Detalle NVARCHAR(50)
) ON [PRIMARY];
GO

--Tipo_Servicio
CREATE TABLE [NULL_POINTERS].[BI_Dim_Tipo_Servicio] (
    Tipo_Servicio_Id BIGINT IDENTITY(1,1) NOT NULL,
    Tipo_Detalle NVARCHAR(50)
) ON [PRIMARY];
GO

--Estado_Propuesta
CREATE TABLE [NULL_POINTERS].[BI_Dim_Estado_Propuesta] (
    Estado_Propuesta_Id BIGINT IDENTITY(1,1) NOT NULL,
    Estado_Detalle NVARCHAR(50)
) ON [PRIMARY];
GO

--Aspecto
CREATE TABLE [NULL_POINTERS].[BI_Dim_Aspecto] (
    Aspecto_Id BIGINT IDENTITY(1,1) NOT NULL,
    Aspecto_Detalle NVARCHAR(255)
) ON [PRIMARY];
GO

----------TABLAS DE HECHOS-------------

--Venta
CREATE TABLE [NULL_POINTERS].[BI_Hechos_Venta] (
    Hechos_Venta_Id BIGINT IDENTITY(1,1) NOT NULL,
    Tiempo_Id BIGINT,
    Rango_Etario_Cliente_Id BIGINT,
    Canal_Venta_Id BIGINT,
    Tipo_Servicio_Id BIGINT,
    Venta_Subtotal DECIMAL(18,2),
    Venta_Descuento DECIMAL(18,2),
    Venta_Importe_Total DECIMAL(18,2) 
) ON [PRIMARY];
GO

--Solicitud
CREATE TABLE [NULL_POINTERS].[BI_Hechos_Solicitud] (
    Hechos_Solicitud_Id BIGINT IDENTITY(1,1) NOT NULL,
    Rango_Etario_Cliente_Id BIGINT,
    Tiempo_Solicitud_Id BIGINT,
    Tiempo_Inicio_Tentativo_Id BIGINT,
    Tiempo_Fin_Tentativo_Id BIGINT,
    Temporada_Id BIGINT,
    Solicitud_Cant_Pax INT,
    Solicitud_Presupuesto_Estimado DECIMAL(18,2),
    Solicitud_Cant INT,
    Solicitud_Dias_Anticipacion INT
) ON [PRIMARY];
GO

--Propuesta
CREATE TABLE [NULL_POINTERS].[BI_Hechos_Propuesta] (
    Hechos_Propuesta_Id BIGINT IDENTITY(1,1) NOT NULL,
    Rango_Etario_Agente_Id BIGINT,
    Tiempo_Emision_Id BIGINT,
    Tiempo_Vigencia_Hasta_Id BIGINT,
    Tiempo_Desde_Id BIGINT,
    Tiempo_Hasta_Id BIGINT,
    Estado_Propuesta_Id BIGINT,
    Propuesta_Subtotal DECIMAL(18,2),
    Propuesta_Descuento DECIMAL(18,2),
    Propuesta_Importe_Total DECIMAL(18,2),
    Propuesta_Cant INT,
    Propuesta_Tiempo_Respuesta_Dias INT,
    Propuesta_Desvio_Presupuesto DECIMAL(18,2)
) ON [PRIMARY];
GO

--Encuesta
CREATE TABLE [NULL_POINTERS].[BI_Hechos_Encuesta] (
    Hechos_Encuesta_Id BIGINT IDENTITY(1,1) NOT NULL,
    Rango_Etario_Agente_Id BIGINT,
    Tiempo_Id BIGINT,
    Aspecto_Id BIGINT,
    Encuesta_Puntaje INT
) ON [PRIMARY];
GO

-------------------- Creación de Primary Keys (PK) ---------------------------
--Tiempo
ALTER TABLE [NULL_POINTERS].[BI_Dim_Tiempo]
ADD CONSTRAINT PK_BI_Dim_Tiempo PRIMARY KEY (Tiempo_Id);

--Temporada
ALTER TABLE [NULL_POINTERS].[BI_Dim_Temporada]
ADD CONSTRAINT PK_BI_Dim_Temporada PRIMARY KEY (Temporada_Id);

--Rango_Etario_Cliente
ALTER TABLE [NULL_POINTERS].[BI_Dim_Rango_Etario_Cliente]
ADD CONSTRAINT PK_BI_Dim_Rango_Etario_Cliente PRIMARY KEY (Rango_Etario_Cliente_Id);

--Rango_Etario_Agente
ALTER TABLE [NULL_POINTERS].[BI_Dim_Rango_Etario_Agente]
ADD CONSTRAINT PK_BI_Dim_Rango_Etario_Agente PRIMARY KEY (Rango_Etario_Agente_Id);

--Canal_Venta
ALTER TABLE [NULL_POINTERS].[BI_Dim_Canal_Venta]
ADD CONSTRAINT PK_BI_Dim_Canal_Venta PRIMARY KEY (Canal_Venta_Id);

--Tipo_Servicio
ALTER TABLE [NULL_POINTERS].[BI_Dim_Tipo_Servicio]
ADD CONSTRAINT PK_BI_Dim_Tipo_Servicio PRIMARY KEY (Tipo_Servicio_Id);

--Estado_Propuesta
ALTER TABLE [NULL_POINTERS].[BI_Dim_Estado_Propuesta]
ADD CONSTRAINT PK_BI_Dim_Estado_Propuesta PRIMARY KEY (Estado_Propuesta_Id);

--Aspecto
ALTER TABLE [NULL_POINTERS].[BI_Dim_Aspecto]
ADD CONSTRAINT PK_BI_Dim_Aspecto PRIMARY KEY (Aspecto_Id);


--Hechos_Venta
ALTER TABLE [NULL_POINTERS].[BI_Hechos_Venta]
ADD CONSTRAINT PK_BI_Hechos_Venta PRIMARY KEY (Hechos_Venta_Id);

--Hechos_Solicitud
ALTER TABLE [NULL_POINTERS].[BI_Hechos_Solicitud]
ADD CONSTRAINT PK_BI_Hechos_Solicitud PRIMARY KEY (Hechos_Solicitud_Id);

--Hechos_Propuesta
ALTER TABLE [NULL_POINTERS].[BI_Hechos_Propuesta]
ADD CONSTRAINT PK_BI_Hechos_Propuesta PRIMARY KEY (Hechos_Propuesta_Id);

--Hechos_Encuesta
ALTER TABLE [NULL_POINTERS].[BI_Hechos_Encuesta]
ADD CONSTRAINT PK_BI_Hechos_Encuesta PRIMARY KEY (Hechos_Encuesta_Id);


-------------------- Creación de Foreign Keys (FK) ---------------------------
--Hechos_Venta
ALTER TABLE [NULL_POINTERS].[BI_Hechos_Venta]
ADD CONSTRAINT FK_BI_Hechos_Venta_Dim_Tiempo 
FOREIGN KEY (Tiempo_Id) REFERENCES [NULL_POINTERS].[BI_Dim_Tiempo](Tiempo_Id);

ALTER TABLE [NULL_POINTERS].[BI_Hechos_Venta]
ADD CONSTRAINT FK_BI_Hechos_Venta_Dim_Rango_Etario_Cliente
FOREIGN KEY (Rango_Etario_Cliente_Id) REFERENCES [NULL_POINTERS].[BI_Dim_Rango_Etario_Cliente](Rango_Etario_Cliente_Id);

ALTER TABLE [NULL_POINTERS].[BI_Hechos_Venta]
ADD CONSTRAINT FK_BI_Hechos_Venta_Dim_Canal_Venta 
FOREIGN KEY (Canal_Venta_Id) REFERENCES [NULL_POINTERS].[BI_Dim_Canal_Venta](Canal_Venta_Id);

ALTER TABLE [NULL_POINTERS].[BI_Hechos_Venta]
ADD CONSTRAINT FK_BI_Hechos_Venta_Dim_Tipo_Servicio 
FOREIGN KEY (Tipo_Servicio_Id) REFERENCES [NULL_POINTERS].[BI_Dim_Tipo_Servicio](Tipo_Servicio_Id);


--Hechos_Solicitud
ALTER TABLE [NULL_POINTERS].[BI_Hechos_Solicitud]
ADD CONSTRAINT FK_BI_Hechos_Solicitud_Rango_Etario_Cliente 
FOREIGN KEY (Rango_Etario_Cliente_Id) REFERENCES [NULL_POINTERS].[BI_Dim_Rango_Etario_Cliente](Rango_Etario_Cliente_Id);

ALTER TABLE [NULL_POINTERS].[BI_Hechos_Solicitud]
ADD CONSTRAINT FK_BI_Hechos_Solicitud_Tiempo_Solicitud 
FOREIGN KEY (Tiempo_Solicitud_Id) REFERENCES [NULL_POINTERS].[BI_Dim_Tiempo](Tiempo_Id);

ALTER TABLE [NULL_POINTERS].[BI_Hechos_Solicitud]
ADD CONSTRAINT FK_BI_Hechos_Solicitud_Tiempo_Inicio_Tentativo 
FOREIGN KEY (Tiempo_Inicio_Tentativo_Id) REFERENCES [NULL_POINTERS].[BI_Dim_Tiempo](Tiempo_Id);

ALTER TABLE [NULL_POINTERS].[BI_Hechos_Solicitud]
ADD CONSTRAINT FK_BI_Hechos_Solicitud_Tiempo_Fin_Tentativo
FOREIGN KEY (Tiempo_Fin_Tentativo_Id) REFERENCES [NULL_POINTERS].[BI_Dim_Tiempo](Tiempo_Id);

ALTER TABLE [NULL_POINTERS].[BI_Hechos_Solicitud]
ADD CONSTRAINT FK_BI_Hechos_Solicitud_Temporada 
FOREIGN KEY (Temporada_Id) REFERENCES [NULL_POINTERS].[BI_Dim_Temporada](Temporada_Id);


--Hechos_Propuesta
ALTER TABLE [NULL_POINTERS].[BI_Hechos_Propuesta]
ADD CONSTRAINT FK_BI_Hechos_Propuesta_Rango_Etario_Agente 
FOREIGN KEY (Rango_Etario_Agente_Id) REFERENCES [NULL_POINTERS].[BI_Dim_Rango_Etario_Agente](Rango_Etario_Agente_Id);

ALTER TABLE [NULL_POINTERS].[BI_Hechos_Propuesta]
ADD CONSTRAINT FK_BI_Hechos_Propuesta_Tiempo_Emision
FOREIGN KEY (Tiempo_Emision_Id) REFERENCES [NULL_POINTERS].[BI_Dim_Tiempo](Tiempo_Id);

ALTER TABLE [NULL_POINTERS].[BI_Hechos_Propuesta]
ADD CONSTRAINT FK_BI_Hechos_Propuesta_Tiempo_Vigencia
FOREIGN KEY (Tiempo_Vigencia_Hasta_Id) REFERENCES [NULL_POINTERS].[BI_Dim_Tiempo](Tiempo_Id);

ALTER TABLE [NULL_POINTERS].[BI_Hechos_Propuesta]
ADD CONSTRAINT FK_BI_Hechos_Propuesta_Tiempo_Desde
FOREIGN KEY (Tiempo_Desde_Id) REFERENCES [NULL_POINTERS].[BI_Dim_Tiempo](Tiempo_Id);

ALTER TABLE [NULL_POINTERS].[BI_Hechos_Propuesta]
ADD CONSTRAINT FK_BI_Hechos_Propuesta_Tiempo_Hasta
FOREIGN KEY (Tiempo_Hasta_Id) REFERENCES [NULL_POINTERS].[BI_Dim_Tiempo](Tiempo_Id);

ALTER TABLE [NULL_POINTERS].[BI_Hechos_Propuesta]
ADD CONSTRAINT FK_BI_Hechos_Propuesta_Estado_Propuesta
FOREIGN KEY (Estado_Propuesta_Id) REFERENCES [NULL_POINTERS].[BI_Dim_Estado_Propuesta](Estado_Propuesta_Id);

--Hechos_Encuesta
ALTER TABLE [NULL_POINTERS].[BI_Hechos_Encuesta]
ADD CONSTRAINT FK_BI_Hechos_Encuesta_Rango_Etario_Agente
FOREIGN KEY (Rango_Etario_Agente_Id) REFERENCES [NULL_POINTERS].[BI_Dim_Rango_Etario_Agente](Rango_Etario_Agente_Id);

ALTER TABLE [NULL_POINTERS].[BI_Hechos_Encuesta]
ADD CONSTRAINT FK_BI_Hechos_Encuesta_Tiempo
FOREIGN KEY (Tiempo_Id) REFERENCES [NULL_POINTERS].[BI_Dim_Tiempo](Tiempo_Id);

ALTER TABLE [NULL_POINTERS].[BI_Hechos_Encuesta]
ADD CONSTRAINT FK_BI_Hechos_Encuesta_Aspecto
FOREIGN KEY (Aspecto_Id) REFERENCES [NULL_POINTERS].[BI_Dim_Aspecto](Aspecto_Id);

------------------
PRINT 'Tablas y constraints creados con éxito.'

COMMIT TRANSACTION;
------------------