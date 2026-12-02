-- LIKE & ILIKE
SELECT DISTINCT character_name
FROM characters
WHERE character_name LIKE 'A%';

SELECT character_name
FROM characters
WHERE character_name = 'Tony Stark';

SELECT DISTINCT character_name
FROM characters
WHERE character_name LIKE '%Tony Stark%';

SELECT character_name
FROM characters
WHERE character_name LIKE 'b%';

SELECT * FROM movies 
-- WHERE movie_name ILIKE '%The%';

SELECT DISTINCT character_name
FROM characters
-- WHERE character_name ILIKE 'a%';

SELECT character_name 
FROM characters 
WHERE character_name = UPPER(character_name);

SELECT actor 
FROM characters
WHERE actor = LOWER(actor);

SELECT DISTINCT character_name
FROM characters
WHERE character_name LIKE '%/%'
ORDER BY character_name ASC;
