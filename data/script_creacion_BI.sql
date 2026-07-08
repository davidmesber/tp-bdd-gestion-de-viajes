BEGIN TRANSACTION;

USE [GD1C2026]
GO

-------------------- Creación de tablas ---------------------------

---------TABLAS DE DIMENSIONES-----------

--Tiempo
CREATE TABLE [NULL_POINTERS].[BI_Dim_Tiempo]
(
    Tiempo_Id BIGINT IDENTITY(1,1) NOT NULL,
    Año INT,
    Cuatrimestre INT,
    Mes INT
) ON [PRIMARY];
GO

--Temporada
CREATE TABLE [NULL_POINTERS].[BI_Dim_Temporada]
(
    Temporada_Id BIGINT IDENTITY(1,1) NOT NULL,
    Temporada_Detalle NVARCHAR(50)
) ON [PRIMARY];
GO

--Rango_Etario_Cliente
CREATE TABLE [NULL_POINTERS].[BI_Dim_Rango_Etario_Cliente]
(
    Rango_Etario_Cliente_Id BIGINT IDENTITY(1,1) NOT NULL,
    Rango_Detalle NVARCHAR(50)
) ON [PRIMARY];
GO

--Rango_Etario_Agente
CREATE TABLE [NULL_POINTERS].[BI_Dim_Rango_Etario_Agente]
(
    Rango_Etario_Agente_Id BIGINT IDENTITY(1,1) NOT NULL,
    Rango_Detalle NVARCHAR(50)
) ON [PRIMARY];
GO

--Canal_Venta
CREATE TABLE [NULL_POINTERS].[BI_Dim_Canal_Venta]
(
    Canal_Venta_Id BIGINT IDENTITY(1,1) NOT NULL,
    Canal_Venta_Detalle NVARCHAR(50)
) ON [PRIMARY];
GO

--Tipo_Servicio
CREATE TABLE [NULL_POINTERS].[BI_Dim_Tipo_Servicio]
(
    Tipo_Servicio_Id BIGINT IDENTITY(1,1) NOT NULL,
    Tipo_Detalle NVARCHAR(50)
) ON [PRIMARY];
GO

--Estado_Propuesta
CREATE TABLE [NULL_POINTERS].[BI_Dim_Estado_Propuesta]
(
    Estado_Propuesta_Id BIGINT IDENTITY(1,1) NOT NULL,
    Estado_Propuesta_Detalle NVARCHAR(50)
) ON [PRIMARY];
GO

--Aspecto
CREATE TABLE [NULL_POINTERS].[BI_Dim_Aspecto]
(
    Aspecto_Id BIGINT IDENTITY(1,1) NOT NULL,
    Aspecto_Detalle NVARCHAR(255)
) ON [PRIMARY];
GO

----------TABLAS DE HECHOS-------------

--Venta
CREATE TABLE [NULL_POINTERS].[BI_Hechos_Venta]
(
    Tiempo_Id BIGINT NOT NULL,
    Rango_Etario_Cliente_Id BIGINT NOT NULL,
    Canal_Venta_Id BIGINT NOT NULL,
    Tipo_Servicio_Id BIGINT NOT NULL,
    Venta_Subtotal DECIMAL(18,2),
    Venta_Descuento DECIMAL(18,2),
    Venta_Importe_Total DECIMAL(18,2)
) ON [PRIMARY];
GO

--Solicitud
CREATE TABLE [NULL_POINTERS].[BI_Hechos_Solicitud]
(
    Rango_Etario_Cliente_Id BIGINT NOT NULL,
    Tiempo_Solicitud_Id BIGINT NOT NULL,
    Tiempo_Inicio_Tentativo_Id BIGINT NOT NULL,
    Tiempo_Fin_Tentativo_Id BIGINT NOT NULL,
    Temporada_Id BIGINT NOT NULL,
    Solicitud_Cant_Pax INT,
    Solicitud_Presupuesto_Estimado DECIMAL(18,2),
    Solicitud_Cant INT,
    Solicitud_Dias_Anticipacion INT
) ON [PRIMARY];
GO

--Propuesta
CREATE TABLE [NULL_POINTERS].[BI_Hechos_Propuesta]
(
    Rango_Etario_Agente_Id BIGINT NOT NULL,
    Tiempo_Emision_Id BIGINT NOT NULL,
    Tiempo_Vigencia_Hasta_Id BIGINT NOT NULL,
    Tiempo_Desde_Id BIGINT NOT NULL,
    Tiempo_Hasta_Id BIGINT NOT NULL,
    Tiempo_Solicitud_Id BIGINT NOT NULL,
    Estado_Propuesta_Id BIGINT NOT NULL,
    Propuesta_Subtotal DECIMAL(18,2),
    Propuesta_Descuento DECIMAL(18,2),
    Propuesta_Importe_Total DECIMAL(18,2),
    Propuesta_Cant INT,
    Propuesta_Tiempo_Respuesta_Dias INT,
    Propuesta_Desvio_Presupuesto DECIMAL(18,2)
) ON [PRIMARY];
GO

