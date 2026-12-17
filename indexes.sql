USE tmdb_relational_db;

SHOW INDEX FROM movies;
SHOW INDEX FROM actors;
SHOW INDEX FROM production_companies;
SHOW INDEX FROM movie_actors;
SHOW INDEX FROM movie_companies;

CREATE INDEX idx_movies_rating
ON movies (vote_average DESC, vote_count DESC);

CREATE INDEX idx_movies_revenue
ON movies (revenue DESC);

CREATE INDEX idx_movies_budget
ON movies (budget);

SHOW INDEX FROM movies;

EXPLAIN
SELECT
    title,
    vote_average,
    vote_count
FROM movies
WHERE vote_average IS NOT NULL
ORDER BY vote_average DESC, vote_count DESC
LIMIT 10;

