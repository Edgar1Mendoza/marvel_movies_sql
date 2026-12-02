-- Aggregating data using JOINs
SELECT
    m.phase, 
    COUNT(c.character_id) AS "Total characters"
FROM movies m
INNER JOIN characters c
    ON m.movie_id = c.movie_id
GROUP BY m.phase;

SELECT
    movies.phase, 
    SUM(movie_details.box_office_million_usd) AS "Total Box Office"
FROM movies
INNER JOIN movie_details
    ON movies.movie_id = movie_details.movie_id
GROUP BY movies.phase;

SELECT
    m.phase,
    AVG(d.imdb_rating) AS "average_rating"
FROM movies m
INNER JOIN movie_details d
    ON m.movie_id = d.movie_id
WHERE d.runtime_minutes > 120
GROUP BY m.phase
ORDER BY "average_rating" DESC;

SELECT
    m.phase,
    AVG(d.imdb_rating) AS "Average IMDB Rating"
FROM movies m
INNER JOIN movie_details d
    ON m.movie_id = d.movie_id
INNER JOIN characters c
    ON m.movie_id = c.movie_id
WHERE c.character_name = 'Thor Odinson'
GROUP BY m.phase;

/*
In this query, we need to find the average IMDB rating for each phase,
but we also need to know how many distinct actors are in each phase.
*/
-- First approach
SELECT
    m.phase,
    AVG(d.imdb_rating) AS "average_rating",
    COUNT(DISTINCT c.actor) AS "distinct_chris"
FROM movies m
INNER JOIN movie_details d
    ON m.movie_id = d.movie_id
INNER JOIN characters c
    ON m.movie_id = c.movie_id
WHERE c.actor LIKE 'Chris%'
GROUP BY m.phase;

-- Second approach
SELECT
    m.phase,
    AVG(d.imdb_rating) AS "average_rating",
    COUNT(DISTINCT c.actor) AS "distinct_chris"
FROM movies m
INNER JOIN movie_details d 
    ON m.movie_id = d.movie_id
INNER JOIN characters c 
    ON m.movie_id = c.movie_id
WHERE m.movie_id IN (
    SELECT DISTINCT movie_id 
    FROM characters 
    WHERE actor LIKE 'Chris%'
)
AND c.actor LIKE 'Chris%'
GROUP BY m.phase;
