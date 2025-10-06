-- Tạo database mới
CREATE DATABASE springb3_security6;
GO

-- Sử dụng database
USE springb3_security6;
GO

-- Tạo bảng UserInfo
CREATE TABLE UserInfo (
    id INT PRIMARY KEY IDENTITY(1,1),
    name NVARCHAR(100) NOT NULL,
    email NVARCHAR(100) NOT NULL UNIQUE,
    password NVARCHAR(255) NOT NULL,
    roles NVARCHAR(50) NOT NULL
);
GO


-- Tạo login
USE master;
GO

CREATE LOGIN security_su WITH PASSWORD = '1234567@a$';
GO

-- Gán quyền
USE springb3_security6;
GO

CREATE USER security_su FOR LOGIN security_su;
GO

ALTER ROLE db_owner ADD MEMBER security_su;
GO