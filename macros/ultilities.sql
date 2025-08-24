-- This file contains utility macros for the Netflix Rating Project.

{% macro calculate_average_rating(rating_column) %}
    -- This macro calculates the average rating from a specified rating column.
    SELECT 
        AVG({{ rating_column }}) AS average_rating
    FROM 
        {{ ref('stg_ratings') }}
{% endmacro %}

{% macro count_unique_movies() %}
    -- This macro counts the number of unique movies in the dataset.
    SELECT 
        COUNT(DISTINCT movieId) AS unique_movie_count
    FROM 
        {{ ref('stg_movies') }}
{% endmacro %}

{% macro get_top_rated_movies(limit=10) %}
    -- This macro retrieves the top-rated movies based on average ratings.
    SELECT 
        movieId, 
        AVG(rating) AS average_rating
    FROM 
        {{ ref('stg_ratings') }}
    GROUP BY 
        movieId
    ORDER BY 
        average_rating DESC
    LIMIT {{ limit }}
{% endmacro %}

{% macro get_genre_distribution() %}
    -- This macro retrieves the distribution of genres in the movie dataset.
    SELECT 
        genre, 
        COUNT(*) AS movie_count
    FROM 
        {{ ref('stg_movies') }}
    CROSS JOIN 
        UNNEST(string_to_array(genres, '|')) AS genre
    GROUP BY 
        genre
    ORDER BY 
        movie_count DESC
{% endmacro %}