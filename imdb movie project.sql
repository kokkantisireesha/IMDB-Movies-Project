USE project_movie_database;

SHOW TABLES;
USE project_movie_database;

SHOW TABLES;

SELECT * FROM movies;
SELECT * FROM directors;

-- (a) Can you get all data about movies
SELECT * FROM movies;

-- (b) How do you get all data about directors
SELECT * FROM directors;

-- (c)Check how many movies are present in IMDB
SELECT COUNT(*) AS total_movies FROM movies;

-- (d)find these three directors: James Cameron, Luc Besson, John Woo)
SELECT * FROM directors WHERE name IN ('James Cameron', 'Luc Besson', 'John Woo');

-- (e) Find all directors with names start with S
SELECT * FROM directors WHERE name LIKE 'S%';

-- (f) count female directors
SELECT COUNT(*) AS female_directors FROM directors WHERE gender = 1;

-- (g) find the name of the 10th first women directors
SELECT name
FROM directors WHERE gender = 1 ORDER BY id ASC LIMIT 9, 1;

-- (h)what are the 3 most popular movies
SELECT original_title, popularity FROM movies
ORDER BY popularity DESC LIMIT 3;

-- (i)what are the 3 most bankable movies
SELECT m.original_title, d.name AS director_name, m.revenue
FROM movies INNER JOIN directors d ON m.director_id = d.id
ORDER BY m.revenue DESC
LIMIT 3;
  
-- (j)what is the most awarded average vote since the january 1st, 2000?
SELECT * FROM movies WHERE release_date >= '2000-01-01'
AND vote_average = (SELECT MAX(vote_average) FROM movies WHERE release_date >= '2000-01-01'
);

-- (k) Which movie(s) were directed by Brenda Chapman
SELECT m.original_title , d.name
FROM movies m INNER JOIN directors d ON m.director_id = d.id
WHERE d.name like '%Brenda Chapman%';

-- (l) which director made the most movies
-- with limit
SELECT d.name, COUNT(m.uid) AS total_movies
FROM directors d
JOIN movies m
ON d.id = m.director_id
GROUP BY d.id, d.name
ORDER BY total_movies DESC limit 1;

-- without limit
SELECT d.name, COUNT(m.uid) AS total_movies
FROM directors d
JOIN movies m
ON d.id = m.director_id
GROUP BY d.id, d.name
ORDER BY total_movies DESC;

-- (m)which director is the most bankable
-- with limit
SELECT d.name AS director_name,
SUM(m.revenue) AS total_revenue
FROM directors d
JOIN movies m
ON d.id = m.director_id
GROUP BY d.id, d.name
ORDER BY total_revenue DESC limit 1;

-- without limit
SELECT d.name AS director_name,
SUM(m.revenue) AS total_revenue
FROM directors d
JOIN movies m
ON d.id = m.director_id
GROUP BY d.id, d.name
ORDER BY total_revenue DESC;


