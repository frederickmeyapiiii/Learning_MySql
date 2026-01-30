CREATE DATABASE educore;
USE educore;

CREATE TABLE users (
       id INT AUTO_INCREMENT PRIMARY KEY,
       nom VARCHAR(100) NOT NULL,
       email VARCHAR(250)  NOT NULL UNIQUE,
       create_at TIMESTAMP NOT NULL DEFAULT current_timestamp
); -- Creation de la table users

CREATE TABLE  courses (
	   id INT AUTO_INCREMENT PRIMARY KEY,
       titre VARCHAR(150) NOT NULL,
       prix DECIMAL(10,2) NOT NULL,
       CONSTRAINT check_prix CHECK (prix > 0)
); -- Creation de la table courses

CREATE TABLE enrollments (
		id INT AUTO_INCREMENT PRIMARY KEY,
        user_id INT NOT NULL,
        course_id INT NOT NULL,
        progress INT NOT NULL DEFAULT 0,
        FOREIGN KEY (user_id) REFERENCES users(id),
        FOREIGN KEY (course_id) REFERENCES courses(id),
        CONSTRAINT check_enrollment_progress CHECK (progress BETWEEN 0 AND 100)
); -- Creation de la table enrollments

CREATE TABLE payments (
    id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    amount DECIMAL(10, 2) NOT NULL,
    paid_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(id)
); -- Creation de la table paiement 

