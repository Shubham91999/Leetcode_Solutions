/*
- High earner -> top three unique salaries for the department
- Find employees who are the high earners in each of the department
- No order

*/
SELECT
    d.name AS Department,
    t.name AS Employee,
    t.salary AS Salary
FROM
    Department d
JOIN
    (SELECT
        *,
        DENSE_RANK() OVER (PARTITION BY departmentId ORDER BY salary DESC) AS rn
    FROM
        Employee) AS t
ON
    d.id = t.departmentId AND t.rn <= 3