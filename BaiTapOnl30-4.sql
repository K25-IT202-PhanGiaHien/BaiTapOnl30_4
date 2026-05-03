CREATE DATABASE cine_magic;
USE cine_magic;

CREATE TABLE movies(
	id INT PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    duration_minutes INT CHECK (duration_minutes > 0),
    age_restriction INT CHECK (age_restriction IN (0, 13, 16, 18))
);

CREATE TABLE rooms(
	 room_id INT PRIMARY KEY,
     room_name VARCHAR(100) UNIQUE NOT NULL,
     max_seats INT CHECK (max_seats > 0),
     room_status VARCHAR(20) DEFAULT 'active' CHECK (room_status IN ('active', 'maintenance')) 
);

CREATE TABLE showtimes (
    id INT PRIMARY KEY,
    movie_id INT,
    room_id INT,
    show_time DATETIME NOT NULL,
    ticket_price DECIMAL(10,2) CHECK (ticket_price >= 0),
    FOREIGN KEY (movie_id) REFERENCES movies(id),
    FOREIGN KEY (room_id) REFERENCES rooms(room_id)
);

CREATE TABLE bookings (
    id INT PRIMARY KEY,
    showtime_id INT,
    customer_name VARCHAR(100) NOT NULL,
    phone VARCHAR(20),
    booking_date DATE NOT NULL,
    FOREIGN KEY (showtime_id) REFERENCES showtimes(id)
);