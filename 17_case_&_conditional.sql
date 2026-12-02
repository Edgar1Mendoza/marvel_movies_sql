-- CASE queries
SELECT
    phase,
    CASE
        WHEN COUNT(m.movie_id) < 5 THEN 'Short'
        WHEN COUNT(m.movie_id) BETWEEN 5 AND 7 THEN 'Medium'
        ELSE 'Long'
    END AS "Phase Length"
FROM movies m
GROUP BY phase;

SELECT
    m.movie_name,
    CASE
        WHEN md.imdb_rating < 7 THEN 'Rotten'
        WHEN md.imdb_rating < 8 THEN 'Underripe'
        ELSE 'Fresh'
    END AS "IMDb Category"
FROM movies m
INNER JOIN movie_details md
    ON m.movie_id = md.movie_id;

SELECT
    m.movie_name,
    CASE
        WHEN md.box_office_million_usd < 400 THEN 'Flop'
        WHEN md.box_office_million_usd <= 1000 THEN 'Hit'
        ELSE 'Blockbuster'
    END AS success_category
FROM movies m
INNER JOIN movie_details md
    ON m.movie_id = md.movie_id;

SELECT
    m.movie_name,
    md.box_office_million_usd,
    CASE
        WHEN md.box_office_million_usd < 400 THEN 'Flop'
        WHEN md.box_office_million_usd <= 1000 THEN 'Hit'
        WHEN md.box_office_million_usd <= 1200 THEN 'Blockbuster'
        ELSE 'Superhit'
    END AS success_category
FROM movies m
INNER JOIN movie_details md
    ON m.movie_id = md.movie_id;

SELECT
    c.character_name,
    CASE
        WHEN COUNT(*) < 2 THEN 'Minor Character'
        WHEN COUNT(*) <= 4 THEN 'Supporting Character'
        ELSE 'Lead Character'
    END AS "Role Category"
FROM characters AS c
GROUP BY c.character_name
ORDER BY COUNT(*) DESC;

SELECT
    m.phase,
    CASE
        WHEN AVG(imdb_rating) < 7 THEN 'Okay'
        WHEN AVG(imdb_rating) < 7.5 THEN 'Good'
        ELSE 'Great'
    END AS "Phase Rating",
    (md.box_office_million_usd - md.budget_million_usd) AS "Profit in Millions"
FROM movies AS m
INNER JOIN movie_details AS md
    ON m.movie_id = md.movie_id
INNER JOIN characters AS c
    ON m.movie_id = c.movie_id
WHERE md.runtime_minutes > 120
GROUP BY
    phase, 
    md.box_office_million_usd, 
    md.budget_million_usd
;


/*Generates a report of movies with an above-average IMDb rating sorted by profit in descending order,
displaying each movie's name, success category based on earnings, 
net profit in millions, and the rounded average screen time of its characters in minutes.*/
SELECT
    m.movie_name,
    CASE
        WHEN md.box_office_million_usd < 400 THEN 'Flop'
        WHEN md.box_office_million_usd <= 1000 THEN 'Hit'
        ELSE 'Blockbuster'
    END AS "Success Level",
    (md.box_office_million_usd - md.budget_million_usd) AS "Profit in Millions",
    CONCAT(ROUND(AVG(c.screen_time_minutes), 0), ' mins') AS "Average Screen Time"
FROM movies AS m
INNER JOIN movie_details AS md
    ON m.movie_id = md.movie_id
INNER JOIN characters AS c
    ON m.movie_id = c.movie_id
WHERE md.imdb_rating > (
    SELECT AVG(imdb_rating) 
    FROM movie_details
)
GROUP BY 
    m.movie_name, 
    md.box_office_million_usd, 
    md.budget_million_usd
ORDER BY "Profit in Millions" DESC;


