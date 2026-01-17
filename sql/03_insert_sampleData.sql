USE bookmyshow;

INSERT INTO Theatre (theatre_name, location, city) VALUES
('PVR Inorbit', 'Hitech City, Madhapur', 'Hyderabad'),
('AMB Cinemas', 'Gachibowli', 'Hyderabad'),
('INOX GVK One', 'Banjara Hills', 'Hyderabad'),
('Cinepolis Mantra Mall', 'Attapur', 'Hyderabad'),
('PVR Phoenix', 'Whitefield', 'Bangalore'),
('PVR Select City Walk', 'Saket', 'Delhi');

SELECT 'Theatres inserted' AS Status, COUNT(*) AS Count FROM Theatre;

INSERT INTO Movie (movie_name, language, genre, duration_minutes, rating, release_date) VALUES
('Pushpa 2: The Rule', 'Telugu', 'Action/Drama', 200, 'UA', '2024-12-05'),
('Mufasa: The Lion King', 'English', 'Animation/Adventure', 118, 'U', '2024-12-20'),
('Game Changer', 'Telugu', 'Action/Thriller', 164, 'UA', '2025-01-10'),
('Daaku Maharaaj', 'Telugu', 'Action', 155, 'A', '2025-01-12'),
('Avengers: Endgame', 'English', 'Action/Sci-Fi', 181, 'UA', '2019-04-26'),
('Salaar', 'Telugu', 'Action', 175, 'A', '2023-12-22'),
('Jawan', 'Hindi', 'Action/Thriller', 169, 'UA', '2023-09-07'),
('Pathaan', 'Hindi', 'Action/Thriller', 146, 'UA', '2023-01-25');

SELECT 'Movies inserted' AS Status, COUNT(*) AS Count FROM Movie;

INSERT INTO Screen (theatre_id, screen_name, total_seats) VALUES

(1, 'Audi 1', 200),
(1, 'Audi 2', 150),
(1, 'Audi 3', 180),
(1, 'Audi 4', 120),

(2, 'Screen 1', 220),
(2, 'Screen 2', 160),
(2, 'Screen 3', 180),

(3, 'Hall 1', 250),
(3, 'Hall 2', 200),
(3, 'Hall 3', 170),

(4, 'Screen A', 140),
(4, 'Screen B', 130);

SELECT 'Screens inserted' AS Status, COUNT(*) AS Count FROM Screen;

INSERT INTO `Show` (movie_id, screen_id, show_date, show_time, base_price) VALUES

(1, 1, '2026-01-18', '09:30:00', 250.00),
(1, 1, '2026-01-18', '13:00:00', 300.00),
(1, 1, '2026-01-18', '16:30:00', 300.00),
(1, 1, '2026-01-18', '20:00:00', 350.00),


(2, 2, '2026-01-18', '10:00:00', 280.00),
(2, 2, '2026-01-18', '14:30:00', 320.00),
(2, 2, '2026-01-18', '19:00:00', 350.00),


(3, 3, '2026-01-18', '11:00:00', 270.00),
(3, 3, '2026-01-18', '15:30:00', 310.00),
(3, 3, '2026-01-18', '21:00:00', 340.00),


(4, 4, '2026-01-18', '10:30:00', 260.00),
(4, 4, '2026-01-18', '18:00:00', 320.00),


(1, 5, '2026-01-18', '10:30:00', 260.00),
(1, 5, '2026-01-18', '14:00:00', 290.00),
(1, 5, '2026-01-18', '18:30:00', 330.00),
(1, 5, '2026-01-18', '22:00:00', 350.00),

(1, 1, '2026-01-19', '09:30:00', 250.00),
(1, 1, '2026-01-19', '13:00:00', 300.00),
(2, 2, '2026-01-19', '10:00:00', 280.00),
(3, 3, '2026-01-19', '11:00:00', 270.00),


(5, 8, '2026-01-20', '12:00:00', 300.00),
(6, 9, '2026-01-20', '15:30:00', 320.00),


(1, 1, '2026-01-21', '09:30:00', 250.00),
(2, 2, '2026-01-22', '10:00:00', 280.00),
(3, 3, '2026-01-23', '11:00:00', 270.00),
(4, 4, '2026-01-24', '10:30:00', 260.00);

SELECT 'Shows inserted' AS Status, COUNT(*) AS Count FROM `Show`;


