CREATE DATABASE marvel_movies;

CREATE TABLE movies (
    movie_id SERIAL PRIMARY KEY,
    movie_name TEXT NOT NULL,
    release_date DATE,
    phase INTEGER
);

-- \dt

SELECT * FROM movies;

INSERT INTO movies (movie_id, movie_name, release_date, phase) VALUES
(1, 'Iron Man', '2008-05-02', 1),
(2, 'The Incredible Hulk', '2008-06-13', 1),
(3, 'Iron Man 2', '2010-05-07', 1),
(4, 'Thor', '2011-05-06', 1),
(5, 'Captain America: The First Avenger', '2011-07-22', 1),
(6, 'The Avengers', '2012-05-04', 1),
(7, 'Iron Man 3', '2013-05-03', 2),
(8, 'Thor: The Dark World', '2013-11-08', 2),
(9, 'Captain America: The Winter Soldier', '2014-04-04', 2),
(10, 'Guardians of the Galaxy', '2014-08-01', 2),
(11, 'Avengers: Age of Ultron', '2015-05-01', 2),
(12, 'Ant-Man', '2015-07-17', 2),
(13, 'Captain America: Civil War', '2016-05-06', 3),
(14, 'Doctor Strange', '2016-11-04', 3),
(15, 'Guardians of the Galaxy Vol. 2', '2017-05-05', 3),
(16, 'Spider-Man: Homecoming', '2017-07-07', 3),
(17, 'Thor: Ragnarok', '2017-11-03', 3),
(18, 'Black Panther', '2018-02-16', 3),
(19, 'Avengers: Infinity War', '2018-04-27', 3),
(20, 'Ant-Man and The Wasp', '2018-07-06', 3),
(21, 'Captain Marvel', '2019-03-08', 3),
(22, 'Avengers: Endgame', '2019-04-26', 3),
(23, 'Spider-Man: Far From Home', '2019-07-02', 3),
(24, 'Black Widow', '2021-07-09', 4),
(25, 'Shang-Chi and the Legend of the Ten Rings', '2021-09-03', 4),
(26, 'Eternals', '2021-11-05', 4),
(27, 'Spider-Man: No Way Home', '2021-12-17', 4),
(28, 'Doctor Strange in the Multiverse of Madness', '2022-05-06', 4),
(29, 'Thor: Love and Thunder', '2022-07-08', 4),
(30, 'Black Panther: Wakanda Forever', '2022-11-11', 4),
(31, 'Ant-Man and The Wasp: Quantumania', '2023-02-17', 5),
(32, 'Guardians of the Galaxy Vol. 3', '2023-05-05', 5),
(33, 'The Marvels', '2023-11-10', 5);

SELECT * FROM movies;
