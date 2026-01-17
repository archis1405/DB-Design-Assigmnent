USE bookmyshow;

-- Query 1: Get available seats for a specific show
SELECT 
    CONCAT(s.seat_row, s.seat_number) AS 'Seat',
    s.seat_type AS 'Type',
    'Available' AS 'Status'
FROM 
    Seat s
    INNER JOIN Screen sc ON s.screen_id = sc.screen_id
    INNER JOIN `Show` sh ON sc.screen_id = sh.screen_id
WHERE 
    sh.show_id = 1
    AND s.seat_id NOT IN (
        SELECT seat_id 
        FROM Booking 
        WHERE show_id = 1 AND status = 'Confirmed'
    )
ORDER BY 
    s.seat_row, s.seat_number;


-- Query 2: Get all shows for next 7 days at a theatre
SET @theatre_id = 1;
SET @start_date = '2026-01-18';

SELECT 
    DATE_FORMAT(s.show_date, '%W, %b %d') AS 'Date',
    m.movie_name AS 'Movie',
    m.language AS 'Language',
    sc.screen_name AS 'Screen',
    TIME_FORMAT(s.show_time, '%h:%i %p') AS 'Time',
    CONCAT('₹', s.base_price) AS 'Price'
FROM 
    `Show` s
    INNER JOIN Screen sc ON s.screen_id = sc.screen_id
    INNER JOIN Movie m ON s.movie_id = m.movie_id
WHERE 
    sc.theatre_id = @theatre_id
    AND s.show_date BETWEEN @start_date AND DATE_ADD(@start_date, INTERVAL 7 DAY)
ORDER BY 
    s.show_date, s.show_time;


-- Query 3: Get booking history for a user
SELECT 
    b.booking_id AS 'Booking ID',
    m.movie_name AS 'Movie',
    t.theatre_name AS 'Theatre',
    sc.screen_name AS 'Screen',
    DATE_FORMAT(s.show_date, '%b %d, %Y') AS 'Show Date',
    TIME_FORMAT(s.show_time, '%h:%i %p') AS 'Show Time',
    CONCAT(st.seat_row, st.seat_number) AS 'Seat',
    st.seat_type AS 'Seat Type',
    CONCAT('₹', b.amount_paid) AS 'Amount Paid',
    b.status AS 'Status',
    DATE_FORMAT(b.booking_date, '%b %d, %Y %h:%i %p') AS 'Booked On'
FROM 
    Booking b
    INNER JOIN User u ON b.user_id = u.user_id
    INNER JOIN `Show` s ON b.show_id = s.show_id
    INNER JOIN Movie m ON s.movie_id = m.movie_id
    INNER JOIN Screen sc ON s.screen_id = sc.screen_id
    INNER JOIN Theatre t ON sc.theatre_id = t.theatre_id
    INNER JOIN Seat st ON b.seat_id = st.seat_id
WHERE 
    u.user_id = 1
ORDER BY 
    b.booking_date DESC;

-- Query 4: Get theatre occupancy statistics

SELECT 
    t.theatre_name AS 'Theatre',
    COUNT(DISTINCT s.show_id) AS 'Total Shows',
    COUNT(b.booking_id) AS 'Total Bookings',
    CONCAT('₹', FORMAT(COALESCE(SUM(b.amount_paid), 0), 2)) AS 'Total Revenue',
    CONCAT('₹', FORMAT(COALESCE(AVG(b.amount_paid), 0), 2)) AS 'Avg Ticket Price'
FROM 
    Theatre t
    INNER JOIN Screen sc ON t.theatre_id = sc.theatre_id
    INNER JOIN `Show` s ON sc.screen_id = s.screen_id
    LEFT JOIN Booking b ON s.show_id = b.show_id AND b.status = 'Confirmed'
WHERE 
    s.show_date = '2026-01-18'
GROUP BY 
    t.theatre_id, t.theatre_name
ORDER BY 
    SUM(b.amount_paid) DESC;


-- Query 5: Most popular movies by bookings
SELECT 
    m.movie_name AS 'Movie',
    m.language AS 'Language',
    COUNT(b.booking_id) AS 'Total Bookings',
    CONCAT('₹', FORMAT(COALESCE(SUM(b.amount_paid), 0), 2)) AS 'Total Revenue',
    COUNT(DISTINCT s.show_id) AS 'Number of Shows'
FROM 
    Movie m
    INNER JOIN `Show` s ON m.movie_id = s.movie_id
    LEFT JOIN Booking b ON s.show_id = b.show_id AND b.status = 'Confirmed'
GROUP BY 
    m.movie_id, m.movie_name, m.language
ORDER BY 
    COUNT(b.booking_id) DESC
