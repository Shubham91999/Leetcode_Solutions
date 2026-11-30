/*
- Second highest salary from Employee table
*/
/*
SELECT (SELECT 
    DISTINCT salary AS SecondHighestSalary
FROM
    Employee
ORDER BY
    salary DESC
LIMIT 1 OFFSET 1) AS SecondHighestSalary
*/
/*
SELECT 
    MAX(salary) AS SecondHighestSalary
FROM
    (SELECT 
        salary,
        DENSE_RANK() OVER (ORDER BY salary DESC) AS rnk
    FROM
        Employee) AS t
WHERE 
    rnk = 2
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