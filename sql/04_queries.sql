USE bookmyshow;

SELECT 
    t.theatre_name AS 'Theatre Name',
    t.location AS 'Location',
    t.city AS 'City',
    m.movie_name AS 'Movie',
    m.language AS 'Language',
    m.duration_minutes AS 'Duration (mins)',
    m.rating AS 'Rating',
    sc.screen_name AS 'Screen',
    s.show_date AS 'Date',
    TIME_FORMAT(s.show_time, '%h:%i %p') AS 'Show Time',
    CONCAT('₹', s.base_price) AS 'Price',
    s.show_id AS 'Show ID'
FROM 
    `Show` s
    INNER JOIN Screen sc ON s.screen_id = sc.screen_id
    INNER JOIN Theatre t ON sc.theatre_id = t.theatre_id
    INNER JOIN Movie m ON s.movie_id = m.movie_id
WHERE 
    t.theatre_id = 1  
    AND s.show_date = '2026-01-18'
ORDER BY 
    s.show_time, sc.screen_name;

SELECT 
    t.theatre_name AS 'Theatre Name',
    m.movie_name AS 'Movie',
    m.language AS 'Language',
    sc.screen_name AS 'Screen',
    TIME_FORMAT(s.show_time, '%h:%i %p') AS 'Show Time',
    CONCAT('₹', s.base_price) AS 'Price'
FROM 
    `Show` s
    INNER JOIN Screen sc ON s.screen_id = sc.screen_id
    INNER JOIN Theatre t ON sc.theatre_id = t.theatre_id
    INNER JOIN Movie m ON s.movie_id = m.movie_id
WHERE 
    t.theatre_name = 'PVR Inorbit'
    AND s.show_date = '2026-01-18'
ORDER BY 
    s.show_time, sc.screen_name;


SET @theatre_id = 1;
SET @show_date = '2026-01-18';

SELECT 
    t.theatre_name AS 'Theatre Name',
    t.location AS 'Location',
    m.movie_name AS 'Movie',
    m.language AS 'Language',
    m.genre AS 'Genre',
    m.duration_minutes AS 'Duration (mins)',
    sc.screen_name AS 'Screen',
    DATE_FORMAT(s.show_date, '%W, %M %d, %Y') AS 'Date',
    TIME_FORMAT(s.show_time, '%h:%i %p') AS 'Show Time',
    CONCAT('₹', FORMAT(s.base_price, 2)) AS 'Price',
    s.show_id AS 'Show ID'
FROM 
    `Show` s
    INNER JOIN Screen sc ON s.screen_id = sc.screen_id
    INNER JOIN Theatre t ON sc.theatre_id = t.theatre_id
    INNER JOIN Movie m ON s.movie_id = m.movie_id
WHERE 
    t.theatre_id = @theatre_id
    AND s.show_date = @show_date
ORDER BY 
    s.show_time, sc.screen_name;


SELECT 
    m.movie_name AS 'Movie',
    m.language AS 'Language',
    GROUP_CONCAT(
        CONCAT(sc.screen_name, ' - ', TIME_FORMAT(s.show_time, '%h:%i %p'))
        ORDER BY s.show_time
        SEPARATOR ' | '
    ) AS 'Show Timings'
FROM 
    `Show` s
    INNER JOIN Screen sc ON s.screen_id = sc.screen_id
    INNER JOIN Theatre t ON sc.theatre_id = t.theatre_id
    INNER JOIN Movie m ON s.movie_id = m.movie_id
WHERE 
    t.theatre_id = 1
    AND s.show_date = '2026-01-18'
GROUP BY 
    m.movie_id, m.movie_name, m.language
ORDER BY 
    m.movie_name;