--Encuesta
CREATE TABLE [NULL_POINTERS].[BI_Hechos_Encuesta]
(
    Rango_Etario_Agente_Id BIGINT NOT NULL,
    Tiempo_Id BIGINT NOT NULL,
    Aspecto_Id BIGINT NOT NULL,
    Puntaje_Promedio DECIMAL(18,2),
    Cantidad_Encuestas INT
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
ADD CONSTRAINT PK_BI_Hechos_Venta PRIMARY KEY (Tiempo_id, Rango_Etario_Cliente_Id, Canal_Venta_Id, Tipo_Servicio_Id);

--Hechos_Solicitud
ALTER TABLE [NULL_POINTERS].[BI_Hechos_Solicitud]
ADD CONSTRAINT PK_BI_Hechos_Solicitud PRIMARY KEY (Rango_Etario_Cliente_Id, Tiempo_Solicitud_Id, Tiempo_Inicio_Tentativo_Id, Tiempo_Fin_Tentativo_Id, Temporada_Id);

--Hechos_Propuesta
ALTER TABLE [NULL_POINTERS].[BI_Hechos_Propuesta]
ADD CONSTRAINT PK_BI_Hechos_Propuesta PRIMARY KEY (Rango_Etario_Agente_Id, Tiempo_Emision_Id, Tiempo_Vigencia_Hasta_Id, Tiempo_Desde_Id, Tiempo_Hasta_Id, Tiempo_Solicitud_Id, Estado_Propuesta_Id);

--Hechos_Encuesta
ALTER TABLE [NULL_POINTERS].[BI_Hechos_Encuesta]
ADD CONSTRAINT PK_BI_Hechos_Encuesta PRIMARY KEY (Rango_Etario_Agente_Id, Tiempo_Id, Aspecto_Id);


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
ADD CONSTRAINT FK_BI_Hechos_Propuesta_Tiempo_Solicitud
FOREIGN KEY (Tiempo_Solicitud_Id) REFERENCES [NULL_POINTERS].[BI_Dim_Tiempo](Tiempo_Id);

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

-------------------- Migración de Tablas ---------------------------

----------DIMENSIONES-------------

--Tiempo
GO
CREATE OR ALTER PROCEDURE [NULL_POINTERS].BI_Migrar_Dim_Tiempo
AS
BEGIN
    INSERT INTO [NULL_POINTERS].[BI_Dim_Tiempo]
    (
        Año,
        Cuatrimestre,
        Mes
    )

    --VUELO
    --Fecha Salida
        SELECT
            YEAR(Vuelo_Fecha_Salida),
            CEILING(MONTH(Vuelo_Fecha_Salida)/4.0),
            MONTH(Vuelo_Fecha_Salida)
        FROM [NULL_POINTERS].[Vuelo]
        WHERE Vuelo_Fecha_Salida IS NOT NULL

    UNION

        --Fecha de Llegada
        SELECT
            YEAR(Vuelo_Fecha_Llegada),
            CEILING(MONTH(Vuelo_Fecha_Llegada)/4.0),
            MONTH(Vuelo_Fecha_Llegada)
        FROM [NULL_POINTERS].[Vuelo]
        WHERE Vuelo_Fecha_Llegada IS NOT NULL

    UNION


    --SOLICITUD
        --Fecha Solicitud
        SELECT
            YEAR(Solicitud_Fecha_Solicitud),
            CEILING(MONTH(Solicitud_Fecha_Solicitud)/4.0),
            MONTH(Solicitud_Fecha_Solicitud)
        FROM [NULL_POINTERS].[Solicitud]
        WHERE Solicitud_Fecha_Solicitud IS NOT NULL

    UNION

        --Fecha Inicio Tentativa
        SELECT
            YEAR(Solicitud_Fecha_Inicio_Tentativa),
            CEILING(MONTH(Solicitud_Fecha_Inicio_Tentativa)/4.0),
            MONTH(Solicitud_Fecha_Inicio_Tentativa)
        FROM [NULL_POINTERS].[Solicitud]
        WHERE Solicitud_Fecha_Inicio_Tentativa IS NOT NULL

    UNION

        --Fecha Fin Tentativa
        SELECT
            YEAR(Solicitud_Fecha_Fin_Tentativa),
            CEILING(MONTH(Solicitud_Fecha_Fin_Tentativa)/4.0),
            MONTH(Solicitud_Fecha_Fin_Tentativa)
        FROM [NULL_POINTERS].[Solicitud]
        WHERE Solicitud_Fecha_Fin_Tentativa IS NOT NULL

    UNION

    --PROPUESTA
        --Fecha Emision
        SELECT
            YEAR(Propuesta_Fecha_Emision),
            CEILING(MONTH(Propuesta_Fecha_Emision)/4.0),
            MONTH(Propuesta_Fecha_Emision)
        FROM [NULL_POINTERS].[Propuesta]
        WHERE Propuesta_Fecha_Emision IS NOT NULL

    UNION

        --Fecha Desde
        SELECT
            YEAR(Propuesta_Fecha_Desde),
            CEILING(MONTH(Propuesta_Fecha_Desde)/4.0),
            MONTH(Propuesta_Fecha_Desde)
        FROM [NULL_POINTERS].[Propuesta]
        WHERE Propuesta_Fecha_Desde IS NOT NULL

    UNION

        --Fecha Hasta
        SELECT
            YEAR(Propuesta_Fecha_Hasta),
            CEILING(MONTH(Propuesta_Fecha_Hasta)/4.0),
            MONTH(Propuesta_Fecha_Hasta)
        FROM [NULL_POINTERS].[Propuesta]
        WHERE Propuesta_Fecha_Hasta IS NOT NULL

    UNION

    --DETALLE PROPUESTA HOSPEDAJE
        --Fecha Desde
        SELECT
            YEAR(Detalle_Propuesta_Hospedaje_Fecha_Desde),
            CEILING(MONTH(Detalle_Propuesta_Hospedaje_Fecha_Desde)/4.0),
            MONTH(Detalle_Propuesta_Hospedaje_Fecha_Desde)
        FROM [NULL_POINTERS].[Detalle_Propuesta_Hospedaje]
        WHERE Detalle_Propuesta_Hospedaje_Fecha_Desde IS NOT NULL

    UNION

        --Fecha Hasta
        SELECT
            YEAR(Detalle_Propuesta_Hospedaje_Fecha_Hasta),
            CEILING(MONTH(Detalle_Propuesta_Hospedaje_Fecha_Hasta)/4.0),
            MONTH(Detalle_Propuesta_Hospedaje_Fecha_Hasta)
        FROM [NULL_POINTERS].[Detalle_Propuesta_Hospedaje]
        WHERE Detalle_Propuesta_Hospedaje_Fecha_Hasta IS NOT NULL

    UNION

    --VENTA
        SELECT
            YEAR(Venta_Fecha_Venta),
            CEILING(MONTH(Venta_Fecha_Venta)/4.0),
            MONTH(Venta_Fecha_Venta)
        FROM [NULL_POINTERS].[Venta]
        WHERE Venta_Fecha_Venta IS NOT NULL

    UNION

    --DETALLE VENTA HOSPEDAJE
        --Fecha Desde
        SELECT
            YEAR(Detalle_Venta_Hospedaje_Fecha_Desde),
            CEILING(MONTH(Detalle_Venta_Hospedaje_Fecha_Desde)/4.0),
            MONTH(Detalle_Venta_Hospedaje_Fecha_Desde)
        FROM [NULL_POINTERS].[Detalle_Venta_Hospedaje]
        WHERE Detalle_Venta_Hospedaje_Fecha_Desde IS NOT NULL

    UNION

        --Fecha Hasta
        SELECT
            YEAR(Detalle_Venta_Hospedaje_Fecha_Hasta),
            CEILING(MONTH(Detalle_Venta_Hospedaje_Fecha_Hasta)/4.0),
            MONTH(Detalle_Venta_Hospedaje_Fecha_Hasta)
        FROM [NULL_POINTERS].[Detalle_Venta_Hospedaje]
        WHERE Detalle_Venta_Hospedaje_Fecha_Hasta IS NOT NULL

    UNION

    --DETALLE VENTA EXCURSION
        SELECT
            YEAR(Detalle_Venta_Excursion_Fecha_Reserva),
            CEILING(MONTH(Detalle_Venta_Excursion_Fecha_Reserva)/4.0),
            MONTH(Detalle_Venta_Excursion_Fecha_Reserva)
        FROM [NULL_POINTERS].[Detalle_Venta_Excursion]
        WHERE Detalle_Venta_Excursion_Fecha_Reserva IS NOT NULL

    UNION

    --ENCUESTA
        SELECT
            YEAR(Encuesta_Fecha_Encuesta),
            CEILING(MONTH(Encuesta_Fecha_Encuesta)/4.0),
            MONTH(Encuesta_Fecha_Encuesta)
        FROM [NULL_POINTERS].[Encuesta]
        WHERE Encuesta_Fecha_Encuesta IS NOT NULL

END
GO

--Temporada
GO
CREATE OR ALTER PROCEDURE [NULL_POINTERS].BI_Migrar_Dim_Temporada
AS
BEGIN
    INSERT INTO [NULL_POINTERS].[BI_Dim_Temporada]
    (
        Temporada_Detalle
    )
    VALUES
        ('Verano'),
        ('Otoño'),
        ('Invierno'),
        ('Primavera')
END
GO

--Rango_Etario_Cliente
GO
CREATE OR ALTER PROCEDURE [NULL_POINTERS].BI_Migrar_Dim_Rango_Etario_Cliente
AS
BEGIN
    INSERT INTO [NULL_POINTERS].[BI_Dim_Rango_Etario_Cliente]
    (
        Rango_Detalle
    )
    VALUES
        ('Menores de 25 años inclusive'),
        ('Entre 25 y 35 años inclusive'),
        ('Entre 35 y 50 años inclusive'),
        ('Mayores de 50 años')
END
GO

--Rango_Etario_Agente
GO
CREATE OR ALTER PROCEDURE [NULL_POINTERS].BI_Migrar_Dim_Rango_Etario_Agente
AS
BEGIN
    INSERT INTO [NULL_POINTERS].[BI_Dim_Rango_Etario_Agente]
    (
        Rango_Detalle
    )
    VALUES
        ('Entre 25 y 35 años'),
        ('Entre 35 y 50 años'),
        ('Mayores de 50 años')
END
GO

--Canal_Venta
CREATE OR ALTER PROCEDURE [NULL_POINTERS].BI_Migrar_Dim_Canal_Venta
AS
BEGIN
    INSERT INTO [NULL_POINTERS].[BI_Dim_Canal_Venta]
    (
        Canal_Venta_Detalle
    )
    SELECT DISTINCT
        Canal_Venta_Descripcion
    FROM [NULL_POINTERS].[Canal_Venta]
    WHERE Canal_Venta_Descripcion IS NOT NULL;
END
GO

--Tipo_Servicio
CREATE OR ALTER PROCEDURE [NULL_POINTERS].[BI_Migrar_Dim_Tipo_Servicio]
AS
BEGIN
    INSERT INTO [NULL_POINTERS].[BI_Dim_Tipo_Servicio]
    (
        Tipo_Detalle
    )
    VALUES
        ('Venta Directa'),
        ('Propuesta a Medida')
END
GO

--Estado_Propuesta
GO
CREATE OR ALTER PROCEDURE [NULL_POINTERS].BI_Migrar_Dim_Estado_Propuesta
AS
BEGIN
    INSERT INTO [NULL_POINTERS].[BI_Dim_Estado_Propuesta]
    (
        Estado_Propuesta_Detalle
    )
    SELECT DISTINCT
        Estado_Propuesta_Descripcion
    FROM [NULL_POINTERS].[Estado_Propuesta]
    WHERE Estado_Propuesta_Descripcion IS NOT NULL
END
GO

--Aspecto
GO
CREATE OR ALTER PROCEDURE [NULL_POINTERS].BI_Migrar_Dim_Aspecto
AS
BEGIN
    INSERT INTO [NULL_POINTERS].[BI_Dim_Aspecto]
    (
        Aspecto_Detalle
    )
    SELECT DISTINCT
        Aspecto_Aspecto
    FROM [NULL_POINTERS].[Aspecto]
    WHERE Aspecto_Aspecto IS NOT NULL
END
GO

----------HECHOS-------------
-- Tabla de Hechos de VENTA
CREATE OR ALTER PROCEDURE [NULL_POINTERS].[BI_Migrar_Hechos_Venta]
AS
BEGIN

    INSERT INTO [NULL_POINTERS].[BI_Hechos_Venta]
    (
        Tiempo_Id,
        Rango_Etario_Cliente_Id,
        Canal_Venta_Id,
        Tipo_Servicio_Id,
        Venta_Subtotal,
        Venta_Descuento,
        Venta_Importe_Total
    )

    SELECT
        Tiempo.Tiempo_Id,
        Rango.Rango_Etario_Cliente_Id,
        Canal.Canal_Venta_Id,
        Tipo.Tipo_Servicio_Id,
        SUM(V.Venta_Subtotal),
        SUM(ISNULL(V.Venta_Descuento,0)),
        SUM(V.Venta_Importe_Total)

    FROM [NULL_POINTERS].[Venta] V

        JOIN [NULL_POINTERS].[Cliente] C
        ON C.Cliente_Id = V.Cliente_Id

        JOIN [NULL_POINTERS].[Canal_Venta] CV
        ON CV.Canal_Venta_Id = V.Canal_Venta_Id

        LEFT JOIN [NULL_POINTERS].[Venta_Propuesta] VP
        ON VP.Venta_Nro_Venta = V.Venta_Nro_Venta

        LEFT JOIN [NULL_POINTERS].[BI_Dim_Tiempo] Tiempo
        ON Tiempo.Año = YEAR(V.Venta_Fecha_Venta)
            AND Tiempo.Mes = MONTH(V.Venta_Fecha_Venta)

        LEFT JOIN [NULL_POINTERS].[BI_Dim_Rango_Etario_Cliente] Rango
        ON Rango.Rango_Detalle =
            (
                CASE

                    WHEN DATEDIFF(YEAR,C.Cliente_Fecha_Nac,GETDATE()) <= 25
                        THEN 'Menores de 25 años inclusive'

                    WHEN DATEDIFF(YEAR,C.Cliente_Fecha_Nac,GETDATE()) BETWEEN 26 AND 35
                        THEN 'Entre 25 y 35 años inclusive'

                    WHEN DATEDIFF(YEAR,C.Cliente_Fecha_Nac,GETDATE()) BETWEEN 36 AND 50
                        THEN 'Entre 35 y 50 años inclusive'

                    ELSE 'Mayores de 50 años'

                END
            )

        LEFT JOIN [NULL_POINTERS].[BI_Dim_Canal_Venta] Canal
        ON Canal.Canal_Venta_Detalle = CV.Canal_Venta_Descripcion

        LEFT JOIN [NULL_POINTERS].[BI_Dim_Tipo_Servicio] Tipo
        ON Tipo.Tipo_Detalle =
            (
                CASE

                    WHEN VP.Propuesta_Nro_Propuesta IS NULL
                        THEN 'Venta Directa'

                    ELSE 'Propuesta a Medida'

                END
            )

    GROUP BY
        Tiempo.Tiempo_Id,
        Rango.Rango_Etario_Cliente_Id,
        Canal.Canal_Venta_Id,
        Tipo.Tipo_Servicio_Id

END
GO

-- Tabla de Hechos de SOLICITUD
GO
CREATE OR ALTER PROCEDURE [NULL_POINTERS].[BI_Migrar_Hechos_Solicitud]
AS
BEGIN
    INSERT INTO [NULL_POINTERS].[BI_Hechos_Solicitud]
    (
        Rango_Etario_Cliente_Id,
        Tiempo_Solicitud_Id,
        Tiempo_Inicio_Tentativo_Id,
        Tiempo_Fin_Tentativo_Id,
        Temporada_Id,
        Solicitud_Cant_Pax,
        Solicitud_Presupuesto_Estimado,
        Solicitud_Cant,
        Solicitud_Dias_Anticipacion
    )

    SELECT
        DimRango.Rango_Etario_Cliente_Id,
        TSol.Tiempo_Id,
        TIni.Tiempo_Id,
        TFin.Tiempo_Id,
        DimTemp.Temporada_Id,
        SUM(S.Solicitud_Cant_Pax),
        SUM(S.Solicitud_Presupuesto_Estimado),
        COUNT(S.Solicitud_Nro_Solicitud),
        SUM(DATEDIFF(DAY, S.Solicitud_Fecha_Solicitud, S.Solicitud_Fecha_Inicio_Tentativa))
    --Dias de Anticipacion
    FROM [NULL_POINTERS].[Solicitud] S
        --JOIN a CLIENTE para obtener el ID de su RANGO ETARIO
        JOIN [NULL_POINTERS].[Cliente] C ON S.Cliente_Id = C.Cliente_Id
        LEFT JOIN [NULL_POINTERS].[BI_Dim_Rango_Etario_Cliente] DimRango
        ON DimRango.Rango_Detalle = (
                CASE
                    WHEN DATEDIFF(YEAR, C.Cliente_Fecha_Nac, GETDATE()) <= 25 THEN 'Menores de 25 años inclusive'
                    WHEN DATEDIFF(YEAR, C.Cliente_Fecha_Nac, GETDATE()) BETWEEN 26 AND 35 THEN 'Entre 25 y 35 años inclusive'
                    WHEN DATEDIFF(YEAR, C.Cliente_Fecha_Nac, GETDATE()) BETWEEN 36 AND 50 THEN 'Entre 35 y 50 años inclusive'
                    ELSE 'Mayores de 50 años'
                END
            )
        --JOIN's a DIMENSION TIEMPO
        LEFT JOIN [NULL_POINTERS].[BI_Dim_Tiempo] TSol
        ON TSol.Año = YEAR(S.Solicitud_Fecha_Solicitud)
            AND TSol.Mes = MONTH(S.Solicitud_Fecha_Solicitud)

        LEFT JOIN [NULL_POINTERS].[BI_Dim_Tiempo] TIni
        ON TIni.Año = YEAR(S.Solicitud_Fecha_Inicio_Tentativa)
            AND TIni.Mes = MONTH(S.Solicitud_Fecha_Inicio_Tentativa)

        LEFT JOIN [NULL_POINTERS].[BI_Dim_Tiempo] TFin
        ON TFin.Año = YEAR(S.Solicitud_Fecha_Fin_Tentativa)
            AND TFin.Mes = MONTH(S.Solicitud_Fecha_Fin_Tentativa)

        -- JOIN a DIMENSION TEMPORADA
        LEFT JOIN [NULL_POINTERS].[BI_Dim_Temporada] DimTemp
        ON DimTemp.Temporada_Detalle = (
            CASE
                WHEN MONTH(S.Solicitud_Fecha_Inicio_Tentativa) IN (1, 2, 3) THEN 'Verano'
                WHEN MONTH(S.Solicitud_Fecha_Inicio_Tentativa) IN (4, 5, 6) THEN 'Otoño'
                WHEN MONTH(S.Solicitud_Fecha_Inicio_Tentativa) IN (7, 8, 9) THEN 'Invierno'
                WHEN MONTH(S.Solicitud_Fecha_Inicio_Tentativa) IN (10, 11, 12) THEN 'Primavera'
            END
        )

    GROUP BY
        DimRango.Rango_Etario_Cliente_Id,
        TSol.Tiempo_Id,
        TIni.Tiempo_Id,
        TFin.Tiempo_Id,
        DimTemp.Temporada_Id
END
GO

-- Tabla de Hechos de PROPUESTA
GO
CREATE OR ALTER PROCEDURE [NULL_POINTERS].[BI_Migrar_Hechos_Propuesta]
AS
BEGIN
    INSERT INTO [NULL_POINTERS].[BI_Hechos_Propuesta]
    (
        Rango_Etario_Agente_Id,
        Tiempo_Emision_Id,
        Tiempo_Vigencia_Hasta_Id,
        Tiempo_Desde_Id,
        Tiempo_Hasta_Id,
        Tiempo_Solicitud_Id,
        Estado_Propuesta_Id,
        Propuesta_Subtotal,
        Propuesta_Descuento,
        Propuesta_Importe_Total,
        Propuesta_Cant,
        Propuesta_Tiempo_Respuesta_Dias,
        Propuesta_Desvio_Presupuesto
    )

    SELECT
        DimRango.Rango_Etario_Agente_Id,
        TEmi.Tiempo_Id,
        TVig.Tiempo_Id,
        TDes.Tiempo_Id,
        THas.Tiempo_Id,
        TSol.Tiempo_Id,
        DimEst.Estado_Propuesta_Id,
        SUM(P.Propuesta_Subtotal),
        SUM(P.Propuesta_Descuento),
        SUM(P.Propuesta_Importe_Total),
        COUNT(P.Propuesta_Nro_Propuesta),
        SUM(DATEDIFF(DAY, S.Solicitud_Fecha_Solicitud, P.Propuesta_Fecha_Emision)), --Días de respuesta (Fecha Emisión Propuesta - Fecha Solicitud)
        SUM(P.Propuesta_Importe_Total - S.Solicitud_Presupuesto_Estimado)
    --Desvío de Presupuesto (Importe Final - Presupuesto Estimado)
    FROM [NULL_POINTERS].[Propuesta] P
        JOIN [NULL_POINTERS].[Solicitud] S ON P.Solicitud_Nro_Solicitud = S.Solicitud_Nro_Solicitud
        JOIN [NULL_POINTERS].[Estado_Propuesta] EP ON P.Estado_Propuesta_Id = EP.Estado_Propuesta_Id
        JOIN [NULL_POINTERS].[Agente] A ON P.Agente_Legajo = A.Agente_Legajo

        --JOIN a AGENTE para obtener el ID de su RANGO ETARIO
        LEFT JOIN [NULL_POINTERS].[BI_Dim_Rango_Etario_Agente] DimRango
        ON DimRango.Rango_Detalle = CASE
            WHEN DATEDIFF(YEAR, A.Agente_Fecha_Nac, GETDATE()) BETWEEN 25 AND 35 THEN 'Entre 25 y 35 años'
            WHEN DATEDIFF(YEAR, A.Agente_Fecha_Nac, GETDATE()) BETWEEN 36 AND 50 THEN 'Entre 35 y 50 años'
            ELSE 'Mayores de 50 años'
        END

        --JOIN a ESTADO_PROPUESTA
        LEFT JOIN [NULL_POINTERS].[BI_Dim_Estado_Propuesta] DimEst
        ON DimEst.Estado_Propuesta_Detalle = EP.Estado_Propuesta_Descripcion

        -- JOIN's a TIEMPO
        LEFT JOIN [NULL_POINTERS].[BI_Dim_Tiempo] TEmi
        ON TEmi.Año = YEAR(P.Propuesta_Fecha_Emision)
            AND TEmi.Mes = MONTH(P.Propuesta_Fecha_Emision)

        LEFT JOIN [NULL_POINTERS].[BI_Dim_Tiempo] TVig
        ON TVig.Año = YEAR(P.Propuesta_Vigencia_Hasta)
            AND TVig.Mes = MONTH(P.Propuesta_Vigencia_Hasta)

        LEFT JOIN [NULL_POINTERS].[BI_Dim_Tiempo] TDes
        ON TDes.Año = YEAR(P.Propuesta_Fecha_Desde)
            AND TDes.Mes = MONTH(P.Propuesta_Fecha_Desde)

        LEFT JOIN [NULL_POINTERS].[BI_Dim_Tiempo] THas
        ON THas.Año = YEAR(P.Propuesta_Fecha_Hasta)
            AND THas.Mes = MONTH(P.Propuesta_Fecha_Hasta)

        LEFT JOIN [NULL_POINTERS].[BI_Dim_Tiempo] TSol
        ON TSol.Año = YEAR(S.Solicitud_Fecha_Solicitud)
            AND TSol.Mes = MONTH(S.Solicitud_Fecha_Solicitud)

    GROUP BY
        DimRango.Rango_Etario_Agente_Id,
        TEmi.Tiempo_Id,
        TVig.Tiempo_Id,
        TDes.Tiempo_Id,
        THas.Tiempo_Id,
        TSol.Tiempo_Id,
        DimEst.Estado_Propuesta_Id
END
GO

-- Tabla de Hechos de ENCUESTA
CREATE OR ALTER PROCEDURE [NULL_POINTERS].[BI_Migrar_Hechos_Encuesta]
AS
BEGIN
    INSERT INTO [NULL_POINTERS].[BI_Hechos_Encuesta]
    (
        Rango_Etario_Agente_Id,
        Tiempo_Id,
        Aspecto_Id,
        Puntaje_Promedio,
        Cantidad_Encuestas
    )

    SELECT
        DimRango.Rango_Etario_Agente_Id,
        T.Tiempo_Id,
        DimAsp.Aspecto_Id,
        CAST(AVG(CAST(DE.Detalle_Encuesta_Puntaje AS DECIMAL(18,2))) AS DECIMAL(18,2)),
        COUNT(*)
    FROM [NULL_POINTERS].[Detalle_Encuesta] DE
        JOIN [NULL_POINTERS].[Encuesta] E ON DE.Encuesta_Codigo_Encuesta = E.Encuesta_Codigo_Encuesta
        
        JOIN [NULL_POINTERS].[Agente] A ON E.Agente_Legajo = A.Agente_Legajo 
        
        JOIN [NULL_POINTERS].[Aspecto] Asp ON DE.Aspecto_Id = Asp.Aspecto_Id
    
        LEFT JOIN [NULL_POINTERS].[BI_Dim_Rango_Etario_Agente] DimRango
            ON DimRango.Rango_Detalle = CASE
                WHEN DATEDIFF(YEAR, A.Agente_Fecha_Nac, GETDATE()) BETWEEN 25 AND 35 THEN 'Entre 25 y 35 años'
                WHEN DATEDIFF(YEAR, A.Agente_Fecha_Nac, GETDATE()) BETWEEN 36 AND 50 THEN 'Entre 35 y 50 años'
                ELSE 'Mayores de 50 años'
            END

        LEFT JOIN [NULL_POINTERS].[BI_Dim_Tiempo] T
            ON T.Año = YEAR(E.Encuesta_Fecha_Encuesta) 
           AND T.Mes = MONTH(E.Encuesta_Fecha_Encuesta)

        LEFT JOIN [NULL_POINTERS].[BI_Dim_Aspecto] DimAsp
            ON DimAsp.Aspecto_Detalle = Asp.Aspecto_Aspecto

        GROUP BY
            DimRango.Rango_Etario_Agente_Id,
            T.Tiempo_Id,
            DimAsp.Aspecto_Id;
END
GO


-------------------- Creación de Vistas ---------------------------
-- INDICADOR 1: Ticket Promedio
CREATE OR ALTER VIEW [NULL_POINTERS].[v_Ticket_Promedio]
AS
    SELECT
        T.Año,
        T.Mes,
        R.Rango_Detalle,
        C.Canal_Venta_Detalle,
        CAST(SUM(H.Venta_Importe_Total) AS DECIMAL(18,2)) / COUNT(*) AS Ticket_Promedio

    FROM [NULL_POINTERS].[BI_Hechos_Venta] H

        JOIN [NULL_POINTERS].[BI_Dim_Tiempo] T
        ON H.Tiempo_Id = T.Tiempo_Id

        JOIN [NULL_POINTERS].[BI_Dim_Rango_Etario_Cliente] R
        ON H.Rango_Etario_Cliente_Id = R.Rango_Etario_Cliente_Id

        JOIN [NULL_POINTERS].[BI_Dim_Canal_Venta] C
        ON H.Canal_Venta_Id = C.Canal_Venta_Id

    GROUP BY
        T.Año,
        T.Mes,
        R.Rango_Detalle,
        C.Canal_Venta_Detalle;
GO

-- INDICADOR 2: Distribución de Facturación
CREATE OR ALTER VIEW [NULL_POINTERS].[v_Distribucion_Facturacion]
AS
    SELECT
        T.Año,
        T.Cuatrimestre,
        TS.Tipo_Detalle,
        CAST
        (
            SUM(H.Venta_Importe_Total) * 100.0
            /
            SUM(SUM(H.Venta_Importe_Total))
            OVER
            (
                PARTITION BY
                    T.Año,
                    T.Cuatrimestre
            )

            AS DECIMAL(18,2)
        ) AS Porcentaje_Facturacion

    FROM [NULL_POINTERS].[BI_Hechos_Venta] H

        JOIN [NULL_POINTERS].[BI_Dim_Tiempo] T
        ON H.Tiempo_Id = T.Tiempo_Id

        JOIN [NULL_POINTERS].[BI_Dim_Tipo_Servicio] TS
        ON H.Tipo_Servicio_Id = TS.Tipo_Servicio_Id

    GROUP BY
        T.Año,
        T.Cuatrimestre,
        TS.Tipo_Detalle;
GO

-- INDICADOR 3: Ranking de solicitudes por temporadas
CREATE OR ALTER VIEW [NULL_POINTERS].[v_Ranking_Solicitudes_Temporada]
AS
    SELECT
        T.Año,
        DimTemp.Temporada_Detalle AS Temporada,
        DimCli.Rango_Detalle AS Rango_Etario_Cliente,
        SUM(S.Solicitud_Cant) AS Cantidad_Solicitudes
    FROM [NULL_POINTERS].[BI_Hechos_Solicitud] S
        JOIN [NULL_POINTERS].[BI_Dim_Tiempo] T ON S.Tiempo_Solicitud_Id = T.Tiempo_Id
        JOIN [NULL_POINTERS].[BI_Dim_Temporada] DimTemp ON S.Temporada_Id = DimTemp.Temporada_Id
        JOIN [NULL_POINTERS].[BI_Dim_Rango_Etario_Cliente] DimCli ON S.Rango_Etario_Cliente_Id = DimCli.Rango_Etario_Cliente_Id
    GROUP BY 
        T.Año, 
        DimTemp.Temporada_Detalle,
        DimCli.Rango_Detalle
GO

-- INDICADOR 4: Anticipación promedio de solicitudes
CREATE OR ALTER VIEW [NULL_POINTERS].[v_Anticipacion_Promedio_Solicitudes]
AS
    SELECT
        T.Cuatrimestre,
        T.Año,
        DimCli.Rango_Detalle AS Rango_Etario_Cliente,
        CAST(SUM(S.Solicitud_Dias_Anticipacion) AS DECIMAL(18,2)) / SUM(S.Solicitud_Cant) AS Promedio_Dias_Anticipacion
    --Días totales acumulados dividido entre la cantidad de solicitudes del grupo
    FROM [NULL_POINTERS].[BI_Hechos_Solicitud] S
        JOIN [NULL_POINTERS].[BI_Dim_Tiempo] T ON S.Tiempo_Solicitud_Id = T.Tiempo_Id
        JOIN [NULL_POINTERS].[BI_Dim_Rango_Etario_Cliente] DimCli ON S.Rango_Etario_Cliente_Id = DimCli.Rango_Etario_Cliente_Id
    GROUP BY 
        T.Cuatrimestre,
        T.Año,
        DimCli.Rango_Detalle
GO

-- INDICADOR 5: Tasa de aceptación de propuestas
CREATE OR ALTER VIEW [NULL_POINTERS].[v_Tasa_Aceptacion_Propuestas]
AS
    SELECT
        T.Cuatrimestre,
        T.Año,
    (
        CAST(SUM(CASE WHEN DimEst.Estado_Propuesta_Detalle = 'Aceptada' THEN P.Propuesta_Cant ELSE 0 END) AS DECIMAL(18,2)) 
        / SUM(P.Propuesta_Cant)
    ) * 100 AS Tasa_Aceptacion_Porcentaje
    --Sumamos las cantidades de propuestas con estado 'Aceptada' y dividimos por el total
    FROM [NULL_POINTERS].[BI_Hechos_Propuesta] P
        JOIN [NULL_POINTERS].[BI_Dim_Tiempo] T ON P.Tiempo_Emision_Id = T.Tiempo_Id
        JOIN [NULL_POINTERS].[BI_Dim_Estado_Propuesta] DimEst ON P.Estado_Propuesta_Id = DimEst.Estado_Propuesta_Id
    GROUP BY 
        T.Cuatrimestre,
        T.Año
GO

-- INDICADOR 6: Cotización promedio por temporada
CREATE OR ALTER VIEW [NULL_POINTERS].[v_Cotizacion_Promedio_Temporada]
AS
    SELECT
        T.Año,
        DimTemp.Temporada_Detalle AS Temporada,
        SUM(S.Solicitud_Presupuesto_Estimado) / SUM(S.Solicitud_Cant) AS Importe_Cotizacion_Promedio
    FROM [NULL_POINTERS].[BI_Hechos_Solicitud] S
        JOIN [NULL_POINTERS].[BI_Dim_Tiempo] T ON S.Tiempo_Inicio_Tentativo_Id = T.Tiempo_Id
        JOIN [NULL_POINTERS].[BI_Dim_Temporada] DimTemp ON S.Temporada_Id = DimTemp.Temporada_Id
    GROUP BY 
        T.Año, 
        DimTemp.Temporada_Detalle
GO

-- INDICADOR 7: Tiempo promedio de respuesta
CREATE OR ALTER VIEW [NULL_POINTERS].[v_Tiempo_Promedio_Respuesta]
AS
    SELECT
        T.Año,
        T.Mes,
        DimAg.Rango_Detalle AS Rango_Etario_Agente,
        CAST(SUM(P.Propuesta_Tiempo_Respuesta_Dias) AS DECIMAL(18,2)) / SUM(P.Propuesta_Cant) AS Promedio_Dias_Respuesta
    FROM [NULL_POINTERS].[BI_Hechos_Propuesta] P
        JOIN [NULL_POINTERS].[BI_Dim_Tiempo] T ON P.Tiempo_Solicitud_Id = T.Tiempo_Id
        JOIN [NULL_POINTERS].[BI_Dim_Rango_Etario_Agente] DimAg ON P.Rango_Etario_Agente_Id = DimAg.Rango_Etario_Agente_Id
    GROUP BY 
        T.Año, 
        T.Mes, 
        DimAg.Rango_Detalle
GO

-- INDICADOR 8: Desvío de presupuesto
CREATE OR ALTER VIEW [NULL_POINTERS].[v_Desvio_Presupuesto]
AS
    SELECT
        SUM(P.Propuesta_Desvio_Presupuesto) / SUM(P.Propuesta_Cant) AS Desvio_Presupuestario_Promedio
    FROM [NULL_POINTERS].[BI_Hechos_Propuesta] P
GO

-- INDICADOR 9: Ranking de Aspectos mejor y peor valorados
CREATE OR ALTER VIEW [NULL_POINTERS].[v_Ranking_Aspectos] 
AS
    SELECT 
        T.Año,
        T.Cuatrimestre,
        DimAsp.Aspecto_Detalle AS Aspecto,
        CAST(SUM(E.Puntaje_Promedio * E.Cantidad_Encuestas) / SUM(E.Cantidad_Encuestas) AS DECIMAL(18,2)) AS Puntaje_Promedio
    FROM [NULL_POINTERS].[BI_Hechos_Encuesta] E
        JOIN [NULL_POINTERS].[BI_Dim_Tiempo] T ON E.Tiempo_Id = T.Tiempo_Id
        JOIN [NULL_POINTERS].[BI_Dim_Aspecto] DimAsp ON E.Aspecto_Id = DimAsp.Aspecto_Id
    GROUP BY 
        T.Año, 
        T.Cuatrimestre, 
        DimAsp.Aspecto_Detalle;
GO

-- INDICADOR 10: Satisfacción promedio por Agente
CREATE OR ALTER VIEW [NULL_POINTERS].[v_Satisfaccion_Agente] 
AS
    SELECT 
        T.Año,
        T.Mes,
        DimAg.Rango_Detalle AS Rango_Etario_Agente,
        CAST(SUM(E.Puntaje_Promedio * E.Cantidad_Encuestas) / SUM(E.Cantidad_Encuestas) AS DECIMAL(18,2)) AS Satisfaccion_Promedio
    FROM [NULL_POINTERS].[BI_Hechos_Encuesta] E
        JOIN [NULL_POINTERS].[BI_Dim_Tiempo] T ON E.Tiempo_Id = T.Tiempo_Id
        JOIN [NULL_POINTERS].[BI_Dim_Rango_Etario_Agente] DimAg ON E.Rango_Etario_Agente_Id = DimAg.Rango_Etario_Agente_Id
    GROUP BY 
        T.Año, 
        T.Mes, 
        DimAg.Rango_Detalle;
GO


-------------------- Ejecución de Procedures ---------------------------
EXEC [NULL_POINTERS].[BI_Migrar_Dim_Tiempo];
EXEC [NULL_POINTERS].[BI_Migrar_Dim_Temporada];
EXEC [NULL_POINTERS].[BI_Migrar_Dim_Rango_Etario_Cliente];
EXEC [NULL_POINTERS].[BI_Migrar_Dim_Rango_Etario_Agente];
EXEC [NULL_POINTERS].[BI_Migrar_Dim_Canal_Venta];
EXEC [NULL_POINTERS].[BI_Migrar_Dim_Tipo_Servicio];
EXEC [NULL_POINTERS].[BI_Migrar_Dim_Estado_Propuesta];
EXEC [NULL_POINTERS].[BI_Migrar_Dim_Aspecto];
EXEC [NULL_POINTERS].[BI_Migrar_Hechos_Venta];
EXEC [NULL_POINTERS].[BI_Migrar_Hechos_Solicitud];
EXEC [NULL_POINTERS].[BI_Migrar_Hechos_Propuesta];
EXEC [NULL_POINTERS].[BI_Migrar_Hechos_Encuesta];