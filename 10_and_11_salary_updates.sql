-- =====================================================
-- Q10: Set all Sales employees' current salary to £44000
-- =====================================================

-- We need to join Salaries to Employees to Departments because
-- the Salaries table doesn't hold the department directly
-- The subquery makes sure we only update the most recent salary row
-- not any older historical ones

UPDATE s
SET    s.Salary = 44000.00
FROM   dbo.Salaries    s
JOIN   dbo.Employees   e  ON s.EmployeeID   = e.EmployeeID
JOIN   dbo.Departments d  ON e.DepartmentID = d.DepartmentID
WHERE  d.DepartmentName = 'Sales'
AND    s.EffectiveDate  = (
    SELECT MAX(s2.EffectiveDate)
    FROM   dbo.Salaries s2
    WHERE  s2.EmployeeID = s.EmployeeID
);

-- Check the Sales employees after the update
SELECT * FROM dbo.vw_EmployeeCurrentSalary
WHERE  DepartmentName = 'Sales';
GO


-- =====================================================
-- Q11: Increase all current salaries by 5%
-- =====================================================

-- Multiply by 1.05 to apply the 5% increase
-- CAST to DECIMAL(10,2) keeps it to 2 decimal places
-- Again only updating the most recent salary row per employee

UPDATE s
SET    s.Salary = CAST(s.Salary * 1.05 AS DECIMAL(10,2))
FROM   dbo.Salaries s
WHERE  s.EffectiveDate = (
    SELECT MAX(s2.EffectiveDate)
    FROM   dbo.Salaries s2
    WHERE  s2.EmployeeID = s.EmployeeID
);

-- Check all salaries after the increase
SELECT * FROM dbo.vw_EmployeeCurrentSalary
ORDER BY EmployeeID;
GO
