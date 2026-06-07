USE [master]
GO
/****** Object:  Database [COLEGIO]    Script Date: 09/05/2026 12:21:22 ******/
CREATE DATABASE [COLEGIO]
 CONTAINMENT = NONE
 ON  PRIMARY 
( NAME = N'COLEGIO', FILENAME = N'C:\Program Files\Microsoft SQL Server\MSSQL16.MSSQLSERVER\MSSQL\DATA\COLEGIO.mdf' , SIZE = 8192KB , MAXSIZE = UNLIMITED, FILEGROWTH = 65536KB )
 LOG ON 
( NAME = N'COLEGIO_log', FILENAME = N'C:\Program Files\Microsoft SQL Server\MSSQL16.MSSQLSERVER\MSSQL\DATA\COLEGIO_log.ldf' , SIZE = 8192KB , MAXSIZE = 2048GB , FILEGROWTH = 65536KB )
GO
IF (1 = FULLTEXTSERVICEPROPERTY('IsFullTextInstalled'))
begin
EXEC [COLEGIO].[dbo].[sp_fulltext_database] @action = 'enable'
end
GO
ALTER DATABASE [COLEGIO] SET ANSI_NULL_DEFAULT OFF 
GO
ALTER DATABASE [COLEGIO] SET ANSI_NULLS OFF 
GO
ALTER DATABASE [COLEGIO] SET ANSI_PADDING OFF 
GO
ALTER DATABASE [COLEGIO] SET ANSI_WARNINGS OFF 
GO
ALTER DATABASE [COLEGIO] SET ARITHABORT OFF 
GO
ALTER DATABASE [COLEGIO] SET AUTO_CLOSE OFF 
GO
ALTER DATABASE [COLEGIO] SET AUTO_SHRINK OFF 
GO
ALTER DATABASE [COLEGIO] SET AUTO_UPDATE_STATISTICS ON 
GO
ALTER DATABASE [COLEGIO] SET CURSOR_CLOSE_ON_COMMIT OFF 
GO
ALTER DATABASE [COLEGIO] SET CURSOR_DEFAULT  GLOBAL 
GO
ALTER DATABASE [COLEGIO] SET CONCAT_NULL_YIELDS_NULL OFF 
GO
ALTER DATABASE [COLEGIO] SET NUMERIC_ROUNDABORT OFF 
GO
ALTER DATABASE [COLEGIO] SET QUOTED_IDENTIFIER OFF 
GO
ALTER DATABASE [COLEGIO] SET RECURSIVE_TRIGGERS OFF 
GO
ALTER DATABASE [COLEGIO] SET  DISABLE_BROKER 
GO
ALTER DATABASE [COLEGIO] SET AUTO_UPDATE_STATISTICS_ASYNC OFF 
GO
ALTER DATABASE [COLEGIO] SET DATE_CORRELATION_OPTIMIZATION OFF 
GO
ALTER DATABASE [COLEGIO] SET TRUSTWORTHY OFF 
GO
ALTER DATABASE [COLEGIO] SET ALLOW_SNAPSHOT_ISOLATION OFF 
GO
ALTER DATABASE [COLEGIO] SET PARAMETERIZATION SIMPLE 
GO
ALTER DATABASE [COLEGIO] SET READ_COMMITTED_SNAPSHOT OFF 
GO
ALTER DATABASE [COLEGIO] SET HONOR_BROKER_PRIORITY OFF 
GO
ALTER DATABASE [COLEGIO] SET RECOVERY FULL 
GO
ALTER DATABASE [COLEGIO] SET  MULTI_USER 
GO
ALTER DATABASE [COLEGIO] SET PAGE_VERIFY CHECKSUM  
GO
ALTER DATABASE [COLEGIO] SET DB_CHAINING OFF 
GO
ALTER DATABASE [COLEGIO] SET FILESTREAM( NON_TRANSACTED_ACCESS = OFF ) 
GO
ALTER DATABASE [COLEGIO] SET TARGET_RECOVERY_TIME = 60 SECONDS 
GO
ALTER DATABASE [COLEGIO] SET DELAYED_DURABILITY = DISABLED 
GO
EXEC sys.sp_db_vardecimal_storage_format N'COLEGIO', N'ON'
GO
ALTER DATABASE [COLEGIO] SET QUERY_STORE = ON
GO
ALTER DATABASE [COLEGIO] SET QUERY_STORE (OPERATION_MODE = READ_WRITE, CLEANUP_POLICY = (STALE_QUERY_THRESHOLD_DAYS = 30), DATA_FLUSH_INTERVAL_SECONDS = 900, INTERVAL_LENGTH_MINUTES = 60, MAX_STORAGE_SIZE_MB = 1000, QUERY_CAPTURE_MODE = AUTO, SIZE_BASED_CLEANUP_MODE = AUTO, MAX_PLANS_PER_QUERY = 200, WAIT_STATS_CAPTURE_MODE = ON)
GO
USE [COLEGIO]
GO
/****** Object:  Table [dbo].[Alumno]    Script Date: 09/05/2026 12:21:23 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Alumno](
	[IdAlumno] [int] IDENTITY(1,1) NOT NULL,
	[Nombres] [varchar](50) NULL,
	[Apellidos] [varchar](50) NULL,
	[IdSeccion] [int] NULL,
	[Pension] [decimal](18, 4) NULL,
	[Fecha] [datetime] NULL,
 CONSTRAINT [PK_Alumno] PRIMARY KEY CLUSTERED 
(
	[IdAlumno] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
SET IDENTITY_INSERT [dbo].[Alumno] ON 
GO
INSERT [dbo].[Alumno] ([IdAlumno], [Nombres], [Apellidos], [IdSeccion], [Pension], [Fecha]) VALUES (1, N'Carlos', N'Alcantara', 1, CAST(50.0000 AS Decimal(18, 4)), CAST(N'1980-01-01T00:00:00.000' AS DateTime))
GO
INSERT [dbo].[Alumno] ([IdAlumno], [Nombres], [Apellidos], [IdSeccion], [Pension], [Fecha]) VALUES (2, N'Juan', N'Aramburu', 2, CAST(60.0000 AS Decimal(18, 4)), CAST(N'2001-01-15T00:00:00.000' AS DateTime))
GO
INSERT [dbo].[Alumno] ([IdAlumno], [Nombres], [Apellidos], [IdSeccion], [Pension], [Fecha]) VALUES (4, N'dds', N'ds', 2, CAST(444.0000 AS Decimal(18, 4)), CAST(N'2025-06-28T01:31:55.347' AS DateTime))
GO
INSERT [dbo].[Alumno] ([IdAlumno], [Nombres], [Apellidos], [IdSeccion], [Pension], [Fecha]) VALUES (5, N'sdsd', N'fdfd', 1, CAST(555.0000 AS Decimal(18, 4)), CAST(N'2025-07-04T16:02:45.290' AS DateTime))
GO
INSERT [dbo].[Alumno] ([IdAlumno], [Nombres], [Apellidos], [IdSeccion], [Pension], [Fecha]) VALUES (6, N'sdsd', N'fdfd', 1, CAST(555.0000 AS Decimal(18, 4)), CAST(N'2026-05-04T00:00:00.000' AS DateTime))
GO
SET IDENTITY_INSERT [dbo].[Alumno] OFF
GO
/****** Object:  StoredProcedure [dbo].[USP_AGREGAR_ALUMNO]    Script Date: 09/05/2026 12:21:23 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE PROCEDURE [dbo].[USP_AGREGAR_ALUMNO]
    @Nombres VARCHAR(100),
    @Apellidos VARCHAR(100),
    @IdSeccion INT,
    @Pension DECIMAL(10,2),
    @Fecha DATETIME
AS
BEGIN

        INSERT INTO [dbo].[Alumno] 
        (
            [Nombres],
            [Apellidos],
            [IdSeccion],
            [Pension],
            [Fecha]
        )
        VALUES 
        (
            @Nombres,
            @Apellidos,
            @IdSeccion,
            @Pension,
            @Fecha
        );
        
        -- Retornar el ID del alumno recién insertado
        SELECT SCOPE_IDENTITY() AS IdAlumno;
        

END
GO
/****** Object:  StoredProcedure [dbo].[USP_BUSCAR_ALUMNO]    Script Date: 09/05/2026 12:21:23 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE PROCEDURE [dbo].[USP_BUSCAR_ALUMNO]
    -- Parámetros opcionales: NULL significa "no filtrar por este campo"
    @Nombres    VARCHAR(100) = NULL,
    @Apellidos  VARCHAR(100) = NULL,
    @IdSeccion  INT          = NULL,
    @Pension    DECIMAL(10,2)= NULL,
    @FechaDesde DATETIME     = NULL,
    @FechaHasta DATETIME     = NULL
AS
BEGIN
    SET NOCOUNT ON;

    SELECT
        [IdAlumno],
        [Nombres],
        [Apellidos],
        [IdSeccion],
        [Pension],
        [Fecha]
    FROM [dbo].[Alumno]
    WHERE
        -- Si @Nombres es NULL, no filtra. Si tiene valor, busca coincidencia parcial
        (@Nombres   IS NULL OR [Nombres]   LIKE '%' + @Nombres   + '%') AND
        (@Apellidos IS NULL OR [Apellidos] LIKE '%' + @Apellidos + '%') AND

        -- Si @IdSeccion es NULL, no filtra. Si tiene valor, busca exacto
        (@IdSeccion IS NULL OR [IdSeccion] = @IdSeccion)  AND

        -- Si @Pension es NULL, no filtra. Si tiene valor, busca >= (como tu LINQ)
        (@Pension  IS NULL OR [Pension] >= @Pension) AND

        -- Si ambas fechas son NULL, no filtra rango.
        -- Si solo una viene, filtra por esa dirección
        (@FechaDesde IS NULL OR CAST([Fecha] AS DATE) >= CAST(@FechaDesde AS DATE)) AND
        (@FechaHasta IS NULL OR CAST([Fecha] AS DATE) <= CAST(@FechaHasta AS DATE))

    ORDER BY [IdAlumno];
END
GO
/****** Object:  StoredProcedure [dbo].[USP_CONSULTAR_ALUMNO_POR_ID]    Script Date: 09/05/2026 12:21:23 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE PROCEDURE [dbo].[USP_CONSULTAR_ALUMNO_POR_ID]
    @IdAlumno INT
AS
BEGIN
    SET NOCOUNT ON;
    
    SELECT [IdAlumno],
           [Nombres],
           [Apellidos],
           [IdSeccion],
           [Pension],
           [Fecha]
    FROM [dbo].[Alumno]
    WHERE [IdAlumno] = @IdAlumno;
END
GO
/****** Object:  StoredProcedure [dbo].[USP_ELIMINAR_ALUMNO]    Script Date: 09/05/2026 12:21:23 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE PROCEDURE [dbo].[USP_ELIMINAR_ALUMNO]
    @IdAlumno INT
AS
BEGIN

        DELETE FROM [dbo].[Alumno]
        WHERE [IdAlumno] = @IdAlumno;
        
        -- Retornar el número de filas afectadas
        SELECT @@ROWCOUNT AS FilasAfectadas;
        

END
GO
/****** Object:  StoredProcedure [dbo].[USP_MODIFICAR_ALUMNO]    Script Date: 09/05/2026 12:21:23 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- PROCEDIMIENTO PARA MODIFICAR ALUMNO EXISTENTE
-- =============================================
CREATE PROCEDURE [dbo].[USP_MODIFICAR_ALUMNO]
    @IdAlumno INT,
    @Nombres VARCHAR(100),
    @Apellidos VARCHAR(100),
    @IdSeccion INT,
    @Pension DECIMAL(10,2),
    @Fecha DATETIME
AS
BEGIN

        UPDATE [dbo].[Alumno]
        SET [Nombres] = @Nombres,
            [Apellidos] = @Apellidos,
            [IdSeccion] = @IdSeccion,
            [Pension] = @Pension,
            [Fecha] = @Fecha
        WHERE [IdAlumno] = @IdAlumno;
        
        -- Retornar el número de filas afectadas
        SELECT @@ROWCOUNT AS FilasAfectadas;

END
GO
USE [master]
GO
ALTER DATABASE [COLEGIO] SET  READ_WRITE 
GO
