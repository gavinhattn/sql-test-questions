-- =====================================================
-- Q12: Update Employee 3's salary to £47000 and department to Sales
-- =====================================================

-- A transaction makes sure both updates happen together or not at all
-- If the salary update works but the department update fails we don't want
-- to be left with only one of the two changes applied
-- TRY/CATCH handles any errors and rolls everything back if something goes wrong

-- SERIALIZABLE is the isolation level - this is the strictest option and means
-- the transaction is fully protected while it runs. It prevents other transactions
-- from interfering with the rows we're updating until we're done.

SET TRANSACTION ISOLATION LEVEL SERIALIZABLE;
GO

BEGIN TRY
    BEGIN TRANSACTION;

        -- Update the current salary for Employee 3
        UPDATE s
        SET    s.Salary = 47000.00
        FROM   dbo.Salaries s
        WHERE  s.EmployeeID   = 3
        AND    s.EffectiveDate = (
            SELECT MAX(s2.EffectiveDate)
            FROM   dbo.Salaries s2
            WHERE  s2.EmployeeID = 3
        );

        -- Update the department for Employee 3 to Sales (DepartmentID = 1)
        UPDATE dbo.Employees
        SET    DepartmentID = 1
        WHERE  EmployeeID   = 3;

    COMMIT TRANSACTION;

    PRINT 'Transaction completed successfully.';

END TRY
BEGIN CATCH

    -- If anything went wrong roll back both changes
    IF @@TRANCOUNT > 0
        ROLLBACK TRANSACTION;

    PRINT 'Something went wrong, changes have been rolled back:';
    PRINT ERROR_MESSAGE();

END CATCH;
GO

-- Show all employees with their updated department and salary
SELECT
    EmployeeID,
    FirstName,
    LastName,
    DepartmentName,
    CurrentSalaryGBP
FROM  dbo.vw_EmployeeCurrentSalary
ORDER BY EmployeeID;
GO
