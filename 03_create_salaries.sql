-- =====================================================
-- Q3: Create the Salaries table and insert data
-- =====================================================

-- This table stores salary history so an employee can have more than one row
-- e.g. Employee 1 has two rows - a salary from 2013 and an updated one from 2015
-- Because of this we can't use just EmployeeID as the primary key as it won't be unique
-- Using both EmployeeID and EffectiveDate together makes each row unique
-- DECIMAL(10,2) is used for Salary to avoid rounding issues with money values

CREATE TABLE dbo.Salaries (
    EmployeeID    INT             NOT NULL,
    Salary        DECIMAL(10, 2)  NOT NULL,
    EffectiveDate DATE            NOT NULL,

    -- Both columns together make the primary key as one employee can have multiple salaries
    CONSTRAINT PK_Salaries
        PRIMARY KEY (EmployeeID, EffectiveDate),

    -- Links back to Employees so you can't add a salary for a non-existent employee
    CONSTRAINT FK_Salaries_Employees
        FOREIGN KEY (EmployeeID)
        REFERENCES dbo.Employees(EmployeeID)
);
GO

-- Note: Employee 7 (Ted McCall) has no salary row - handled in Q4
INSERT INTO dbo.Salaries (EmployeeID, Salary, EffectiveDate)
VALUES
    (1, 40000.00, '2013-01-01'),
    (1, 41000.00, '2015-01-01'),
    (2, 50000.00, '2014-01-02'),
    (3, 35000.00, '2015-01-03'),
    (4, 45000.00, '2018-12-05'),
    (5, 42000.00, '2019-11-06'),
    (6, 38000.00, '2017-07-07');
GO

-- Check the data
SELECT * FROM dbo.Salaries ORDER BY EmployeeID, EffectiveDate;
GO
