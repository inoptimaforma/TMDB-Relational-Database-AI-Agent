USE tmdb_relational_db;

CREATE OR REPLACE VIEW v_movie_performance AS
SELECT
    movie_id,
    title,
    release_date,
    vote_average,
    vote_count,
    revenue
FROM movies;


CREATE OR REPLACE VIEW v_actor_performance AS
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
GROUP BY a.actor_id, a.name;


CREATE OR REPLACE VIEW v_company_performance AS
SELECT
    pc.company_id,
    pc.name AS company_name,
    COUNT(m.movie_id) AS movie_count,
    COUNT(m.revenue) AS movies_with_revenue,
    ROUND(AVG(m.revenue), 2) AS average_revenue
FROM production_companies AS pc
JOIN movie_companies AS mc
    ON pc.company_id = mc.company_id
JOIN movies AS m
    ON mc.movie_id = m.movie_id
GROUP BY pc.company_id, pc.name;


CREATE OR REPLACE VIEW v_movie_financials AS
SELECT
    movie_id,
    title,
    budget,
    revenue,
    revenue - budget AS estimated_profit,
    ROUND(
        ((revenue - budget) / budget) * 100,
        2
    ) AS roi_percentage
FROM movies
WHERE budget > 0
    AND revenue > 0;
    
    
SHOW FULL TABLES
WHERE Table_type = 'VIEW';