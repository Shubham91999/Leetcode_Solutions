/*
- Find the people who have most friends and most friends number
- No order

*/
/*
SELECT
    id,
    SUM(count1) AS num
FROM
    (SELECT 
        requester_id AS id,
        COUNT(requester_id) AS count1
    FROM
        RequestAccepted
    GROUP BY
        requester_id

    UNION ALL

    SELECT 
        accepter_id AS id,
        COUNT(accepter_id) AS count1
    FROM
        RequestAccepted
    GROUP BY
        accepter_id) AS t
GROUP BY
    id
ORDER BY
    num DESC
LIMIT 1
*/
SELECT
    id,
    COUNT(id) AS num
FROM
    (SELECT 
        requester_id AS id
    FROM
        RequestAccepted
    UNION ALL
    SELECT 
        accepter_id AS id
    FROM
        RequestAccepted) AS t
GROUP BY
    id
ORDER BY
    num DESC
LIMIT 1