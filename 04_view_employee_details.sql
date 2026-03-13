-- =====================================================
-- Q4: View to show all employees with department and current salary
-- =====================================================

-- I've used a VIEW here because the question asks to hide the complexity
-- and let others apply their own filters on top.
-- A VIEW works like a saved query - other people can query it like a table
-- and add their own WHERE or ORDER BY without touching this SQL.

-- Current salary = the most recent salary row per employee (highest EffectiveDate)
-- The subquery finds that latest date for each employee so we only get one row back
-- COALESCE returns 0 if the employee has no salary row (e.g. Ted McCall)
-- LEFT JOIN is used so employees without a department or salary still show up

CREATE OR ALTER VIEW dbo.vw_EmployeeCurrentSalary
AS
    SELECT
        e.EmployeeID,
        e.FirstName,
        e.LastName,
        ISNULL(d.DepartmentName, 'Unassigned')           AS DepartmentName,
        -- Format as £ for display, fall back to 0 if no salary assigned
        '£' + CAST(COALESCE(s.Salary, 0.00) AS VARCHAR)  AS CurrentSalaryGBP,
        -- Keep a numeric version so callers can filter or sort by salary value
        COALESCE(s.Salary, 0.00)                          AS CurrentSalaryNumeric,
        s.EffectiveDate                                   AS SalaryEffectiveDate

    FROM dbo.Employees e

    LEFT JOIN dbo.Departments d
        ON e.DepartmentID = d.DepartmentID

    -- Only bring back the most recent salary row for each employee
    LEFT JOIN dbo.Salaries s
        ON  s.EmployeeID    = e.EmployeeID
        AND s.EffectiveDate = (
            SELECT MAX(s2.EffectiveDate)
            FROM   dbo.Salaries s2
            WHERE  s2.EmployeeID = e.EmployeeID
        );
GO

-- Test the view - basic usage
SELECT * FROM dbo.vw_EmployeeCurrentSalary;
GO

-- Show that filters can be applied on top
SELECT * FROM dbo.vw_EmployeeCurrentSalary
WHERE DepartmentName = 'Engineering';
GO