INSERT INTO Seat (screen_id, seat_row, seat_number, seat_type) VALUES
(1, 'A', 1, 'Premium'), (1, 'A', 2, 'Premium'), (1, 'A', 3, 'Premium'), 
(1, 'A', 4, 'Premium'), (1, 'A', 5, 'Premium'),
(1, 'B', 1, 'Premium'), (1, 'B', 2, 'Premium'), (1, 'B', 3, 'Premium'), 
(1, 'B', 4, 'Premium'), (1, 'B', 5, 'Premium');


INSERT INTO Seat (screen_id, seat_row, seat_number, seat_type) VALUES
(1, 'C', 1, 'Normal'), (1, 'C', 2, 'Normal'), (1, 'C', 3, 'Normal'), 
(1, 'C', 4, 'Normal'), (1, 'C', 5, 'Normal'), (1, 'C', 6, 'Normal'),
(1, 'D', 1, 'Normal'), (1, 'D', 2, 'Normal'), (1, 'D', 3, 'Normal'), 
(1, 'D', 4, 'Normal'), (1, 'D', 5, 'Normal'), (1, 'D', 6, 'Normal'),
(1, 'E', 1, 'Normal'), (1, 'E', 2, 'Normal'), (1, 'E', 3, 'Normal'), 
(1, 'E', 4, 'Normal'), (1, 'E', 5, 'Normal'), (1, 'E', 6, 'Normal'),
(1, 'F', 1, 'Normal'), (1, 'F', 2, 'Normal'), (1, 'F', 3, 'Normal'), 
(1, 'F', 4, 'Normal'), (1, 'F', 5, 'Normal'), (1, 'F', 6, 'Normal');

INSERT INTO Seat (screen_id, seat_row, seat_number, seat_type) VALUES
(1, 'G', 1, 'Recliner'), (1, 'G', 2, 'Recliner'), (1, 'G', 3, 'Recliner'), 
(1, 'G', 4, 'Recliner');

SELECT 'Seats inserted' AS Status, COUNT(*) AS Count FROM Seat;


INSERT INTO User (user_name, email, phone) VALUES
('Rajesh Kumar', 'rajesh.kumar@example.com', '9876543210'),
('Priya Sharma', 'priya.sharma@example.com', '9876543211'),
('Amit Patel', 'amit.patel@example.com', '9876543212'),
('Sneha Reddy', 'sneha.reddy@example.com', '9876543213'),
('Vikram Singh', 'vikram.singh@example.com', '9876543214'),
('Ananya Das', 'ananya.das@example.com', '9876543215'),
('Karthik Rao', 'karthik.rao@example.com', '9876543216'),
('Divya Menon', 'divya.menon@example.com', '9876543217');

SELECT 'Users inserted' AS Status, COUNT(*) AS Count FROM User;


INSERT INTO Booking (user_id, show_id, seat_id, booking_date, status, amount_paid, payment_id) VALUES
(1, 1, 1, '2026-01-17 10:30:00', 'Confirmed', 250.00, 'PAY_001'),
(1, 1, 2, '2026-01-17 10:30:00', 'Confirmed', 250.00, 'PAY_001'),
(2, 1, 3, '2026-01-17 11:00:00', 'Confirmed', 250.00, 'PAY_002'),
(3, 2, 11, '2026-01-17 14:30:00', 'Confirmed', 300.00, 'PAY_003'),
(4, 5, 1, '2026-01-17 16:00:00', 'Confirmed', 280.00, 'PAY_004'),
(5, 3, 15, '2026-01-17 18:00:00', 'Confirmed', 300.00, 'PAY_005'),
(6, 4, 20, '2026-01-17 19:30:00', 'Cancelled', 350.00, 'PAY_006'),
(7, 6, 25, '2026-01-18 09:00:00', 'Confirmed', 270.00, 'PAY_007'),
(8, 7, 30, '2026-01-18 10:15:00', 'Confirmed', 310.00, 'PAY_008');

SELECT 'Bookings inserted' AS Status, COUNT(*) AS Count FROM Booking;

SELECT '========== DATA INSERTION SUMMARY ==========' AS '';
SELECT 'Theatres' AS Table_Name, COUNT(*) AS Row_Count FROM Theatre
UNION ALL
SELECT 'Movies', COUNT(*) FROM Movie
UNION ALL
SELECT 'Screens', COUNT(*) FROM Screen
UNION ALL
SELECT 'Shows', COUNT(*) FROM `Show`
UNION ALL
SELECT 'Seats', COUNT(*) FROM Seat
UNION ALL
SELECT 'Users', COUNT(*) FROM User
UNION ALL
SELECT 'Bookings', COUNT(*) FROM Booking;

SELECT 'Sample data inserted successfully!' AS Status;