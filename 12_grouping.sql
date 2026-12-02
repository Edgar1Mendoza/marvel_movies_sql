-- GROUP BY statements
SELECT phase, COUNT(movie_id) AS "Number of Movies"
FROM movies
GROUP BY phase;

SELECT movie_id, COUNT(character_id) AS "Number of Characters"
FROM characters
GROUP BY movie_id;

SELECT character_name, COUNT(*) AS "Appearance Count"
FROM characters
GROUP BY character_name
ORDER BY "Appearance Count" DESC;

SELECT
    actor,
    SUM(screen_time_minutes) AS "total_time"
FROM characters
GROUP BY actor
ORDER BY "total_time" DESC;

SELECT
    movie_id,
    MAX(screen_time_minutes) AS "max_screen_time",
    MIN(screen_time_minutes) AS "min_screen_time"
FROM characters
GROUP BY movie_id
ORDER BY movie_id ASC;

SELECT EXTRACT(year FROM release_date) AS "Year", 
COUNT(movie_id) as "Total Movies"
FROM movies
GROUP BY EXTRACT(year FROM release_date)
ORDER BY "Total Movies" DESC;
