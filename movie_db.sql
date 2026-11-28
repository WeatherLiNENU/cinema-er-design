SHOW DATABASES;
CREATE DATABASE IF NOT EXISTS cinema
DEFAULT CHARACTER SET utf8mb4;

USE cinema;
CREATE TABLE movie (
    movie_ID INT PRIMARY KEY,
    title VARCHAR(100) NOT NULL,
    type VARCHAR(50),
    runtime INT,
    release_date DATE,
    director VARCHAR(50),
    starring VARCHAR(200)
);

CREATE TABLE customer (
    c_ID INT PRIMARY KEY,
    name VARCHAR(50) NOT NULL,
    phone VARCHAR(20)
);


CREATE TABLE hall (
    hall_ID INT PRIMARY KEY,
    mode VARCHAR(30),
    capacity INT,
    location VARCHAR(100)
);

CREATE TABLE schedule (
    schedule_ID INT PRIMARY KEY,
    date DATE NOT NULL,
    time TIME NOT NULL,
    price DECIMAL(8,2),
    number INT,
    movie_ID INT NOT NULL,
    hall_ID INT NOT NULL,

    FOREIGN KEY (movie_ID)
        REFERENCES movie(movie_ID),

    FOREIGN KEY (hall_ID)
        REFERENCES hall(hall_ID)
);

CREATE TABLE ticket (
    ticket_ID INT PRIMARY KEY,
    seat_num VARCHAR(20) NOT NULL,
    c_ID INT NOT NULL,
    schedule_ID INT NOT NULL,

    FOREIGN KEY (c_ID)
        REFERENCES customer(c_ID),

    FOREIGN KEY (schedule_ID)
        REFERENCES schedule(schedule_ID),

    UNIQUE (schedule_ID, seat_num)
);

SHOW TABLES;


SELECT
    TABLE_NAME,
    COLUMN_NAME,
    REFERENCED_TABLE_NAME,
    REFERENCED_COLUMN_NAME
FROM information_schema.KEY_COLUMN_USAGE
WHERE TABLE_SCHEMA = 'cinema'
AND REFERENCED_TABLE_NAME IS NOT NULL;

