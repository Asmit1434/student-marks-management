-- ============================================================
-- Student Marks Management System - MySQL Database Schema
-- ============================================================
-- MySQL 8.0+ required
-- Run: mysql -u root < src/main/resources/schema.sql
-- ============================================================

CREATE DATABASE IF NOT EXISTS student_marks
    CHARACTER SET utf8mb4
    COLLATE utf8mb4_unicode_ci;

USE student_marks;

-- Disable foreign key checks for clean re-import
SET FOREIGN_KEY_CHECKS = 0;

DROP TABLE IF EXISTS feedback;
DROP TABLE IF EXISTS marks;
DROP TABLE IF EXISTS subjects;
DROP TABLE IF EXISTS courses;
DROP TABLE IF EXISTS teachers;
DROP TABLE IF EXISTS students;
DROP TABLE IF EXISTS users;

SET FOREIGN_KEY_CHECKS = 1;

-- ============================================================
-- USERS (authentication & role management)
-- ============================================================
CREATE TABLE users (
    user_id INT PRIMARY KEY AUTO_INCREMENT,
    username VARCHAR(50) UNIQUE NOT NULL,
    password VARCHAR(100) NOT NULL,
    role VARCHAR(20) NOT NULL,
    name VARCHAR(100) NOT NULL,
    INDEX idx_role (role)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- ============================================================
-- STUDENTS (linked to users via user_id)
-- ============================================================
CREATE TABLE students (
    student_id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT,
    enrollment_no VARCHAR(20) UNIQUE NOT NULL,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100),
    phone VARCHAR(15),
    enrollment_date DATE,
    FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE SET NULL,
    INDEX idx_user_id (user_id),
    INDEX idx_enrollment_no (enrollment_no)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- ============================================================
-- TEACHERS (linked to users via user_id)
-- ============================================================
CREATE TABLE teachers (
    teacher_id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT,
    name VARCHAR(100) NOT NULL,
    department VARCHAR(50),
    FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE SET NULL,
    INDEX idx_user_id (user_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- ============================================================
-- COURSES (assigned to a teacher)
-- ============================================================
CREATE TABLE courses (
    course_id INT PRIMARY KEY AUTO_INCREMENT,
    course_name VARCHAR(100) NOT NULL,
    description TEXT,
    teacher_id INT,
    FOREIGN KEY (teacher_id) REFERENCES teachers(teacher_id) ON DELETE SET NULL,
    INDEX idx_teacher_id (teacher_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- ============================================================
-- SUBJECTS (belong to a course)
-- ============================================================
CREATE TABLE subjects (
    subject_id INT PRIMARY KEY AUTO_INCREMENT,
    subject_name VARCHAR(100) NOT NULL,
    course_id INT,
    credits INT DEFAULT 3,
    FOREIGN KEY (course_id) REFERENCES courses(course_id) ON DELETE SET NULL,
    INDEX idx_course_id (course_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- ============================================================
-- MARKS (student scores per subject per exam)
-- ============================================================
CREATE TABLE marks (
    mark_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT,
    subject_id INT,
    marks_obtained DECIMAL(5,2),
    max_marks DECIMAL(5,2) DEFAULT 100,
    exam_type VARCHAR(50),
    exam_date DATE,
    FOREIGN KEY (student_id) REFERENCES students(student_id) ON DELETE CASCADE,
    FOREIGN KEY (subject_id) REFERENCES subjects(subject_id) ON DELETE CASCADE,
    INDEX idx_student_id (student_id),
    INDEX idx_subject_id (subject_id),
    INDEX idx_exam_type (exam_type)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- ============================================================
-- FEEDBACK (teacher<->student bidirectional feedback)
-- ============================================================
CREATE TABLE feedback (
    feedback_id INT PRIMARY KEY AUTO_INCREMENT,
    from_user_id INT NOT NULL,
    to_user_id INT NOT NULL,
    feedback_type VARCHAR(20) NOT NULL,
    subject VARCHAR(150) NOT NULL,
    message TEXT NOT NULL,
    rating INT,
    category VARCHAR(50),
    feedback_date DATE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (from_user_id) REFERENCES users(user_id) ON DELETE CASCADE,
    FOREIGN KEY (to_user_id) REFERENCES users(user_id) ON DELETE CASCADE,
    INDEX idx_from_user (from_user_id),
    INDEX idx_to_user (to_user_id),
    INDEX idx_feedback_type (feedback_type)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- ============================================================
-- DEMO DATA
-- ============================================================

-- Users (passwords are same as usernames for demo)
INSERT IGNORE INTO users (username, password, role, name) VALUES
('admin', '$2a$12$LJ3m4ys3GZvTzgBQzVYBPOtC/1QxPq4d3Hf1bGk7Yq3x8Vz9N5mXK', 'ADMIN', 'System Administrator'),
('teacher1', '$2a$12$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'TEACHER', 'John Smith'),
('teacher2', '$2a$12$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'TEACHER', 'Sarah Johnson'),
('student1', '$2a$12$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'STUDENT', 'Mike Wilson'),
('student2', '$2a$12$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'STUDENT', 'Emily Davis'),
('student3', '$2a$12$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'STUDENT', 'James Brown');

-- Students
INSERT IGNORE INTO students (user_id, enrollment_no, name, email, phone, enrollment_date) VALUES
(4, 'EN2024001', 'Mike Wilson', 'mike@email.com', '1234567890', '2024-01-15'),
(5, 'EN2024002', 'Emily Davis', 'emily@email.com', '1234567891', '2024-01-15'),
(6, 'EN2024003', 'James Brown', 'james@email.com', '1234567892', '2024-01-16');

-- Teachers
INSERT IGNORE INTO teachers (user_id, name, department) VALUES
(2, 'John Smith', 'Computer Science'),
(3, 'Sarah Johnson', 'Mathematics');

-- Courses
INSERT IGNORE INTO courses (course_name, description, teacher_id) VALUES
('Computer Science 101', 'Introduction to Programming', 1),
('Data Structures', 'Advanced Data Structures and Algorithms', 1),
('Mathematics 101', 'Basic Mathematics', 2);

-- Subjects
INSERT IGNORE INTO subjects (subject_name, course_id, credits) VALUES
('Programming Basics', 1, 4),
('Object Oriented Programming', 1, 4),
('Arrays and Lists', 2, 3),
('Trees and Graphs', 2, 3),
('Calculus', 3, 4),
('Linear Algebra', 3, 3);

-- Marks (72 records: 3 students x 6 subjects x 4 exam types)
INSERT IGNORE INTO marks (student_id, subject_id, marks_obtained, max_marks, exam_type, exam_date) VALUES
(1, 1, 85, 100, 'Midterm', '2024-03-15'),
(1, 2, 92, 100, 'Midterm', '2024-03-16'),
(1, 3, 78, 100, 'Midterm', '2024-03-17'),
(1, 4, 88, 100, 'Midterm', '2024-03-18'),
(1, 5, 95, 100, 'Midterm', '2024-03-19'),
(1, 6, 82, 100, 'Midterm', '2024-03-20'),
(2, 1, 90, 100, 'Midterm', '2024-03-15'),
(2, 2, 87, 100, 'Midterm', '2024-03-16'),
(2, 3, 92, 100, 'Midterm', '2024-03-17'),
(2, 4, 85, 100, 'Midterm', '2024-03-18'),
(2, 5, 75, 100, 'Midterm', '2024-03-19'),
(2, 6, 78, 100, 'Midterm', '2024-03-20'),
(3, 1, 75, 100, 'Midterm', '2024-03-15'),
(3, 2, 80, 100, 'Midterm', '2024-03-16'),
(3, 3, 68, 100, 'Midterm', '2024-03-17'),
(3, 4, 62, 100, 'Midterm', '2024-03-18'),
(3, 5, 38, 100, 'Midterm', '2024-03-19'),
(3, 6, 72, 100, 'Midterm', '2024-03-20'),
(1, 1, 92, 100, 'Final', '2024-05-20'),
(1, 2, 96, 100, 'Final', '2024-05-21'),
(1, 3, 85, 100, 'Final', '2024-05-22'),
(1, 4, 91, 100, 'Final', '2024-05-23'),
(1, 5, 98, 100, 'Final', '2024-05-24'),
(1, 6, 88, 100, 'Final', '2024-05-25'),
(2, 1, 93, 100, 'Final', '2024-05-20'),
(2, 2, 90, 100, 'Final', '2024-05-21'),
(2, 3, 96, 100, 'Final', '2024-05-22'),
(2, 4, 88, 100, 'Final', '2024-05-23'),
(2, 5, 80, 100, 'Final', '2024-05-24'),
(2, 6, 82, 100, 'Final', '2024-05-25'),
(3, 1, 78, 100, 'Final', '2024-05-20'),
(3, 2, 83, 100, 'Final', '2024-05-21'),
(3, 3, 72, 100, 'Final', '2024-05-22'),
(3, 4, 68, 100, 'Final', '2024-05-23'),
(3, 5, 42, 100, 'Final', '2024-05-24'),
(3, 6, 76, 100, 'Final', '2024-05-25'),
(1, 1, 95, 100, 'Assignment', '2024-02-28'),
(1, 2, 98, 100, 'Assignment', '2024-03-05'),
(1, 3, 90, 100, 'Assignment', '2024-03-08'),
(1, 4, 88, 100, 'Assignment', '2024-03-10'),
(1, 5, 92, 100, 'Assignment', '2024-03-10'),
(1, 6, 90, 100, 'Assignment', '2024-03-12'),
(2, 1, 88, 100, 'Assignment', '2024-02-28'),
(2, 2, 85, 100, 'Assignment', '2024-03-05'),
(2, 3, 94, 100, 'Assignment', '2024-03-08'),
(2, 4, 82, 100, 'Assignment', '2024-03-10'),
(2, 5, 78, 100, 'Assignment', '2024-03-10'),
(2, 6, 80, 100, 'Assignment', '2024-03-12'),
(3, 1, 70, 100, 'Assignment', '2024-02-28'),
(3, 2, 75, 100, 'Assignment', '2024-03-05'),
(3, 3, 65, 100, 'Assignment', '2024-03-08'),
(3, 4, 40, 100, 'Assignment', '2024-03-10'),
(3, 5, 35, 100, 'Assignment', '2024-03-10'),
(3, 6, 60, 100, 'Assignment', '2024-03-12'),
(1, 1, 98, 100, 'Quiz', '2024-02-10'),
(1, 2, 94, 100, 'Quiz', '2024-02-12'),
(1, 3, 88, 100, 'Quiz', '2024-02-15'),
(1, 4, 91, 100, 'Quiz', '2024-02-18'),
(1, 5, 96, 100, 'Quiz', '2024-02-18'),
(1, 6, 93, 100, 'Quiz', '2024-02-20'),
(2, 1, 90, 100, 'Quiz', '2024-02-10'),
(2, 2, 86, 100, 'Quiz', '2024-02-12'),
(2, 3, 84, 100, 'Quiz', '2024-02-15'),
(2, 4, 82, 100, 'Quiz', '2024-02-18'),
(2, 5, 77, 100, 'Quiz', '2024-02-18'),
(2, 6, 79, 100, 'Quiz', '2024-02-20'),
(3, 1, 72, 100, 'Quiz', '2024-02-10'),
(3, 2, 68, 100, 'Quiz', '2024-02-12'),
(3, 3, 45, 100, 'Quiz', '2024-02-15'),
(3, 4, 30, 100, 'Quiz', '2024-02-18'),
(3, 5, 55, 100, 'Quiz', '2024-02-18'),
(3, 6, 48, 100, 'Quiz', '2024-02-20');

-- Feedback (teacher<->student)
INSERT IGNORE INTO feedback (from_user_id, to_user_id, feedback_type, subject, message, rating, category, feedback_date) VALUES
(2, 4, 'TEACHER_TO_STUDENT', 'Excellent Programming Skills', 'Mike shows strong aptitude for programming. His assignment submissions are consistently top-quality. Keep up the great work!', 5, 'Academic', '2024-04-10'),
(2, 5, 'TEACHER_TO_STUDENT', 'Good Performance in Data Structures', 'Emily demonstrates solid understanding of data structures. She actively participates in class discussions and her problem-solving skills are improving.', 4, 'Academic', '2024-04-11'),
(2, 6, 'TEACHER_TO_STUDENT', 'Needs Improvement in Programming', 'James should focus more on practice problems and attend extra help sessions. I recommend working through the textbook exercises regularly.', 2, 'Academic', '2024-04-12'),
(3, 4, 'TEACHER_TO_STUDENT', 'Outstanding Math Performance', 'Mike excels in mathematics. His calculus and linear algebra work is exemplary. Consider pursuing advanced math courses.', 5, 'Academic', '2024-04-13'),
(3, 6, 'TEACHER_TO_STUDENT', 'Math Struggles - Action Needed', 'James is failing calculus. He must attend tutoring sessions and complete extra practice sets. I have scheduled a meeting with his advisor.', 1, 'Behavior', '2024-04-14'),
(4, 2, 'STUDENT_TO_TEACHER', 'Great Teaching Methods', 'Professor Smith explains programming concepts very clearly. The hands-on coding exercises and real-world examples make learning enjoyable.', 5, 'Academic', '2024-04-15'),
(5, 2, 'STUDENT_TO_TEACHER', 'Very Helpful Instructor', 'Professor Smith is always available for questions and provides detailed feedback on assignments. His teaching has helped me grow as a programmer.', 5, 'General', '2024-04-16'),
(4, 3, 'STUDENT_TO_TEACHER', 'Excellent Math Instruction', 'Professor Johnson makes mathematics engaging and accessible. Her step-by-step approach to problem solving is very effective.', 5, 'Academic', '2024-04-17'),
(6, 3, 'STUDENT_TO_TEACHER', 'Need More Practice Sessions', 'I find math challenging but Professor Johnson is very supportive. I would benefit from additional practice sessions and study groups.', 4, 'Participation', '2024-04-18');
