/*
- Moving average of how much customer paid in seven days window (current + 6 days)
- Rounded to 2 decimals
- Order by visited_on ASC

*/

SELECT 
    visited_on, 
    amount,
    ROUND(amount/7, 2) AS average_amount
FROM
    (
        SELECT 
            DISTINCT visited_on,
            SUM(amount) OVER (ORDER BY visited_on RANGE BETWEEN INTERVAL 6 DAY PRECEDING AND CURRENT ROW) AS amount,
            MIN(visited_on) OVER() AS 1st_date
        FROM
            Customer
    ) AS sub
WHERE 
    visited_on >= 1st_date + 6