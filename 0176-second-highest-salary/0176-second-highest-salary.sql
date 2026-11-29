/*
- Second highest salary from Employee table
*/
SELECT 
    MAX(salary) AS SecondHighestSalary
FROM
    Employee
WHERE 
    salary < 
    (SELECT 
        MAX(salary)
    FROM
        Employee)