USE tmdb_relational_db;

DELIMITER $$

CREATE PROCEDURE sp_top_rated_movies(
    IN p_limit INT
)
BEGIN
    SELECT
        title,
        vote_average,
        vote_count
    FROM v_movie_performance
    WHERE vote_average IS NOT NULL
    ORDER BY vote_average DESC, vote_count DESC
    LIMIT p_limit;
END $$

DELIMITER ;



DELIMITER $$

CREATE PROCEDURE sp_top_actors(
    IN p_limit INT
)
BEGIN
    SELECT
        actor_name,
        movie_count,
        average_rating
    FROM v_actor_performance
    ORDER BY movie_count DESC, actor_name ASC, actor_id ASC
    LIMIT p_limit;
END $$

DELIMITER ;



DELIMITER $$

CREATE PROCEDURE sp_top_companies(
    IN p_limit INT
)
BEGIN
    SELECT
        company_name,
        movie_count,
        movies_with_revenue,
        average_revenue
    FROM v_company_performance
    ORDER BY movie_count DESC, company_name ASC, company_id ASC
    LIMIT p_limit;
END $$

DELIMITER ;


DELIMITER $$

CREATE PROCEDURE sp_top_profitable_movies(
    IN p_limit INT
)
BEGIN
    SELECT
        title,
        budget,
        revenue,
        estimated_profit,
        roi_percentage
    FROM v_movie_financials
    ORDER BY estimated_profit DESC
    LIMIT p_limit;
END $$

DELIMITER ;



SHOW PROCEDURE STATUS
WHERE Db = 'tmdb_relational_db';