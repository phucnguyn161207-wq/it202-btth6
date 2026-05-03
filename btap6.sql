CREATE DATABASE CineMagic;
USE CineMagic;

CREATE TABLE movies(
    id VARCHAR(10) PRIMARY KEY,
    title VARCHAR(150) NOT NULL,
    duration_minutes INT CHECK(duration_minutes > 0),
    age_restriction INT DEFAULT 0 CHECK(age_restriction IN (0,13,16,18))
);

CREATE TABLE rooms(
    id VARCHAR(10) PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    max_seats INT CHECK(max_seats > 0),
    status VARCHAR(20) DEFAULT 'active' CHECK(status IN ('active','maintenance'))
);

CREATE TABLE showtimes(
    id VARCHAR(10) PRIMARY KEY,
    movie_id VARCHAR(10),
    room_id VARCHAR(10),
    show_time DATETIME,
    ticket_price DECIMAL(10,2) CHECK(ticket_price >= 0),
    FOREIGN KEY(movie_id) REFERENCES movies(id),
    FOREIGN KEY(room_id) REFERENCES rooms(id)
);

CREATE TABLE bookings(
    id VARCHAR(10) PRIMARY KEY,
    showtime_id VARCHAR(10),
    customer_name VARCHAR(100) NOT NULL,
    phone VARCHAR(20),
    booking_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY(showtime_id) REFERENCES showtimes(id)
);

INSERT INTO movies
VALUES
('M001','Avengers',120,13),
('M002','Conan',90,0),
('M003','John Wick',110,18),
('M004','Frozen',95,0),
('M005','Batman',130,16);

INSERT INTO rooms
VALUES
('R001','Phong 1',100,'active'),
('R002','Phong 2',80,'active'),
('R003','Phong 3',120,'maintenance'),
('R004','Phong 4',60,'active'),
('R005','Phong 5',150,'active');

INSERT INTO showtimes
VALUES
('S001','M001','R001','2026-07-30 18:00:00',90000),
('S002','M002','R002','2026-07-30 19:00:00',70000),
('S003','M003','R001','2026-07-30 20:00:00',120000),
('S004','M004','R004','2026-07-30 17:00:00',60000),
('S005','M005','R005','2026-07-30 21:00:00',100000);

INSERT INTO bookings
VALUES
('B001','S001','Nguyen Van A','0987654321','2026-07-30'),
('B002','S002','Tran Van B',NULL,'2026-07-30'),
('B003','S003','Le Van C','0987654322','2026-07-30'),
('B004','S004','Pham Van D',NULL,'2026-07-30'),
('B005','S005','Hoang Van E','0987654323','2026-07-30');

SET SQL_SAFE_UPDATES = 0;
UPDATE showtimes s, movies m
SET s.ticket_price = s.ticket_price * 1.1
WHERE s.movie_id = m.id
AND m.age_restriction = 18;

DELETE FROM bookings
WHERE phone IS NULL;

SELECT *
FROM movies
WHERE age_restriction >= 13;

SELECT *
FROM showtimes
WHERE room_id = 'R001';

SELECT 
b.customer_name,
m.title,
s.show_time
FROM bookings b, showtimes s, movies m
WHERE b.showtime_id = s.id
AND s.movie_id = m.id;

SELECT m.title, r.name
FROM movies m, showtimes s, rooms r
WHERE m.id = s.movie_id
AND s.room_id = r.id
AND r.status = 'active';

INSERT INTO movies
VALUES
('M006','Fast & Furious',115,13),
('M007','The Nun',100,18),
('M008','Doraemon Movie',95,0),
('M009','Spider Man',120,13);

INSERT INTO rooms
VALUES
('R006','Phong 6',90,'active'),
('R007','Phong 7',70,'maintenance'),
('R008','Phong 8',110,'active');

INSERT INTO showtimes
VALUES
('S006','M006','R006','2026-08-01 18:00:00',90000),
('S007','M007','R008','2026-08-01 20:00:00',120000),
('S008','M008','R001','2026-08-01 17:00:00',70000),
('S009','M009','R002','2026-08-01 19:00:00',95000),
('S010','M006','R004','2026-08-01 21:00:00',100000);

INSERT INTO bookings
VALUES
('B006','S006','Nguyen Van F','0981111111','2026-08-01'),
('B007','S007','Tran Van G','0982222222','2026-08-01'),
('B008','S008','Le Van H','0983333333','2026-08-01'),
('B009','S009','Pham Van I','0984444444','2026-08-01'),
('B010','S010','Hoang Van K','0985555555','2026-08-01'),
('B011','S006','Nguyen Van L','0986666666','2026-08-01'),
('B012','S007','Tran Van M','0987777777','2026-08-01'),
('B013','S008','Le Van N','0988888888','2026-08-01'),
('B014','S009','Pham Van O','0989999999','2026-08-01'),
('B015','S010','Hoang Van P','0900000000','2026-08-01');

SET SQL_SAFE_UPDATES = 0;
UPDATE rooms
SET status = 'maintenance'
WHERE id = 'R001';

UPDATE showtimes
SET room_id = 'R002'
WHERE room_id = 'R001';

DELETE FROM bookings
WHERE phone = '0987654321';

DELETE b
FROM bookings b, showtimes s
WHERE b.showtime_id = s.id
AND s.movie_id = 'M003';

DELETE FROM showtimes
WHERE movie_id = 'M003';

DELETE FROM movies
WHERE id = 'M003';