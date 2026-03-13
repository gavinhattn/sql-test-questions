-- =====================================================
-- Q9: Insert new employee Mary Johnson (Marketing, £47000)
-- =====================================================

-- Insert the new employee, looking up Marketing's ID directly with a subquery
INSERT INTO dbo.Employees (FirstName, LastName, DepartmentID)
VALUES (
    'Mary',
    'Johnson',
    (SELECT DepartmentID FROM dbo.Departments WHERE DepartmentName = 'Marketing')
);

-- Insert the salary using SCOPE_IDENTITY() to get the ID just generated
INSERT INTO dbo.Salaries (EmployeeID, Salary, EffectiveDate)
VALUES (SCOPE_IDENTITY(), 47000.00, GETDATE());

-- Check the new record was inserted correctly
SELECT * FROM dbo.vw_EmployeeCurrentSalary
WHERE FirstName = 'Mary' AND LastName = 'Johnson';