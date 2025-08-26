# Netflix Rating Project

## One-line summary
A dbt-centered analytics project built on the MovieLens ml-32m dataset that demonstrates my application of dbt - a modern open-source data engineer tools (combined with layered modeling, testing, documentation, macros) to produce analyst-ready marts for streaming/content-business questions.


## Why this project (business value)
This project shows how to turn raw event-level rating data into actionable business metrics used by content strategy, acquisitions and editorial teams. Example business outcomes:
- Identify "hidden gems" (high average rating but low rating volume) to inform promotional pushes.
- Surface under-served genres to guide acquisitions and production decisions.
- Provide a canonical movies dimension and a ratings fact table to power dashboards and experimentation.

## Business Context

In the analytic world, nothing is more important than knowing how to use data to answer business questions accuratelly, timely, and practically. In the competitive landscape of streaming services, understanding user preferences and content performance is crucial. This project aims to answer key business questions such as:

- Which genres or themes are underrepresented in our library compared to user demand?
- What are the "hidden gems" (high average ratings with low volume of ratings)?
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

The data is transformed and organized into several layers, using DBT:

1. **Raw Layer**: Contains the original CSV files - uploaded from
2. **Staging Layer**: Transforms raw data into a more usable format. Mostly rename and change type/format!
   - `stg_movies.sql`: Staging model for movies.
   - `stg_ratings.sql`: Staging model for ratings.
   - `stg_tags.sql`: Staging model for tags.
   - `stg_genome_scores.sql`: Staging model for genome scores.
3. **Intermediate Layer**: Aggregates and prepares data for mart layers by joining/aggregating logic!
   - `int_movie_metrics.sql`: Intermediate metrics for movies.
   - `int_genome_aggregates.sql`: Aggregated genome data.
4. **Marts Layer**: Final models for reporting and analysis.
   - `dim_movies.sql`: Dimension table for movies.
   - `fct_movie_ratings.sql`: Fact table for movie ratings.

### DBT Set-up
1) Create a Python venv and install dbt:
```bash
python -m venv dbt-learn
source dbt-learn/bin/activate 
pip install "dbt-core==1.*" dbt-snowflake
```

2) Configure your Snowflake profile (~/.dbt/profiles.yml):
```yaml
# Here is my example: ~/.dbt/profiles.yml
netflix_rating_project:
  target: dev
  outputs:
    dev:
      type: snowflake
      account: <your_account>
      user: <your_user>
      password: {{ env_var('SNOWFLAKE_PASSWORD') }}
      role: <your_role>
      database: <your_database>
      warehouse: <your_warehouse>
      schema: <your_schema>
      threads: 4
      client_session_keep_alive: False
```
Those set up would be tied to [dbt_prokect.yaml](dbt_project.yml) here as for the project would point directly to use the credentials and role to connect and have access for Snowflake.

3) Run the project:
- Install packages: ```dbt deps```(if used)
- Run models: ```dbt run``` ( or ```dbt run --select **model_node_path**```)
- Run tests: ```dbt test ```
- Generate docs: ```dbt docs generate && dbt docs serve```

4) Macro
- I see macro in dbt as a function ```def()`` in Python. In my code, I created and leverage the macro function [bayesian_average](macros/stats.sql) into the calculation of weighted average rating for [mart_movies_bayes_scores](models/mart/mart_movies_bayes_scores.sql)

#### Summary for core modeling decisions (explainable to non-technical stakeholders)
- Layered modeling (staging → intermediate → marts)
  - Staging: one-to-one cleaning with raw sources — makes debugging easy.
  - Intermediate: compute features and aggregations used across marts.
  - Marts: business-facing tables (dimension + fact), optimized for BI.


# Next steps & suggestions to improve repo
- Will add some visualization
- This project is to apply dbt on data analysis only
- Because of the scrope of the project, we might not see the powerful scalability and monitoring power of DBT, but imagine we have 100+ tables and need 1000+ nodes/models, I believe at this case, dbt's modurarity, DRY, and macro woudl do their jobs better.
- Any feedback or suggestion is much appreciated!



