===========
  SQL TEST
===========

IMPORTANT: Run these scripts IN ORDER. Each script builds
on the tables and data created by the previous one.

Execution Order:
  01_create_departments.sql    -- Q1:  Create & populate Departments table
  02_create_employees.sql      -- Q2:  Create & populate Employees table
  03_create_salaries.sql       -- Q3:  Create & populate Salaries table
  04_view_employee_details.sql -- Q4:  View hiding query complexity
  05_to_08_salary_queries.sql  -- Q5-8: Salary queries
  09_insert_mary_johnson.sql   -- Q9:  Insert Mary Johnson
  10_and_11_salary_updates.sql -- Q10-11: Salary updates
  12_transaction_update.sql    -- Q12: Transaction update

NOTE: Q4-Q12 all depend on the tables and data from Q1-Q3.
      Do not skip the first three scripts.

