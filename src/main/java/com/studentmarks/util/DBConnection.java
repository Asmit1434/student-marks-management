package com.studentmarks.util;

import java.sql.Connection;
import java.sql.SQLException;
import java.sql.Statement;

public class DBConnection {
    private static boolean initialized = false;

    public static Connection getConnection() throws SQLException {
        Connection conn = DBPool.getConnection();
        if (!initialized) {
            initializeDatabase(conn);
            initialized = true;
        }
        return conn;
    }

    private static void initializeDatabase(Connection conn) throws SQLException {
        Statement stmt = conn.createStatement();

        String[] schema = {
            "CREATE TABLE IF NOT EXISTS users (" +
            "user_id INT PRIMARY KEY AUTO_INCREMENT," +
            "username VARCHAR(50) UNIQUE NOT NULL," +
            "password VARCHAR(100) NOT NULL," +
            "role VARCHAR(20) NOT NULL," +
            "name VARCHAR(100) NOT NULL," +
            "INDEX idx_role (role)" +
            ") ENGINE=InnoDB DEFAULT CHARSET=utf8mb4",

            "CREATE TABLE IF NOT EXISTS students (" +
            "student_id INT PRIMARY KEY AUTO_INCREMENT," +
            "user_id INT," +
            "enrollment_no VARCHAR(20) UNIQUE NOT NULL," +
            "name VARCHAR(100) NOT NULL," +
            "email VARCHAR(100)," +
            "phone VARCHAR(15)," +
            "enrollment_date DATE," +
            "FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE SET NULL," +
            "INDEX idx_user_id (user_id)," +
            "INDEX idx_enrollment_no (enrollment_no)" +
            ") ENGINE=InnoDB DEFAULT CHARSET=utf8mb4",

            "CREATE TABLE IF NOT EXISTS teachers (" +
            "teacher_id INT PRIMARY KEY AUTO_INCREMENT," +
            "user_id INT," +
            "name VARCHAR(100) NOT NULL," +
            "department VARCHAR(50)," +
            "FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE SET NULL," +
            "INDEX idx_user_id (user_id)" +
            ") ENGINE=InnoDB DEFAULT CHARSET=utf8mb4",

            "CREATE TABLE IF NOT EXISTS courses (" +
            "course_id INT PRIMARY KEY AUTO_INCREMENT," +
            "course_name VARCHAR(100) NOT NULL," +
            "description TEXT," +
            "teacher_id INT," +
            "FOREIGN KEY (teacher_id) REFERENCES teachers(teacher_id) ON DELETE SET NULL," +
            "INDEX idx_teacher_id (teacher_id)" +
            ") ENGINE=InnoDB DEFAULT CHARSET=utf8mb4",

            "CREATE TABLE IF NOT EXISTS subjects (" +
            "subject_id INT PRIMARY KEY AUTO_INCREMENT," +
            "subject_name VARCHAR(100) NOT NULL," +
            "course_id INT," +
            "credits INT DEFAULT 3," +
            "FOREIGN KEY (course_id) REFERENCES courses(course_id) ON DELETE SET NULL," +
            "INDEX idx_course_id (course_id)" +
            ") ENGINE=InnoDB DEFAULT CHARSET=utf8mb4",

            "CREATE TABLE IF NOT EXISTS marks (" +
            "mark_id INT PRIMARY KEY AUTO_INCREMENT," +
            "student_id INT," +
            "subject_id INT," +
            "marks_obtained DECIMAL(5,2)," +
            "max_marks DECIMAL(5,2) DEFAULT 100," +
            "exam_type VARCHAR(50)," +
            "exam_date DATE," +
            "FOREIGN KEY (student_id) REFERENCES students(student_id) ON DELETE CASCADE," +
            "FOREIGN KEY (subject_id) REFERENCES subjects(subject_id) ON DELETE CASCADE," +
            "INDEX idx_student_id (student_id)," +
            "INDEX idx_subject_id (subject_id)," +
            "INDEX idx_exam_type (exam_type)" +
            ") ENGINE=InnoDB DEFAULT CHARSET=utf8mb4",

            "CREATE TABLE IF NOT EXISTS feedback (" +
            "feedback_id INT PRIMARY KEY AUTO_INCREMENT," +
            "from_user_id INT NOT NULL," +
            "to_user_id INT NOT NULL," +
            "feedback_type VARCHAR(20) NOT NULL," +
            "subject VARCHAR(150) NOT NULL," +
            "message TEXT NOT NULL," +
            "rating INT," +
            "category VARCHAR(50)," +
            "feedback_date DATE," +
            "created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP," +
            "FOREIGN KEY (from_user_id) REFERENCES users(user_id) ON DELETE CASCADE," +
            "FOREIGN KEY (to_user_id) REFERENCES users(user_id) ON DELETE CASCADE," +
            "INDEX idx_from_user (from_user_id)," +
            "INDEX idx_to_user (to_user_id)," +
            "INDEX idx_feedback_type (feedback_type)" +
            ") ENGINE=InnoDB DEFAULT CHARSET=utf8mb4"
        };

        for (String sql : schema) {
            stmt.executeUpdate(sql);
        }

        stmt.close();
    }

    public static void closeConnection(Connection conn) {
        if (conn != null) {
            try {
                conn.close();
            } catch (SQLException e) {
                e.printStackTrace();
            }
        }
    }
}
