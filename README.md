# Netflix Rating Project

## Overview

The Netflix Rating Project is designed to analyze and derive insights from the MovieLens ml-32m dataset, focusing on user ratings, movie metadata, and tagging. This project leverages dbt (data build tool) to transform raw data into a structured format suitable for analysis, enabling data analysts and business stakeholders to make informed decisions based on the data. As mentioned, the project is used to learn more about how I learned and applied DBT into the "near" real-world projects !!!

## Business Context

In the analytic world, nothing is more important than knowing how to use data to answer business questions accuratelly, timely, and practically. In the competitive landscape of streaming services, understanding user preferences and content performance is crucial. This project aims to answer key business questions such as:

- Which genres or themes are underrepresented in our library compared to user demand?
- What are the "hidden gems" (high average ratings with low volume of ratings)?
- How do user re-ratings change over time, indicating shifts in viewer sentiment?
- What is the rating distribution by release year, and how does it reflect recency or nostalgia bias?

By addressing these questions, stakeholders can enhance content strategy, improve user engagement, and optimize the overall viewing experience.

## Understanding the Database

### Data Sources

The project utilizes the following core CSV files from the MovieLens dataset ( Please refer to [DataSource](https://www.kaggle.com/datasets/rishitjavia/netflix-movie-rating-dataset/data)):

- **movies.csv**: Contains one row per movie with title and pipe-separated genres.
- **ratings.csv**: Event-level user ratings with epoch timestamps; users may re-rate the same movie.
- **tags.csv**: Free-text tagging events that provide behavioral insights.
- **links.csv**: External IDs for movies.
- **genome-tags.csv**: Defines a controlled vocabulary for tags.
- **genome-scores.csv**: Provides weighted associations between movies and genome tags.

To move forward with any technology analyses, analysts have to understand the data well, or at least at a certain level. Therefore, I have created an ERD using dbdiagram.io to visualize the database more intuitively for analysts to understand:

![ERD screenshot](image/ERD%20screenshot.png)

### Data Structure

The data is organized into several layers:

1. **Raw Layer**: Contains the original CSV files.
2. **Staging Layer**: Transforms raw data into a more usable format.
   - `stg_movies.sql`: Staging model for movies.
   - `stg_ratings.sql`: Staging model for ratings.
   - `stg_tags.sql`: Staging model for tags.
   - `stg_genome_scores.sql`: Staging model for genome scores.
3. **Intermediate Layer**: Aggregates and prepares data for analysis.
   - `int_movie_metrics.sql`: Intermediate metrics for movies.
   - `int_genome_aggregates.sql`: Aggregated genome data.
4. **Marts Layer**: Final models for reporting and analysis.
   - `dim_movies.sql`: Dimension table for movies.
   - `fct_movie_ratings.sql`: Fact table for movie ratings.

### Validation and Integrity Checks

Before modeling, the following checks are performed:

- Validate uniqueness of `movies.movieId` and `genome-tags.tagId`.
- Enforce composite uniqueness on `genome-scores (movieId, tagId)`.
- Check referential integrity from `ratings`, `tags`, and `genome-scores` back to `movies` and `genome-tags`.
- Confirm that relevance in `genome-scores` lies within [0,1].

## Leveraging dbt

### Getting Started with dbt

1. **Installation**: Ensure dbt is installed in your environment.
2. **Profiles Configuration**: Configure your `profiles.yml` to connect to your data warehouse.
3. **Project Initialization**: Run `dbt init .` to set up the project structure.
4. **Running Models**: Use the command `dbt run --select path:models/intermediate` to execute models in the intermediate layer.

### Testing and Documentation

- **Testing**: Use the `tests/model_tests.yml` file to define tests for your models, ensuring data quality.
- **Documentation**: Generate documentation using `dbt docs generate` and view it with `dbt docs serve`.

## Conclusion

The Netflix Rating Project provides a comprehensive framework for analyzing user ratings and movie metadata using dbt. By understanding the data and leveraging dbt's capabilities, stakeholders can derive actionable insights that drive content strategy and enhance user engagement. This project serves as a valuable resource for recruiters and individuals looking to learn about dbt and its application in data engineering and analytics.