-- Syntax Structure for a Join Query
SELECT column1, column2
FROM table1
JOIN table2
    ON table1.column1 = table2.column2;

-- INNER JOIN
SELECT movies.movie_id, movies.movie_name, movie_details.imdb_rating
FROM movies 
INNER JOIN movie_details 
    ON movies.movie_id = movie_details.movie_id;

-- LEFT JOIN
SELECT movies.movie_name, characters.character_name
FROM movies 
LEFT JOIN characters 
    ON movies.movie_id = characters.movie_id;

-- RIGHT JOIN
SELECT movies.movie_name, characters.character_name
FROM movies
RIGHT JOIN characters
    ON characters.movie_id = movies.movie_id;

-- FULL JOIN
SELECT movies.movie_name, characters.character_name
FROM movies
FULL JOIN characters 
    ON movies.movie_id = characters.movie_id;
