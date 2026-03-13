-- =====================================================
-- Q1: Create the Departments table and insert data
-- =====================================================

-- IDENTITY(1,1) means the ID will auto-increment starting at 1
-- PRIMARY KEY makes sure each DepartmentID is unique
-- NVARCHAR used for name columns to support special characters

CREATE TABLE dbo.Departments (
    DepartmentID   INT           NOT NULL IDENTITY(1,1),
    DepartmentName NVARCHAR(50)  NOT NULL,

    CONSTRAINT PK_Departments PRIMARY KEY (DepartmentID)
);
GO

-- Inserting the department data
-- We don't supply DepartmentID as it's auto-generated
INSERT INTO dbo.Departments (DepartmentName)
VALUES
    ('Sales'),
    ('Marketing'),
    ('Engineering'),
    ('Finance'),
    ('Operations');
GO

-- Check the data looks right
SELECT * FROM dbo.Departments;
GO
