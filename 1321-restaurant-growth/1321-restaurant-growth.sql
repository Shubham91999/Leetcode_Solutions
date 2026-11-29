/*
- Moving average of how much customer paid in seven days window (current + 6 days)
- Rounded to 2 decimals
- Order by visited_on ASC

*/
/*
SELECT
    a.visited_on,
    SUM(amount) AS amount,
    ROUND(SUM(amount)/7, 2) AS average_amount
FROM
    (SELECT
        DISTINCT visited_on
    FROM
        Customer) AS a
JOIN
    Customer b
ON
    DATEDIFF(a.visited_on, b.visited_on) BETWEEN 0 AND 6
GROUP BY
    a.visited_on
HAVING 
    COUNT(DISTINCT b.visited_on) = 7
ORDER BY
    a.visited_on
*/
SELECT
    t.visited_on, 
    t.amount,
    ROUND(t.amount/7, 2) AS average_amount
FROM
    (SELECT
        DISTINCT visited_on,
        SUM(amount) OVER (ORDER BY visited_on RANGE BETWEEN INTERVAL 6 DAY PRECEDING AND CURRENT ROW) AS amount,
        MIN(visited_on) OVER() AS first_date
    FROM
        Customer) AS t
WHERE 
    visited_on >= first_date + 6
