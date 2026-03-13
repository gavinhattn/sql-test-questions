-- =====================================================
-- Q5: Average current salary of employees who have a salary
-- =====================================================

-- Using the view from Q4 to keep things simple
-- Filtering out employees with no salary (CurrentSalaryNumeric = 0)
-- CAST rounds the result to 2 decimal places

SELECT
    '£' + CAST(CAST(AVG(CurrentSalaryNumeric) AS DECIMAL(10,2)) AS VARCHAR) AS AverageCurrentSalaryGBP
FROM dbo.vw_EmployeeCurrentSalary
WHERE CurrentSalaryNumeric > 0;
GO


-- =====================================================
-- Q6: Employee with the highest current salary
-- =====================================================

-- TOP 1 WITH TIES returns the highest salary
-- WITH TIES means if two employees share the same highest salary both are returned
-- rather than just picking one arbitrarily

SELECT TOP 1 WITH TIES
    EmployeeID,
    FirstName,
    LastName,
    DepartmentName,
    CurrentSalaryGBP
FROM  dbo.vw_EmployeeCurrentSalary
WHERE CurrentSalaryNumeric > 0
ORDER BY CurrentSalaryNumeric DESC;
GO


-- =====================================================
-- Q7: Total salary for the Engineering department
-- =====================================================

SELECT
    DepartmentName,
    '£' + CAST(SUM(CurrentSalaryNumeric) AS VARCHAR) AS TotalSalaryGBP
FROM  dbo.vw_EmployeeCurrentSalary
WHERE DepartmentName       = 'Engineering'
AND   CurrentSalaryNumeric > 0
GROUP BY DepartmentName;
GO


-- =====================================================
-- Q8: Employees with a salary above the average
-- =====================================================

-- The subquery calculates the average first
-- then the outer query compares each employee's salary against it

SELECT
    EmployeeID,
    FirstName,
    LastName,
    DepartmentName,
    CurrentSalaryGBP
FROM  dbo.vw_EmployeeCurrentSalary
WHERE CurrentSalaryNumeric > (
    SELECT AVG(CurrentSalaryNumeric)
    FROM   dbo.vw_EmployeeCurrentSalary
    WHERE  CurrentSalaryNumeric > 0
)
ORDER BY CurrentSalaryNumeric DESC;
GO
