-- =====================================================
-- Q2: Create the Employees table and insert data
-- =====================================================

-- Same auto-increment pattern as Departments for EmployeeID
-- DepartmentID is nullable because Ted McCall has no department assigned
-- The FOREIGN KEY means you can't assign a DepartmentID that doesn't exist
-- in the Departments table - keeps the data consistent

CREATE TABLE dbo.Employees (
    EmployeeID   INT           NOT NULL IDENTITY(1,1),
    FirstName    NVARCHAR(50)  NOT NULL,
    LastName     NVARCHAR(50)  NOT NULL,
    DepartmentID INT           NULL,

    CONSTRAINT PK_Employees
        PRIMARY KEY (EmployeeID),

    CONSTRAINT FK_Employees_Departments
        FOREIGN KEY (DepartmentID)
        REFERENCES dbo.Departments(DepartmentID)
);
GO

-- The task asks us to insert specific EmployeeID values but the column
-- is set to auto-generate them. IDENTITY_INSERT lets us override that
-- temporarily so we can supply our own values.
-- It must be turned back OFF straight after.

SET IDENTITY_INSERT dbo.Employees ON;
GO

INSERT INTO dbo.Employees (EmployeeID, FirstName, LastName, DepartmentID)
VALUES
    (1, 'John',    'Doe',      1),
    (2, 'Jane',    'Smith',    2),
    (3, 'Mark',    'Johnson',  3),
    (4, 'Emily',   'Brown',    2),
    (5, 'Michael', 'Clark',    1),
    (6, 'Susan',   'Lee',      3),
    (7, 'Ted',     'McCall',   NULL); -- No department for Ted
GO

SET IDENTITY_INSERT dbo.Employees OFF;
GO

-- Check the data with department names joined in
SELECT e.EmployeeID, e.FirstName, e.LastName, d.DepartmentName
FROM   dbo.Employees e
LEFT JOIN dbo.Departments d ON e.DepartmentID = d.DepartmentID;
GO
