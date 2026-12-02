/*
--- Set of requests that challenge the knowledge of the database! ---
--- From easy queries to scenarios that combine multiple clauses! ---
*/


-- Quick report of the fields movie_name, release_date and phase
SELECT movie_name, release_date, phase
FROM movies;


-- Analitic department needs to know how many phases are without duplicates
SELECT DISTINCT phase
FROM movies
ORDER BY phase;


-- Give character_name and actor an alias
SELECT character_name AS "Character", actor AS "Actor"
FROM characters
--LIMIT 10;


-- Select all movies that belong to phase 1
SELECT * FROM movies
WHERE phase = 1;


-- Select all the actors that have >= 60 mins on screen time
SELECT DISTINCT character_name
FROM characters
WHERE screen_time_minutes >= 60;
/* Newer version 
I did not want only the character's name but also collapse and sum their screen time 
and show their actual time on screen and all unique characters
*/
SELECT
    character_name,
    SUM(screen_time_minutes) AS "total_time_min"
FROM characters
WHERE screen_time_minutes >= 60
GROUP BY character_name
ORDER BY total_time_min DESC;
/* Even better and newer version 
I noticed that putting the WHERE before the GROUP BY rule out any individual
character that has less than 60 minutes of screen time
*/
SELECT
    character_name,
    SUM(screen_time_minutes) AS total_time_min
FROM characters
GROUP BY character_name
HAVING SUM(screen_time_minutes) >= 60
ORDER BY total_time_min DESC;


-- List the movie names and release date from movies and order by the newest to oldest
SELECT movie_name, release_date
FROM movies
ORDER BY release_date DESC;


-- Civil War characters and their screen time (descending order)
SELECT character_name, screen_time_minutes
FROM characters
WHERE movie_id = 13
ORDER BY screen_time_minutes DESC;


-- Find characters that are played by Tom Holland or Chris Evans
SELECT * FROM characters
WHERE actor IN ('Tom Holland', 'Chris Evans');


-- Select all the movies that belong to phase 3 and were released after 2018
SELECT movie_name, release_date
FROM movies
WHERE phase = 3 AND release_date > '2018-01-01';


-- Select all the characters that have between 20 and 40 minutes on screen
-- Alphabetical order for character_name
SELECT * FROM characters
WHERE screen_time_minutes BETWEEN 20 AND 40
ORDER BY character_name ASC;


-- Insert the new movie 'Avengers: Doomsday' in phase 6
INSERT INTO movies (movie_id, movie_name, release_date, phase) VALUES
(34, 'Avengers: Doomsday', '2026-12-18', 6);


-- Insert the new character 'Victor von Doom' in the movie 'Avengers: Doomsday'
INSERT INTO characters (character_id, movie_id, character_name, actor, screen_time_minutes) VALUES
(78, 34, 'Victor von Doom', 'Robert Downey Jr.', 45);


-- Insert 'Avengers: Doomsday' movie details
INSERT INTO movie_details (movie_id, budget_million_usd, box_office_million_usd, imdb_rating, runtime_minutes) VALUES
(34, 400, null, null, 225);