use data_science;
select * from netflix_titles limit 10;
DESCRIBE netflix_titles;
SELECT COUNT(*) AS total_records
FROM netflix_titles;
SELECT
    SUM(CASE WHEN title IS NULL OR TRIM(title) = '' THEN 1 ELSE 0 END) AS missing_title,
    SUM(CASE WHEN director IS NULL OR TRIM(director) = '' THEN 1 ELSE 0 END) AS missing_director,
    SUM(CASE WHEN country IS NULL OR TRIM(country) = '' THEN 1 ELSE 0 END) AS missing_country,
    SUM(CASE WHEN rating IS NULL OR TRIM(rating) = '' THEN 1 ELSE 0 END) AS missing_rating
FROM netflix_titles;
SELECT show_id, COUNT(*) AS total
FROM netflix_titles
GROUP BY show_id
HAVING COUNT(*) > 1;
SELECT type, COUNT(*) AS total
FROM netflix_titles
GROUP BY type;
SELECT country, COUNT(*) AS total_content
FROM netflix_titles
WHERE country IS NOT NULL
GROUP BY country
ORDER BY total_content DESC
LIMIT 10;
SELECT title, type, release_year
FROM netflix_titles
ORDER BY release_year DESC
LIMIT 10;
SELECT title, release_year
FROM netflix_titles
WHERE type = 'Movie'
AND release_year > 2020
ORDER BY release_year DESC;
SELECT rating, COUNT(*) AS total
FROM netflix_titles
WHERE rating IS NOT NULL
GROUP BY rating
ORDER BY total DESC;
SELECT director, COUNT(*) AS total_titles
FROM netflix_titles
WHERE director IS NOT NULL
GROUP BY director
ORDER BY total_titles DESC
LIMIT 10;
SELECT listed_in, COUNT(*) AS total
FROM netflix_titles
WHERE listed_in IS NOT NULL
GROUP BY listed_in
ORDER BY total DESC
LIMIT 10;
SELECT release_year, COUNT(*) AS total
FROM netflix_titles
GROUP BY release_year
ORDER BY release_year DESC;
SELECT
    YEAR(STR_TO_DATE(date_added, '%M %d, %Y')) AS added_year,
    COUNT(*) AS total_added
FROM netflix_titles
WHERE date_added IS NOT NULL
GROUP BY added_year
ORDER BY added_year;
SELECT
    AVG(CAST(REPLACE(duration, ' min', '') AS DECIMAL(10,2))) AS average_minutes
FROM netflix_titles
WHERE type = 'Movie'
AND duration LIKE '%min';
SELECT title, duration
FROM netflix_titles
WHERE type = 'Movie'
AND duration LIKE '%min'
ORDER BY CAST(REPLACE(duration, ' min', '') AS UNSIGNED) DESC
LIMIT 10;
SELECT title, duration
FROM netflix_titles
WHERE type = 'TV Show'
AND duration LIKE '%Season%'
ORDER BY CAST(REPLACE(REPLACE(duration, ' Seasons', ''), ' Season', '') AS UNSIGNED) DESC
LIMIT 10;
SELECT title, type, release_year
FROM netflix_titles
WHERE country LIKE '%India%'
ORDER BY release_year DESC;
SELECT release_year, COUNT(*) AS total
FROM netflix_titles
WHERE release_year BETWEEN 2015 AND 2020
GROUP BY release_year
ORDER BY release_year;
SELECT
    type,
    COUNT(*) AS total,
    ROUND(COUNT(*) * 100.0 /
    (SELECT COUNT(*) FROM netflix_titles), 2) AS percentage
FROM netflix_titles
GROUP BY type;
SELECT
    YEAR(STR_TO_DATE(date_added, '%M %d, %Y')) AS added_year,
    type,
    COUNT(*) AS total
FROM netflix_titles
WHERE date_added IS NOT NULL
GROUP BY added_year, type
ORDER BY added_year, type;
SELECT title, type, release_year
FROM netflix_titles
WHERE title LIKE '%Love%';
SELECT show_id, title, type
FROM netflix_titles
WHERE director IS NULL OR TRIM(director) = '';
SELECT
    country,
    SUM(CASE WHEN type = 'Movie' THEN 1 ELSE 0 END) AS total_movies,
    SUM(CASE WHEN type = 'TV Show' THEN 1 ELSE 0 END) AS total_tv_shows
FROM netflix_titles
WHERE country IS NOT NULL
GROUP BY country
ORDER BY total_movies DESC
LIMIT 10;
SELECT title, type, release_year
FROM netflix_titles
WHERE release_year < 2000
ORDER BY release_year ASC;
