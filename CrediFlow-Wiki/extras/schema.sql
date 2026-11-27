-- =====================================================================
-- CrediFlow - Script de base de datos (SQL Server)
-- Ejecutar en SSMS con un usuario administrador (por ejemplo, sa).
-- =====================================================================

CREATE DATABASE CrediFlowDB;
GO

USE CrediFlowDB;
GO

-- Usuarios. Password guarda el HASH bcrypt (nunca la contraseña real).
CREATE TABLE Users (
    Id INT IDENTITY(1,1) PRIMARY KEY,
    Name NVARCHAR(100) NOT NULL,
    LastName NVARCHAR(100) NOT NULL,
    Email NVARCHAR(150) NOT NULL UNIQUE,
    Password NVARCHAR(255) NOT NULL,
    Role NVARCHAR(20) NOT NULL DEFAULT 'cliente'   -- 'cliente' | 'admin'
);

-- Préstamos. Status: pending | approved | rejected | mora | paid
CREATE TABLE Loans (
    Id INT IDENTITY(1,1) PRIMARY KEY,
    UserId INT NOT NULL FOREIGN KEY REFERENCES Users(Id),
    Amount DECIMAL(12,2) NOT NULL,
    Installments INT NOT NULL,
    InstallmentValue DECIMAL(12,2) NOT NULL,
    Status NVARCHAR(20) NOT NULL DEFAULT 'pending',
    CreatedAt DATETIME NOT NULL DEFAULT GETDATE()
);

-- Pagos registrados sobre un préstamo.
CREATE TABLE Payments (
    Id INT IDENTITY(1,1) PRIMARY KEY,
    LoanId INT NOT NULL FOREIGN KEY REFERENCES Loans(Id),
    Amount DECIMAL(12,2) NOT NULL,
    PaymentDate DATETIME NOT NULL DEFAULT GETDATE()
);
GO

-- Usuario de SQL Server que usa el backend (cambia la contraseña).
CREATE LOGIN crediflow_app WITH PASSWORD = 'CAMBIA_ESTA_CONTRASENA', CHECK_POLICY = OFF;
GO
CREATE USER crediflow_app FOR LOGIN crediflow_app;
ALTER ROLE db_owner ADD MEMBER crediflow_app;
GO

-- Crear un administrador: primero registra el usuario desde la app o con
-- POST /users, y luego promuévelo (debe volver a iniciar sesión para que
-- su token nuevo incluya el rol admin):
-- UPDATE Users SET Role = 'admin' WHERE Email = 'admin@crediflow.com';