LIMIT 10;

-- Query 6: Find shows with available seats

SELECT 
    t.theatre_name AS 'Theatre',
    m.movie_name AS 'Movie',
    sc.screen_name AS 'Screen',
    DATE_FORMAT(s.show_date, '%b %d') AS 'Date',
    TIME_FORMAT(s.show_time, '%h:%i %p') AS 'Time',
    sc.total_seats - COALESCE(COUNT(b.booking_id), 0) AS 'Available Seats',
    CONCAT('₹', s.base_price) AS 'Price'
FROM 
    `Show` s
    INNER JOIN Screen sc ON s.screen_id = sc.screen_id
    INNER JOIN Theatre t ON sc.theatre_id = t.theatre_id
    INNER JOIN Movie m ON s.movie_id = m.movie_id
    LEFT JOIN Booking b ON s.show_id = b.show_id AND b.status = 'Confirmed'
WHERE 
    s.show_date >= CURDATE()
GROUP BY 
    s.show_id, t.theatre_name, m.movie_name, sc.screen_name, 
    s.show_date, s.show_time, sc.total_seats, s.base_price
HAVING 
    COALESCE(COUNT(b.booking_id), 0) < sc.total_seats
ORDER BY 
    s.show_date, s.show_time;

-- Query 7: Revenue report by date
SELECT 
    DATE_FORMAT(s.show_date, '%W, %M %d, %Y') AS 'Date',
    COUNT(DISTINCT s.show_id) AS 'Total Shows',
    COUNT(b.booking_id) AS 'Total Bookings',
    CONCAT('₹', FORMAT(COALESCE(SUM(b.amount_paid), 0), 2)) AS 'Total Revenue',
    CONCAT('₹', FORMAT(COALESCE(AVG(b.amount_paid), 0), 2)) AS 'Avg Ticket Price'
FROM 
    `Show` s
    LEFT JOIN Booking b ON s.show_id = b.show_id AND b.status = 'Confirmed'
WHERE 
    s.show_date BETWEEN '2026-01-18' AND '2026-01-24'
GROUP BY 
    s.show_date
ORDER BY 
    s.show_date;


SELECT 
    s.seat_row AS 'Row',
    GROUP_CONCAT(
        CONCAT(
            s.seat_number, 
            IF(b.booking_id IS NOT NULL, '(X)', '(O)')
        )
        ORDER BY s.seat_number
        SEPARATOR ' | '
    ) AS 'Seats'
FROM 
    Seat s
    INNER JOIN Screen sc ON s.screen_id = sc.screen_id
    INNER JOIN `Show` sh ON sc.screen_id = sh.screen_id
    LEFT JOIN Booking b ON s.seat_id = b.seat_id AND b.show_id = sh.show_id AND b.status = 'Confirmed'
WHERE 
    sh.show_id = 1
GROUP BY 
    s.seat_row
ORDER BY 
    s.seat_row;
    COUNT(DISTINCT s.show_id) DESC;


-- Query 10: Theatre performance comparison
SELECT 
    t.theatre_name AS 'Theatre',
    t.city AS 'City',
    COUNT(DISTINCT sc.screen_id) AS 'Screens',
    SUM(sc.total_seats) AS 'Total Capacity',
    COUNT(DISTINCT s.show_id) AS 'Shows Scheduled',
    COUNT(b.booking_id) AS 'Tickets Sold',
    CONCAT('₹', FORMAT(COALESCE(SUM(b.amount_paid), 0), 2)) AS 'Revenue',
    CONCAT(
        ROUND(
            (COUNT(b.booking_id) * 100.0) / NULLIF(SUM(sc.total_seats), 0), 
            2
        ), 
        '%'
    ) AS 'Occupancy Rate'
FROM 
    Theatre t
    LEFT JOIN Screen sc ON t.theatre_id = sc.theatre_id
    LEFT JOIN `Show` s ON sc.screen_id = s.screen_id AND s.show_date = '2026-01-18'
    LEFT JOIN Booking b ON s.show_id = b.show_id AND b.status = 'Confirmed'
GROUP BY 
    t.theatre_id, t.theatre_name, t.city
ORDER BY 
    SUM(b.amount_paid) DESC;

-- Query 11: Prime time vs non-prime time analysis

SELECT 
    CASE 
        WHEN HOUR(s.show_time) BETWEEN 18 AND 23 THEN 'Prime Time (6 PM - 11 PM)'
        WHEN HOUR(s.show_time) BETWEEN 12 AND 17 THEN 'Afternoon (12 PM - 5 PM)'
        ELSE 'Morning (Before 12 PM)'
    END AS 'Time Slot',
    COUNT(DISTINCT s.show_id) AS 'Total Shows',
    COUNT(b.booking_id) AS 'Bookings',
    CONCAT('₹', FORMAT(COALESCE(AVG(b.amount_paid), 0), 2)) AS 'Avg Price',
    CONCAT('₹', FORMAT(COALESCE(SUM(b.amount_paid), 0), 2)) AS 'Total Revenue'
