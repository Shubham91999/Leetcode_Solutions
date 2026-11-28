/*
- Name of user who has rated greatest number of movies
- Lexicographycally smaller in case of tie
- Movie name with highest average rating in Feb 2020
- Lexicographycally smaller in case of tie

*/
(SELECT 
    t1.name AS results
FROM
    Users t1
JOIN
    (SELECT
        user_id,
        COUNT(*) AS rating_count,
        RANK() OVER (ORDER BY COUNT(*) DESC) AS rnk
    FROM MovieRating
    GROUP BY user_id) AS t2
ON
    t1.user_id = t2.user_id
WHERE
    t2.rnk = 1
ORDER BY
    t1.name
LIMIT 1
)
UNION ALL
(SELECT 
    m.title AS results
FROM
    MovieRating mr
JOIN
    Movies m
ON  
    mr.movie_id = m.movie_id
WHERE 
    DATE_FORMAT(created_at, '%Y-%m') = '2020-02'
GROUP BY
    mr.movie_id
ORDER BY
    AVG(mr.rating) DESC, m.title
LIMIT 1
)