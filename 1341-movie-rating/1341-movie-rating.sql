/*
- Name of user who has rated greatest number of movies
- Lexicographycally smaller in case of tie
- Movie name with highest average rating in Feb 2020
- Lexicographycally smaller in case of tie

*/
(SELECT 
    u.name AS results
FROM
    Users u
JOIN
    MovieRating m
USING   
    (user_id)
GROUP BY
    m.user_id
ORDER BY
    COUNT(m.user_id) DESC, u.name
LIMIT 1)
UNION ALL 
(SELECT 
    m.title AS results
FROM
    Movies m
JOIN 
    MovieRating mr
ON
    m.movie_id = mr.movie_id
WHERE
    created_at BETWEEN '2020-02-01' AND '2020-02-29'
GROUP BY
    mr.movie_id
ORDER BY
    AVG(mr.rating) DESC, m.title
LIMIT 1
)