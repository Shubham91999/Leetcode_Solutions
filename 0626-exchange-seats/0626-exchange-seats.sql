/*
- Instead of changing name strings, we will change the id
- If even id, reduce id by 1
- if odd id, increment by 1
- peform this only for rows leaving last one

*/

SELECT 
    IF(id < (SELECT MAX(id) FROM Seat), IF(id % 2 = 0, id - 1, id + 1), IF(id % 2 = 0, id-1, id)) AS id,
    student
FROM
    Seat
ORDER BY
    id