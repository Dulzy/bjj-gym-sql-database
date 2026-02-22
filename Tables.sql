-- BJJ Gym SQL Database

DROP DATABASE IF EXISTS bjj_gym;
CREATE DATABASE bjj_gym;
USE bjj_gym;

CREATE TABLE members (
    member_id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    birth_date DATE NOT NULL,
    phone_number VARCHAR(20) NOT NULL,
    belt_level ENUM('White', 'Gray', 'Yellow', 'Orange', 'Green', 'Blue', 'Purple', 'Brown', 'Black') NOT NULL,
    sign_up_date DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE trainers (
    trainer_id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    belt_level ENUM('Blue', 'Purple', 'Brown', 'Black') NOT NULL,
    birth_date DATE NOT NULL,
    phone_number VARCHAR(20) NOT NULL,
    position ENUM('Professor', 'Coach') NOT NULL
);

CREATE TABLE classes (
    class_id INT AUTO_INCREMENT PRIMARY KEY,
    class_day ENUM('Monday', 'Tuesday', 'Wednesday', 'Thursday', 'Friday', 'Saturday', 'Sunday') NOT NULL,
    class_time TIME NOT NULL,
    class_type ENUM('Beginner Gi', 'Beginner No Gi', 'Advanced Gi', 'Advanced No Gi', 'Open Mat', 'Open Mat Gi', 'Kids Gi', 'Kids No Gi') NOT NULL,
    trainer_id INT NOT NULL,
    CONSTRAINT fk_classes_trainer
        FOREIGN KEY (trainer_id) REFERENCES trainers(trainer_id)
);

CREATE TABLE payments (
    payment_id INT AUTO_INCREMENT PRIMARY KEY,
    member_id INT NOT NULL,
    payment_date DATE NOT NULL,
    payment_method ENUM('Cash', 'Card') NOT NULL,
    amount DECIMAL(10,2) NOT NULL,
    recurring_payment BOOLEAN NOT NULL,
    CONSTRAINT chk_payment_amount CHECK (amount >= 0),
    CONSTRAINT fk_payments_member
        FOREIGN KEY (member_id) REFERENCES members(member_id)
);

CREATE TABLE attendance (
    attendance_id INT AUTO_INCREMENT PRIMARY KEY,
    member_id INT NOT NULL,
    class_id INT NOT NULL,
    attendance_date DATE NOT NULL,
    CONSTRAINT fk_attendance_member
        FOREIGN KEY (member_id) REFERENCES members(member_id),
    CONSTRAINT fk_attendance_class
        FOREIGN KEY (class_id) REFERENCES classes(class_id),
    CONSTRAINT uq_member_class_date UNIQUE (member_id, class_id, attendance_date)
);
