-- Tạo database
CREATE DATABASE SpringSecurityDB;
GO

-- Sử dụng database
USE SpringSecurityDB;
GO

-- Tạo bảng Customer
CREATE TABLE Customer (
    id NVARCHAR(50) PRIMARY KEY,
    name NVARCHAR(100) NOT NULL,
    phoneNumber NVARCHAR(20),
    email NVARCHAR(100)
);
GO

-- Thêm dữ liệu mẫu
INSERT INTO Customer (id, name, phoneNumber, email) VALUES
('001', N'Nguyễn Hữu Trung', '0988621108', 'trunghspk@gmail.com'),
('002', N'Hữu Trung', '0988621449', 'trunghspk@gmail.com');
GO

-- Bật SQL Server Authentication
USE master;
GO

-- Tạo login mới
CREATE LOGIN springuser WITH PASSWORD = '123456';
GO

-- Gán quyền cho database
USE SpringSecurityDB;
GO

CREATE USER springuser FOR LOGIN springuser;
GO

-- Gán quyền đầy đủ
ALTER ROLE db_owner ADD MEMBER springuser;
GO