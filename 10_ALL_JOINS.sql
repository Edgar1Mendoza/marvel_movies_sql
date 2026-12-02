-- INNER JOIN statements
SELECT 
    m.movie_name, 
    movie_details.imdb_rating
FROM m
INNER JOIN movie_details
    ON m.movie_id = movie_details.movie_id
ORDER BY movie_details.imdb_rating DESC;

SELECT
    m.movie_name,
    d.imdb_rating,
    d.box_office_million_usd
FROM m m
INNER JOIN movie_details d
    ON m.movie_id = d.movie_id
ORDER BY imdb_rating DESC;


-- LEFT & RIGHT JOIN statements
SELECT
    m.movie_name,
    c.character_name
FROM m 
LEFT JOIN c 
    ON m.movie_id = c.movie_id;

SELECT
    m.movie_name,
    c.character_name 
FROM m
RIGHT JOIN c
    ON c.movie_id = m.movie_id;

SELECT
    m.movie_name,
    d.imdb_rating
FROM m m
LEFT JOIN movie_details d
    ON m.movie_id = d.movie_id
WHERE d.imdb_rating >= 7.0 OR d.imdb_rating IS NULL;

SELECT
    m.movie_name,
    d.box_office_million_usd
FROM m m
LEFT JOIN movie_details d
    ON m.movie_id = d.movie_id
WHERE box_office_million_usd > 500;

SELECT -- We want the box office to be greater than 500 million or NULL
    m.movie_name,
    d.box_office_million_usd
FROM m m
LEFT JOIN movie_details d
    ON m.movie_id = d.movie_id
WHERE box_office_million_usd > 500
    OR box_office_million_usd IS NULL;

SELECT
    m.movie_name,
    d.box_office_million_usd
FROM movies m
LEFT JOIN movie_details d
    ON m.movie_id = d.movie_id
   AND d.box_office_million_usd > 500; -- Filter condition executed during the join phase, maintaining all left table rows


-- FUll JOIN statements
SELECT
    m.movie_name,
    c.character_name
FROM movies m
FULL JOIN characters c
    ON m.movie_id = c.movie_id
WHERE c.character_name LIKE '%Captain%';

SELECT
    m.movie_name,
    c.character_name
FROM movies m
FULL JOIN characters c
    ON m.movie_id = c.movie_id
WHERE c.character_name LIKE '%Stark%'
ORDER BY m.movie_name;

SELECT
    m.movie_name,
    d.imdb_rating
FROM movies m
FULL JOIN movie_details d
    ON m.movie_id = d.movie_id
WHERE m.movie_name NOT LIKE '%Avengers%';

SELECT
    m.movie_name,
    d.box_office_million_usd,
    d.imdb_rating
FROM movies m
FULL JOIN movie_details d
    ON m.movie_id = d.movie_id
WHERE box_office_million_usd > 750
ORDER BY imdb_rating;

SELECT
    x
FROM movies m
FULL JOIN movie_details d
    ON m.movie_id = d.movie_id
WHERE box_office_million_usd > 750
ORDER BY imdb_rating;


-- Multiple JOINs
SELECT
    m.movie_name,
    d.box_office_million_usd,
    c.character_name 
FROM characters c
INNER JOIN movies m
    ON m.movie_id = c.movie_id
INNER JOIN movie_details d
    ON m.movie_id = d.movie_id;

SELECT
    m.movie_name,
    c.character_name,
    d.imdb_rating
FROM movies m
FULL JOIN characters c
    ON m.movie_id = c.movie_id
FULL JOIN movie_details d
    ON m.movie_id = d.movie_id
WHERE box_office_million_usd > 750
ORDER BY imdb_rating;

SELECT
    m.movie_name,
    d.box_office_million_usd,
    c.character_name
FROM movies m
INNER JOIN movie_details d
    ON m.movie_id = d.movie_id
INNER JOIN characters c
    ON m.movie_id = c.movie_id
WHERE box_office_million_usd > 100
ORDER BY movie_name ASC;
