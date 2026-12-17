USE tmdb_relational_db;

SHOW TABLES;

SELECT
    TABLE_NAME,
    COLUMN_NAME,
    REFERENCED_TABLE_NAME,
    REFERENCED_COLUMN_NAME
FROM information_schema.KEY_COLUMN_USAGE
WHERE TABLE_SCHEMA = 'tmdb_relational_db'
AND REFERENCED_TABLE_NAME IS NOT NULL;



USE tmdb_relational_db;

SELECT 'movies' AS table_name, COUNT(*) AS row_count
FROM movies

UNION ALL

SELECT 'actors', COUNT(*) FROM actors

UNION ALL

SELECT 'production_companies', COUNT(*)
FROM production_companies

UNION ALL

SELECT 'movie_actors', COUNT(*) FROM movie_actors

UNION ALL

SELECT 'movie_companies', COUNT(*) FROM movie_companies;




USE tmdb_relational_db;

SELECT
    title,
    vote_average,
    vote_count
FROM movies
WHERE vote_average IS NOT NULL
ORDER BY vote_average DESC, vote_count DESC
LIMIT 10;


SELECT
    title,
    revenue
FROM movies
WHERE revenue IS NOT NULL
ORDER BY revenue DESC
LIMIT 10;


SELECT
    a.actor_id,
    a.name AS actor_name,
    COUNT(m.movie_id) AS movie_count,
    ROUND(AVG(m.vote_average), 2) AS average_rating
FROM actors AS a
JOIN movie_actors AS ma
    ON a.actor_id = ma.actor_id
JOIN movies AS m
    ON ma.movie_id = m.movie_id
GROUP BY a.actor_id, a.name
ORDER BY movie_count DESC, actor_name ASC, a.actor_id ASC
LIMIT 10;


SELECT
    pc.company_id,
    pc.name AS company_name,
    COUNT(m.movie_id) AS movie_count
FROM production_companies AS pc
JOIN movie_companies AS mc
    ON pc.company_id = mc.company_id
JOIN movies AS m
    ON mc.movie_id = m.movie_id
GROUP BY pc.company_id, pc.name
ORDER BY movie_count DESC, company_name ASC, pc.company_id ASC
LIMIT 10;


SELECT
    pc.company_id,
    pc.name AS company_name,
    COUNT(m.revenue) AS movies_with_revenue,
    ROUND(AVG(m.revenue), 2) AS average_revenue
FROM production_companies AS pc
JOIN movie_companies AS mc
    ON pc.company_id = mc.company_id
JOIN movies AS m
    ON mc.movie_id = m.movie_id
WHERE m.revenue IS NOT NULL
GROUP BY pc.company_id, pc.name
ORDER BY average_revenue DESC, pc.company_id ASC
LIMIT 10;


SELECT
    title,
    budget,
    revenue,
    revenue - budget AS estimated_profit
FROM movies
WHERE budget > 0
    AND revenue > 0
ORDER BY estimated_profit DESC
LIMIT 10;


SELECT
    title,
    budget,
    revenue,
    ROUND(
        ((revenue - budget) / budget) * 100,
        2
    ) AS roi_percentage
FROM movies
WHERE budget > 0
    AND revenue > 0
ORDER BY roi_percentage DESC
LIMIT 10;


