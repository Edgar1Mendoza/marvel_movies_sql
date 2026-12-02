-- COUNT statements
SELECT COUNT(*) AS "Popular Characters"
FROM characters
WHERE screen_time_minutes >= 60;

SELECT COUNT(*)
FROM characters
WHERE actor = 'Robert Downey Jr.';


-- DISTINCT statement
SELECT DISTINCT character_name 
FROM characters;

SELECT DISTINCT movie_id
FROM characters
WHERE actor = 'Tom Holland';

SELECT COUNT(DISTINCT actor)
FROM characters;

SELECT COUNT(DISTINCT character_name) AS unique_character_count
FROM characters;

SELECT DISTINCT actor
FROM characters
WHERE character_name LIKE 'James Rhodes%';

SELECT COUNT(DISTINCT character_name)
FROM characters
WHERE screen_time_minutes > 100;


-- Aggregate functions
SELECT SUM(movie_details.box_office_million_usd) AS "Total Sales"
FROM movie_details;

SELECT AVG(d.imdb_rating)
FROM movie_details d
WHERE d.runtime_minutes > 120;

SELECT AVG(d.imdb_rating)
FROM movie_details d
WHERE movie_details.runtime_minutes <= 120;

SELECT
    MIN(movies.movie_name) AS "First Movie", 
    MAX(movies.movie_name) AS "Last Movie"
FROM movies;

SELECT 
    SUM(d.box_office_million_usd),
    AVG(d.imdb_rating)
FROM movie_details d;

SELECT MIN(d.imdb_rating) AS "Lowest Rating",
       MAX(d.imdb_rating) AS "Highest Rating",
       MIN(d.runtime_minutes) AS "Shortest Runtime",
       MAX(d.runtime_minutes) AS "Longest Runtime"
FROM movie_details d;

SELECT
    SUM(screen_time_minutes),
    AVG(screen_time_minutes)
FROM characters
WHERE character_name IN ('Tony Stark', 'Tony Stark/Iron Man');