FROM 
    `Show` s
    LEFT JOIN Booking b ON s.show_id = b.show_id AND b.status = 'Confirmed'
WHERE 
    s.show_date BETWEEN '2026-01-18' AND '2026-01-24'
GROUP BY 
    CASE 
        WHEN HOUR(s.show_time) BETWEEN 18 AND 23 THEN 'Prime Time (6 PM - 11 PM)'
        WHEN HOUR(s.show_time) BETWEEN 12 AND 17 THEN 'Afternoon (12 PM - 5 PM)'
        ELSE 'Morning (Before 12 PM)'
    END
ORDER BY 
    SUM(b.amount_paid) DESC;

-- Query 12: Seat type popularity and revenue
SELECT 
    st.seat_type AS 'Seat Type',
    COUNT(DISTINCT st.seat_id) AS 'Total Seats',
    COUNT(b.booking_id) AS 'Bookings',
    CONCAT('₹', FORMAT(COALESCE(SUM(b.amount_paid), 0), 2)) AS 'Revenue',
    CONCAT('₹', FORMAT(COALESCE(AVG(b.amount_paid), 0), 2)) AS 'Avg Price',
    CONCAT(
        ROUND(
            (COUNT(b.booking_id) * 100.0) / NULLIF(COUNT(DISTINCT st.seat_id), 0),
            2
        ),
        '%'
    ) AS 'Utilization Rate'
FROM 
    Seat st
    LEFT JOIN Booking b ON st.seat_id = b.seat_id AND b.status = 'Confirmed'
    LEFT JOIN `Show` s ON b.show_id = s.show_id AND s.show_date = '2026-01-18'
GROUP BY 
    st.seat_type
ORDER BY 
    SUM(b.amount_paid) DESC;

-- Query 13: User activity summary
SELECT 
    u.user_name AS 'User',
    u.email AS 'Email',
    COUNT(b.booking_id) AS 'Total Bookings',
    COUNT(CASE WHEN b.status = 'Confirmed' THEN 1 END) AS 'Confirmed',
    COUNT(CASE WHEN b.status = 'Cancelled' THEN 1 END) AS 'Cancelled',
    CONCAT('₹', FORMAT(SUM(CASE WHEN b.status = 'Confirmed' THEN b.amount_paid ELSE 0 END), 2)) AS 'Total Spent',
    DATE_FORMAT(MAX(b.booking_date), '%b %d, %Y') AS 'Last Booking'
FROM 
    User u
    LEFT JOIN Booking b ON u.user_id = b.user_id
GROUP BY 
    u.user_id, u.user_name, u.email
ORDER BY 
    SUM(CASE WHEN b.status = 'Confirmed' THEN b.amount_paid ELSE 0 END) DESC;

-- =====================================================
-- Query 14: Find similar show timings across theatres
-- =====================================================
SELECT 
    m.movie_name AS 'Movie',
    TIME_FORMAT(s.show_time, '%h:%i %p') AS 'Time',
    GROUP_CONCAT(
        CONCAT(t.theatre_name, ' - ', sc.screen_name)
        ORDER BY t.theatre_name
        SEPARATOR ' | '
    ) AS 'Available At'
FROM 
    `Show` s
    INNER JOIN Movie m ON s.movie_id = m.movie_id
    INNER JOIN Screen sc ON s.screen_id = sc.screen_id
    INNER JOIN Theatre t ON sc.theatre_id = t.theatre_id
WHERE 
    s.show_date = '2026-01-18'
    AND m.movie_id = 1  -- Pushpa 2
GROUP BY 
    m.movie_id, m.movie_name, s.show_time
ORDER BY 
    s.show_time;

-- =====================================================
-- Query 15: Booking trends by day of week
-- =====================================================
SELECT 
    DAYNAME(s.show_date) AS 'Day',
    COUNT(DISTINCT s.show_id) AS 'Shows',
    COUNT(b.booking_id) AS 'Bookings',
    CONCAT('₹', FORMAT(COALESCE(SUM(b.amount_paid), 0), 2)) AS 'Revenue',
    CONCAT(
        ROUND(
            (COUNT(b.booking_id) * 100.0) / NULLIF(COUNT(DISTINCT s.show_id), 0),
            2
        )
    ) AS 'Avg Bookings per Show'
