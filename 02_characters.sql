-- First version
/*
CREATE TABLE characters (
    character_id SERIAL PRIMARY KEY,
    movie_id INTEGER NOT NULL,
    character_name TEXT NOT NULL,
    actor TEXT,
    screen_time INTEGER,

    CONSTRAINT fk_character_movie
    FOREIGN KEY(movie_id)
    REFERENCES movies(movie_id)
    ON DELETE CASCADE
);
*/

-- Final version
CREATE TABLE characters (
    character_id SERIAL PRIMARY KEY,
    movie_id INTEGER NOT NULL,
    character_name VARCHAR(150) NOT NULL,
    actor VARCHAR(150) NOT NULL,
    screen_time_minutes INTEGER NOT NULL DEFAULT 0,

    CONSTRAINT fk_character_movie 
        FOREIGN KEY(movie_id) 
        REFERENCES movies(movie_id) 
        ON DELETE CASCADE,

    -- Avoids duplicate character per movie
    CONSTRAINT uq_character_per_movie 
        UNIQUE (movie_id, character_name),

    -- Screen time cannot be negative
    CONSTRAINT chk_screen_time_positive 
        CHECK (screen_time_minutes >= 0)
);


INSERT INTO characters (character_id, movie_id, character_name, actor, screen_time_minutes) VALUES
-- Fase 1
(1, 1, 'Tony Stark', 'Robert Downey Jr.', 120),
(2, 1, 'Pepper Potts', 'Gwyneth Paltrow', 40),
(3, 1, 'James Rhodes', 'Terrence Howard', 30),
(4, 1, 'Obadiah Stane', 'Jeff Bridges', 25),
(5, 1, 'Happy Hogan', 'Jon Favreau', 20),
(6, 2, 'Bruce Banner / Hulk', 'Edward Norton', 110),
(7, 2, 'Betty Ross', 'Liv Tyler', 35),
(8, 3, 'Tony Stark', 'Robert Downey Jr.', 95),
(9, 3, 'James Rhodes', 'Don Cheadle', 35),
(10, 3, 'Natasha Romanoff', 'Scarlett Johansson', 25),
(11, 4, 'Thor Odinson', 'Chris Hemsworth', 85),
(12, 4, 'Loki Laufeyson', 'Tom Hiddleston', 30),
(13, 4, 'Jane Foster', 'Natalie Portman', 25),
(14, 5, 'Steve Rogers', 'Chris Evans', 90),
(15, 5, 'Peggy Carter', 'Hayley Atwell', 28),
(16, 5, 'Bucky Barnes', 'Sebastian Stan', 22),
(17, 6, 'Tony Stark', 'Robert Downey Jr.', 35),
(18, 6, 'Steve Rogers', 'Chris Evans', 32),
(19, 6, 'Thor Odinson', 'Chris Hemsworth', 25),
(20, 6, 'Bruce Banner / Hulk', 'Mark Ruffalo', 22),
(21, 6, 'Natasha Romanoff', 'Scarlett Johansson', 28),
(22, 6, 'Loki Laufeyson', 'Tom Hiddleston', 25),

-- Fase 2
(23, 7, 'Tony Stark', 'Robert Downey Jr.', 88),
(24, 7, 'Pepper Potts', 'Gwyneth Paltrow', 25),
(25, 8, 'Thor Odinson', 'Chris Hemsworth', 70),
(26, 8, 'Loki Laufeyson', 'Tom Hiddleston', 22),
(27, 9, 'Steve Rogers', 'Chris Evans', 65),
(28, 9, 'Natasha Romanoff', 'Scarlett Johansson', 35),
(29, 9, 'Sam Wilson', 'Anthony Mackie', 20),
(30, 9, 'Bucky Barnes / Winter Soldier', 'Sebastian Stan', 18),
(31, 10, 'Peter Quill / Star-Lord', 'Chris Pratt', 55),
(32, 10, 'Gamora', 'Zoe Saldana', 30),
(33, 10, 'Rocket Raccoon', 'Bradley Cooper', 25),
(34, 10, 'Groot', 'Vin Diesel', 20),
(35, 10, 'Drax the Destroyer', 'Dave Bautista', 22),
(36, 11, 'Tony Stark', 'Robert Downey Jr.', 27),
(37, 11, 'Steve Rogers', 'Chris Evans', 25),
(38, 11, 'Ultron', 'James Spader', 18),
(39, 11, 'Wanda Maximoff', 'Elizabeth Olsen', 15),
(40, 12, 'Scott Lang / Ant-Man', 'Paul Rudd', 68),
(41, 12, 'Hope van Dyne', 'Evangeline Lilly', 30),

-- Fase 3
(42, 13, 'Steve Rogers', 'Chris Evans', 38),
(43, 13, 'Tony Stark', 'Robert Downey Jr.', 35),
(44, 13, 'T''Challa / Black Panther', 'Chadwick Boseman', 16),
(45, 13, 'Peter Parker / Spider-Man', 'Tom Holland', 10),
(46, 14, 'Stephen Strange', 'Benedict Cumberbatch', 72),
(47, 14, 'Wong', 'Benedict Wong', 15),
(48, 15, 'Peter Quill / Star-Lord', 'Chris Pratt', 50),
(49, 15, 'Gamora', 'Zoe Saldana', 28),
(50, 16, 'Peter Parker / Spider-Man', 'Tom Holland', 75),
(51, 16, 'Adrian Toomes / Vulture', 'Michael Keaton', 25),
(52, 17, 'Thor Odinson', 'Chris Hemsworth', 62),
(53, 17, 'Loki Laufeyson', 'Tom Hiddleston', 18),
(54, 17, 'Hela', 'Cate Blanchett', 20),
(55, 18, 'T''Challa / Black Panther', 'Chadwick Boseman', 65),
(56, 18, 'Erik Killmonger', 'Michael B. Jordan', 25),
(57, 19, 'Thanos', 'Josh Brolin', 31),
(58, 19, 'Tony Stark', 'Robert Downey Jr.', 18),
(59, 19, 'Thor Odinson', 'Chris Hemsworth', 15),
(60, 20, 'Scott Lang / Ant-Man', 'Paul Rudd', 52),
(61, 21, 'Carol Danvers / Captain Marvel', 'Brie Larson', 60),
(62, 22, 'Tony Stark', 'Robert Downey Jr.', 35),
(63, 22, 'Steve Rogers', 'Chris Evans', 30),
(64, 22, 'Thor Odinson', 'Chris Hemsworth', 22),
(65, 23, 'Peter Parker / Spider-Man', 'Tom Holland', 70),

-- Fase 4
(66, 24, 'Natasha Romanoff', 'Scarlett Johansson', 62),
(67, 24, 'Yelena Belova', 'Florence Pugh', 30),
(68, 25, 'Shang-Chi', 'Simu Liu', 74),
(69, 25, 'Xu Wenwu', 'Tony Leung', 35),
(70, 26, 'Sersi', 'Gemma Chan', 55),
(71, 26, 'Ikaris', 'Richard Madden', 32),
(72, 27, 'Peter Parker / Spider-Man', 'Tom Holland', 78),
(73, 28, 'Stephen Strange', 'Benedict Cumberbatch', 65),
(74, 28, 'Wanda Maximoff / Scarlet Witch', 'Elizabeth Olsen', 32),
(75, 29, 'Thor Odinson', 'Chris Hemsworth', 68),
(76, 30, 'Shuri / Black Panther', 'Letitia Wright', 58),

-- Fase 5
(77, 31, 'Scott Lang / Ant-Man', 'Paul Rudd', 60);

SELECT * FROM characters;
