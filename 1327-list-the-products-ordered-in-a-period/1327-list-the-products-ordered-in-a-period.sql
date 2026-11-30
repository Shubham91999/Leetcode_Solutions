/*
- Names of products that have at least 100 units ordered in Feb 2020
- Names and amount
- No order
*/
SELECT 
    p.product_name,
    o.unit
FROM
    Products p
JOIN
    (SELECT 
        product_id,
        SUM(unit) AS unit
    FROM
        Orders
    WHERE 
        YEAR(order_date) = '2020' AND MONTH(order_date) = '02'
    GROUP BY
        product_id
    HAVING
        SUM(unit) >= 100) AS o
ON
    p.product_id = o.product_id