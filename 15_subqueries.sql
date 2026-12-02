-- Subqueries in WHERE clause
SELECT
    m.movie_name,
    md.imdb_rating 
FROM movies m
INNER JOIN movie_details md
    ON m.movie_id = md.movie_id 
WHERE md.imdb_rating > (
    SELECT AVG(imdb_rating) 
    FROM movie_details
);

SELECT 
    m.movie_name, 
    md.runtime_minutes
FROM movies m
INNER JOIN movie_details md
    ON m.movie_id = md.movie_id
WHERE md.runtime_minutes > (
        SELECT AVG(runtime_minutes) 
        FROM movie_details
);

SELECT 
    m.movie_name, 
    md.budget_million_usd,
    md.imdb_rating
FROM movies m
INNER JOIN movie_details md
    ON m.movie_id = md.movie_id
WHERE md.budget_million_usd < (
        SELECT AVG(budget_million_usd) 
        FROM movie_details
);

SELECT 
    m.movie_name, 
    c.character_name
FROM movies m
INNER JOIN characters c
    ON m.movie_id = c.movie_id
WHERE c.screen_time_minutes > (
    SELECT AVG(screen_time_minutes)
    FROM characters
);

SELECT
    m.movie_name,
    md.runtime_minutes
FROM movies m
INNER JOIN movie_details md
    ON m.movie_id = md.movie_id
WHERE md.runtime_minutes > (
    SELECT AVG(runtime_minutes)
    FROM movie_details
);

/* Fetch the movie name, IMDb rating, and budget of all entries with an IMDb rating greater than
the average IMDb rating and a budget less than the average budget.
Use the AND clause to ensure both conditions are met */
SELECT 
    m.movie_name, 
    md.imdb_rating,
    md.budget_million_usd
FROM movies m
INNER JOIN movie_details md
    ON m.movie_id = md.movie_id
WHERE md.imdb_rating > (
    SELECT AVG(imdb_rating)
    FROM movie_details
) AND md.budget_million_usd < (
    SELECT AVG(budget_million_usd)
    FROM movie_details
);