FROM 
    `Show` s
    LEFT JOIN Booking b ON s.show_id = b.show_id AND b.status = 'Confirmed'
WHERE 
    s.show_date BETWEEN '2026-01-18' AND '2026-01-31'
GROUP BY 
    DAYNAME(s.show_date), DAYOFWEEK(s.show_date)
ORDER BY 
    DAYOFWEEK(s.show_date);

    ((sc.total_seats - COUNT(b.booking_id)) * 100.0) / sc.total_seats ASC;

-- Query 17: Language-wise movie distribution

SELECT 
    m.language AS 'Language',
    COUNT(DISTINCT m.movie_id) AS 'Movies',
    COUNT(DISTINCT s.show_id) AS 'Total Shows',
    COUNT(b.booking_id) AS 'Bookings',
    CONCAT('₹', FORMAT(COALESCE(SUM(b.amount_paid), 0), 2)) AS 'Revenue'
FROM 
    Movie m
    LEFT JOIN `Show` s ON m.movie_id = s.movie_id
    LEFT JOIN Booking b ON s.show_id = b.show_id AND b.status = 'Confirmed'
GROUP BY 
    m.language
ORDER BY 
    SUM(b.amount_paid) DESC;

-- Query 18: Cancelled bookings analysis

SELECT 
    u.user_name AS 'User',
    m.movie_name AS 'Movie',
    t.theatre_name AS 'Theatre',
    DATE_FORMAT(s.show_date, '%b %d, %Y') AS 'Show Date',
    TIME_FORMAT(s.show_time, '%h:%i %p') AS 'Show Time',
    CONCAT('₹', b.amount_paid) AS 'Amount',
    DATE_FORMAT(b.booking_date, '%b %d, %Y %h:%i %p') AS 'Cancelled On'
FROM 
    Booking b
    INNER JOIN User u ON b.user_id = u.user_id
    INNER JOIN `Show` s ON b.show_id = s.show_id
    INNER JOIN Movie m ON s.movie_id = m.movie_id
    INNER JOIN Screen sc ON s.screen_id = sc.screen_id
    INNER JOIN Theatre t ON sc.theatre_id = t.theatre_id
WHERE 
    b.status = 'Cancelled'
ORDER BY 
    b.booking_date DESC;


-- Query 19: Peak hours for bookings
SELECT 
    HOUR(b.booking_date) AS 'Hour',
    CONCAT(HOUR(b.booking_date), ':00 - ', HOUR(b.booking_date), ':59') AS 'Time Range',
    COUNT(b.booking_id) AS 'Bookings Made',
    CONCAT('₹', FORMAT(SUM(b.amount_paid), 2)) AS 'Revenue'
FROM 
    Booking b
WHERE 
    b.status = 'Confirmed'
    AND DATE(b.booking_date) = '2026-01-17'
GROUP BY 
    HOUR(b.booking_date)
ORDER BY 
    COUNT(b.booking_id) DESC;

-- Query 20: Complete show details with all information
SELECT 
    s.show_id AS 'Show ID',
    t.theatre_name AS 'Theatre',
    t.location AS 'Location',
    t.city AS 'City',
    sc.screen_name AS 'Screen',
    sc.total_seats AS 'Capacity',
    m.movie_name AS 'Movie',
    m.language AS 'Language',
    m.genre AS 'Genre',
    m.duration_minutes AS 'Duration',
    m.rating AS 'Certification',
    DATE_FORMAT(s.show_date, '%W, %M %d, %Y') AS 'Date',
    TIME_FORMAT(s.show_time, '%h:%i %p') AS 'Time',
    CONCAT('₹', s.base_price) AS 'Price',
    COUNT(b.booking_id) AS 'Booked Seats',
    sc.total_seats - COUNT(b.booking_id) AS 'Available Seats',
    CONCAT(
        ROUND(
            (COUNT(b.booking_id) * 100.0) / sc.total_seats,1),
        '%'
    ) AS 'Occupancy'
FROM 
    `Show` s
    INNER JOIN Screen sc ON s.screen_id = sc.screen_id
    INNER JOIN Theatre t ON sc.theatre_id = t.theatre_id
    INNER JOIN Movie m ON s.movie_id = m.movie_id
    LEFT JOIN Booking b ON s.show_id = b.show_id AND b.status = 'Confirmed'
WHERE 
    s.show_date = '2026-01-18'
    AND t.theatre_id = 1
GROUP BY 
    s.show_id, t.theatre_name, t.location, t.city, sc.screen_name, 
    sc.total_seats, m.movie_name, m.language, m.genre, 
    m.duration_minutes, m.rating, s.show_date, s.show_time, s.base_price
ORDER BY 
    s.show_time;