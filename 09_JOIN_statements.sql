-- Fetch movie names and their main characters (INNER JOIN)
SELECT 
    movies.movie_name,
    characters.character_name 
FROM movies 
INNER JOIN characters
    ON movies.movie_id = characters.movie_id;


-- Fetch movie names and their corresponding IMDb ratings (RIGHT JOIN)
SELECT
    m.movie_name,
    d.imdb_rating
FROM movies m
RIGHT JOIN movie_details d
    ON m.movie_id = d.movie_id;


--Fetch movie names and their associated characters (LEFT JOIN)
SELECT
    m.movie_name,
    c.character_name
FROM movies m
LEFT JOIN characters c
    ON m.movie_id = c.movie_id;


-- Fetch movie names, imdb rating and box office (INNER JOIN)
SELECT
    m.movie_id,
    m.movie_name,
    d.imdb_rating,
    d.box_office_million_usd
FROM movies m
INNER JOIN movie_details d
    ON m.movie_id = d.movie_id;


-- Fetch all movies and their corresponding box office earnings (FULL JOIN)
SELECT
    m.movie_name,
    d.box_office_million_usd
FROM movies m
FULL JOIN movie_details d
    ON m.movie_id = d.movie_id;
