-- Statements like SELECT, INSERT, WHERE, LIMIT, AS, etc.

SELECT * FROM characters
--LIMIT 10;

SELECT * FROM movies
--LIMIT 15;

SELECT movie_name, release_date 
FROM movies;

-- Aliases (AS)
SELECT movie_name AS "Movie Name", release_date AS "Release Date" 
FROM movies;

SELECT character_name AS "Character Name", actor AS "Actor"
FROM characters;

SELECT character_name AS "Hero", actor 
FROM characters
--LIMIT 10;

-- "WHERE" clauses (=, <, >, <=, >=, <>, etc.)
SELECT * FROM movies
WHERE phase = 1;

SELECT * FROM movies
WHERE phase <> 3; -- Not equal to 3

SELECT * FROM movies
WHERE release_date >= '2016-01-01';

SELECT movie_name, release_date FROM movies
WHERE release_date < '2015-01-01';
