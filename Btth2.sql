CREATE TABLE movies (
    id INT PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(255),
    duration_minutes INT,
    age_restriction INT
);

CREATE TABLE rooms (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(50),
    max_seats INT,
    status VARCHAR(20)
);

CREATE TABLE showtimes (
    id INT PRIMARY KEY AUTO_INCREMENT,
    movie_id INT,
    room_id INT,
    show_time DATETIME,
    ticket_price DECIMAL(10, 2),
    FOREIGN KEY (movie_id) REFERENCES movies(id),
    FOREIGN KEY (room_id) REFERENCES rooms(id)
);

CREATE TABLE bookings (
    id INT PRIMARY KEY AUTO_INCREMENT,
    showtime_id INT,
    customer_name VARCHAR(100),
    phone VARCHAR(20),
    booking_date DATETIME,
    FOREIGN KEY (showtime_id) REFERENCES showtimes(id)
);

INSERT INTO movies (title, duration_minutes, age_restriction) VALUES
('Avengers: Secret Wars', 150, 13),
('Kung Fu Panda 4', 94, 0),
('Deadpool & Wolverine', 120, 18),
('Dune: Part Two', 166, 16);

INSERT INTO rooms (name, max_seats, status) VALUES
('Phòng 1 - IMAX', 200, 'active'),
('Phòng 2 - 3D', 150, 'active'),
('Phòng 3 - Standard', 100, 'maintenance');

INSERT INTO showtimes (movie_id, room_id, show_time, ticket_price) VALUES
(1, 1, '2026-05-01 09:00:00', 120000),
(2, 2, '2026-05-01 10:00:00', 90000),
(3, 1, '2026-05-01 14:00:00', 150000),
(4, 2, '2026-05-01 15:30:00', 130000),
(1, 1, '2026-05-01 19:00:00', 150000);

INSERT INTO bookings (showtime_id, customer_name, phone, booking_date) VALUES
(1, 'Bùi Minh Hiếu - n25dtcn020', '0901234567', '2026-05-01 08:00:00'),
(1, 'Nguyễn Văn Minh Tín', '0912345678', '2026-05-01 08:10:00'),
(2, 'Lâm Nhựt Hải Đăng', '0923456789', '2026-05-01 08:15:00'),
(2, 'Huỳnh Hồ Đỉnh Khoa', '0934567890', '2026-05-01 08:20:00'),
(3, 'Lê Hải Nguyên', '0945678901', '2026-05-01 08:30:00'),
(3, 'Nguyễn Phát Đạt', '0956789012', '2026-05-01 08:45:00'),
(4, 'Phạm Việt Thành', '0967890123', '2026-05-01 09:00:00'),
(4, 'Trần Duy', '0978901234', '2026-05-01 09:10:00'),
(5, 'Nguyễn Thanh Tùng', '0989012345', '2026-05-01 09:30:00'),
(5, 'Lê Thị Thu', '0990123456', '2026-05-01 10:00:00');