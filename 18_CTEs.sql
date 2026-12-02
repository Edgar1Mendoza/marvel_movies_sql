-- Use of CTEs
WITH phase_movie_metrics AS (
    SELECT
        m.phase,
        AVG(md.imdb_rating) AS avg_imdb,
        ROUND(SUM(md.box_office_million_usd - md.budget_million_usd), 1) AS total_profit
    FROM movies AS m
    INNER JOIN movie_details AS md
        ON m.movie_id = md.movie_id
    WHERE md.runtime_minutes > 120
    GROUP BY m.phase
),

phase_character_metrics AS (
    SELECT
        m.phase,
        COUNT(DISTINCT c.character_id) AS phase_character_count
    FROM movies AS m
    INNER JOIN movie_details AS md
        ON m.movie_id = md.movie_id
    INNER JOIN characters AS c
        ON m.movie_id = c.movie_id
    WHERE md.runtime_minutes > 120
    GROUP BY m.phase
)

SELECT
    pmm.phase,
    CASE
        WHEN pmm.avg_imdb < 7 THEN 'Okay'
        WHEN pmm.avg_imdb < 7.5 THEN 'Good'
        ELSE 'Great'
    END AS "Phase Rating",
    pcm.phase_character_count AS "Phase Character Count",
    pmm.total_profit AS "Phase Profit in Millions"
FROM phase_movie_metrics AS pmm
INNER JOIN phase_character_metrics AS pcm
    ON pmm.phase = pcm.phase;