/*
- Addition of tiv_2016:
    - same value in tiv_2015 -> count more than 1 
    - no same lat, lon -> count of lat, lon pair should be 1
- 
*/

SELECT
    ROUND(SUM(tiv_2016), 2) AS tiv_2016
FROM
    Insurance
WHERE 
    tiv_2015 IN (
        SELECT
            tiv_2015
        FROM
            Insurance
        GROUP BY
            tiv_2015
        HAVING 
            COUNT(*) > 1
    )
    AND
    (lat, lon) IN (
        SELECT 
            lat, lon
        FROM
            Insurance
        GROUP BY
            lat, lon
        HAVING 
            COUNT(*) = 1
    )