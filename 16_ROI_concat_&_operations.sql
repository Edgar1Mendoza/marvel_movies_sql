-- Concat statements
SELECT movie_name AS "Film Name" 
FROM movies;

SELECT
    movie_name || ' (' || release_date || ')' AS "Full Movie Name"
FROM movies;

SELECT 
    budget_million_usd,
    CONCAT('$', budget_million_usd, ' Million') AS "Budget"
FROM 
    movie_details;


-- Mathematical operations
SELECT
    m.movie_name,
    md.box_office_million_usd,
    md.budget_million_usd,
    (md.box_office_million_usd - md.budget_million_usd) AS "Profit"
FROM movies m
INNER JOIN movie_details md
    ON m.movie_id = md.movie_id;

SELECT 
    m.movie_name,
    ROUND(md.box_office_million_usd, 0) AS "Rounded Sales in Millions"
FROM 
    movies m
INNER JOIN movie_details md
    ON m.movie_id = md.movie_id;

SELECT
    m.phase,
    ROUND(AVG(md.imdb_rating), 2) AS "average_rating"
FROM movies m
INNER JOIN movie_details md
    ON m.movie_id = md.movie_id
GROUP BY m.phase;

SELECT 
    m.movie_name,
    ROUND((md.runtime_minutes / 60.0), 2) AS "Runtime in Hours"
FROM movies m
INNER JOIN movie_details md
    ON m.movie_id = md.movie_id;

SELECT 
    m.movie_name,
    CONCAT(ROUND(md.box_office_million_usd - md.budget_million_usd, 2), ' million USD') AS "Profit"
FROM movies m
INNER JOIN movie_details md
    ON m.movie_id = md.movie_id;


-- ROI (Return on Investment)
SELECT
    m.movie_name,
    CONCAT(ROUND(100 *(md.box_office_million_usd - md.budget_million_usd) / md.budget_million_usd, 2), '%') AS "ROI"
FROM movies m
INNER JOIN movie_details md
    ON m.movie_id = md.movie_id;