CREATE DATABASE IF NOT EXISTS academia_asistencia CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE academia_asistencia;
SET FOREIGN_KEY_CHECKS=0;
DROP TABLE IF EXISTS attendance_records;
DROP TABLE IF EXISTS attendance_sessions;
DROP TABLE IF EXISTS students;
DROP TABLE IF EXISTS groups_academy;
DROP TABLE IF EXISTS profiles;
DROP TABLE IF EXISTS users;
SET FOREIGN_KEY_CHECKS=1;
CREATE TABLE users (
 id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
 username VARCHAR(50) NOT NULL UNIQUE,
 password_hash VARCHAR(255) NOT NULL,
 role ENUM('ADMIN','TEACHER') NOT NULL DEFAULT 'TEACHER',
 status ENUM('ACTIVE','INACTIVE') NOT NULL DEFAULT 'ACTIVE',
 last_login DATETIME NULL,
 created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;
CREATE TABLE profiles (
 id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
 user_id INT UNSIGNED NOT NULL UNIQUE,
 full_name VARCHAR(120) NOT NULL,
 email VARCHAR(120) NULL,
 CONSTRAINT fk_profile_user FOREIGN KEY(user_id) REFERENCES users(id) ON DELETE CASCADE
) ENGINE=InnoDB;
CREATE TABLE groups_academy (
 id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
 name VARCHAR(80) NOT NULL UNIQUE,
 course VARCHAR(100) NOT NULL,
 shift ENUM('MANANA','TARDE','NOCHE') NOT NULL DEFAULT 'MANANA',
 created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;
CREATE TABLE students (
 id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
 code VARCHAR(20) NOT NULL UNIQUE,
 full_name VARCHAR(140) NOT NULL,
 email VARCHAR(120) NULL,
 group_id INT UNSIGNED NULL,
 status ENUM('ACTIVE','INACTIVE','DELETED') NOT NULL DEFAULT 'ACTIVE',
 created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
 CONSTRAINT fk_student_group FOREIGN KEY(group_id) REFERENCES groups_academy(id) ON UPDATE CASCADE ON DELETE RESTRICT,
 INDEX idx_student_name(full_name), INDEX idx_student_group(group_id)
) ENGINE=InnoDB;
CREATE TABLE attendance_sessions (
 id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
 group_id INT UNSIGNED NOT NULL,
 attendance_date DATE NOT NULL,
 created_by INT UNSIGNED NOT NULL,
 created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
 UNIQUE KEY uq_group_date(group_id,attendance_date),
 CONSTRAINT fk_session_group FOREIGN KEY(group_id) REFERENCES groups_academy(id) ON DELETE RESTRICT,
 CONSTRAINT fk_session_user FOREIGN KEY(created_by) REFERENCES users(id) ON DELETE RESTRICT
) ENGINE=InnoDB;
CREATE TABLE attendance_records (
 id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
 session_id INT UNSIGNED NOT NULL,
 student_id INT UNSIGNED NOT NULL,
 status ENUM('PRESENT','LATE','ABSENT','JUSTIFIED') NOT NULL DEFAULT 'PRESENT',
 notes VARCHAR(250) NULL,
 created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
 UNIQUE KEY uq_session_student(session_id,student_id),
 CONSTRAINT fk_record_session FOREIGN KEY(session_id) REFERENCES attendance_sessions(id) ON DELETE CASCADE,
 CONSTRAINT fk_record_student FOREIGN KEY(student_id) REFERENCES students(id) ON DELETE RESTRICT
) ENGINE=InnoDB;
INSERT INTO users(username,password_hash,role) VALUES
('admin','$2y$12$aoXRkoNGWCwcelPY5852LOP2ULyTuocFkI0xKmJb0ZOWnLfC/2m2G','ADMIN'),
('docente','$2y$12$ox1KwP0tyoDdJFZEZut7yOeSsIRhaRX.Zfg3dpXlPxrtc8RJFGDpa','TEACHER');
INSERT INTO profiles(user_id,full_name,email) VALUES
(1,'Administrador Demo','admin@academia.test'),
(2,'Docente Demo','docente@academia.test');
INSERT INTO groups_academy(name,course,shift) VALUES
('ING-2027-A','Preparación Ingenierías','MANANA'),
('BIO-2027-A','Preparación Biomédicas','TARDE'),
('SOC-2027-A','Preparación Sociales','MANANA');
INSERT INTO students(code,full_name,email,group_id) VALUES
('ALU001','Andrea Quispe Mamani','andrea@example.test',1),
('ALU002','Bruno Flores Rojas','bruno@example.test',1),
('ALU003','Camila Torres Díaz','camila@example.test',1),
('ALU004','Diego Vargas León','diego@example.test',2),
('ALU005','Elena Mamani Choque','elena@example.test',2),
('ALU006','Fabio Salas Paredes','fabio@example.test',3),
('ALU007','Gabriela Ríos Huanca','gabriela@example.test',3);
