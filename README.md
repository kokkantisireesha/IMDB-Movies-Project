# IMDB Movies Database Analysis (MySQL)

This project explores and analyzes an IMDb movies and directors relational database (`project_movie_database`) using **MySQL**. It covers fundamental to intermediate SQL querying techniques including filtering, aggregations, sorting, subqueries, and table joins.

## Database Schema

The database `project_movie_database` consists of two primary tables:
* **`movies`**: Stores movie details such as `uid`, `original_title`, `release_date`, `popularity`, `revenue`, `vote_average`, and `director_id`.
* **`directors`**: Stores director details such as `id`, `name`, and `gender`.

## Key Questions Answered

The SQL script (`imdb movie project.sql`) answers 13 analytical questions across three categories:

1. **Data Exploration & Filtering**
   * Retrieve complete records from the `movies` and `directors` tables.
   * Filter specific directors (`James Cameron`, `Luc Besson`, `John Woo`) and search by name patterns (`LIKE 'S%'`).
   * Count total movies in the dataset and count female directors (`gender = 1`).
   * Identify the 10th female director ordered by ID using `LIMIT` with offset.

2. **Ranking & Subquery Analysis**
   * Identify the top 3 most popular movies by `popularity` score.
   * Find the highest-rated movie(s) released since January 1, 2000 using a `MAX(vote_average)` subquery.

3. **Relational Joins & Aggregations**
   * Join `movies` and `directors` on `director_id = id` to find the top 3 highest-grossing (most bankable) movies along with their directors.
   * List all movies directed by Brenda Chapman.
   * Rank directors by total movie count (`COUNT` + `GROUP BY`) to find the most prolific director.
   * Rank directors by cumulative box-office revenue (`SUM` + `GROUP BY`) to find the most bankable director.

## Tools & SQL Concepts Used

* **Database:** MySQL
* **Concepts:** `SELECT`, `WHERE`, `IN`, `LIKE`, `COUNT`, `SUM`, `MAX`, `GROUP BY`, `ORDER BY`, `LIMIT`, `INNER JOIN`, and Subqueries.

## How to Run

1. Import or set up the `project_movie_database` schema in MySQL Workbench or MySQL CLI.
2. Open `imdb movie project.sql`.
3. Execute the script to view query results.
