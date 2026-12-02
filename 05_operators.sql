-- AND Operator
SELECT * FROM movie_details
WHERE imdb_rating > 7 AND runtime_minutes < 120;

-- OR Operator
SELECT * FROM movie_details
WHERE budget_million_usd > 220 OR box_office_million_usd > 2000;

-- IN Operator
SELECT * FROM movies
WHERE phase IN (1, 5);

-- BETWEEN Operator
SELECT * FROM movies
WHERE release_date BETWEEN '2023-01-01' AND '2023-12-31';

-- QUERIES using different operators --

SELECT * FROM movie_details
WHERE budget_million_usd > 220 OR box_office_million_usd > 2000;

SELECT * FROM movie_details
WHERE imdb_rating > 7 AND box_office_million_usd > 500;

SELECT * FROM movies
WHERE release_date BETWEEN '2022-05-06' AND '2022-11-11';

/* Select the movie_name and release_date columns from the movies table for rows that
are phase 1 or 3, or the movie was released between 2013 and 2015.*/
SELECT movie_name, release_date
FROM movies
WHERE phase IN (1, 3) OR release_date BETWEEN '2013-01-01' AND '2015-12-31';
