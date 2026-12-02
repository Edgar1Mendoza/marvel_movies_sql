-- 
/*
SELECT column1, column2 
FROM table_name 
ORDER BY column1;
*/

SELECT movie_id, budget_million_usd, imdb_rating 
FROM movie_details 
ORDER BY budget_million_usd ASC;


SELECT movie_id, budget_million_usd, imdb_rating 
FROM movie_details 
ORDER BY imdb_rating DESC;


SELECT * FROM movies
ORDER BY movie_name;


SELECT movie_id, box_office_million_usd, imdb_rating 
FROM movie_details 
ORDER BY box_office_million_usd ASC;


SELECT budget_million_usd, imdb_rating
FROM movie_details
ORDER BY budget_million_usd DESC;


SELECT budget_million_usd, imdb_rating, movie_id
FROM movie_details
ORDER BY imdb_rating ASC;


SELECT * FROM movies
WHERE phase IN (3, 4, 5)
ORDER BY movie_name DESC;
