package com.studentmarks.util;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

public class DataInitializer {

    public static void initializeData() {
        try (Connection conn = DBConnection.getConnection()) {
            if (isDataInitialized(conn)) {
                return;
            }

            insertDemoData(conn);
            System.out.println("Demo data initialized successfully!");

        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    private static boolean isDataInitialized(Connection conn) throws SQLException {
        String sql = "SELECT COUNT(*) FROM users";
        try (PreparedStatement stmt = conn.prepareStatement(sql);
             ResultSet rs = stmt.executeQuery()) {
            if (rs.next()) {
                return rs.getInt(1) > 0;
            }
        }
        return false;
    }

    private static void insertDemoData(Connection conn) throws SQLException {
        conn.setAutoCommit(false);

        try {
            // ========== USERS ==========
            String insertUser = "INSERT IGNORE INTO users (username, password, role, name) VALUES (?, ?, ?, ?)";
            PreparedStatement userStmt = conn.prepareStatement(insertUser);

            String[][] users = {
                {"admin", PasswordUtil.hash("admin123"), "ADMIN", "System Administrator"},
                {"teacher1", PasswordUtil.hash("teacher123"), "TEACHER", "John Smith"},
                {"teacher2", PasswordUtil.hash("teacher123"), "TEACHER", "Sarah Johnson"},
                {"student1", PasswordUtil.hash("student123"), "STUDENT", "Mike Wilson"},
                {"student2", PasswordUtil.hash("student123"), "STUDENT", "Emily Davis"},
                {"student3", PasswordUtil.hash("student123"), "STUDENT", "James Brown"}
            };

            for (String[] user : users) {
                userStmt.setString(1, user[0]);
                userStmt.setString(2, user[1]);
                userStmt.setString(3, user[2]);
                userStmt.setString(4, user[3]);
                userStmt.executeUpdate();
            }

            // ========== STUDENTS ==========
            String insertStudent = "INSERT IGNORE INTO students (user_id, enrollment_no, name, email, phone, enrollment_date) VALUES (?, ?, ?, ?, ?, ?)";
            PreparedStatement studentStmt = conn.prepareStatement(insertStudent);

            String[][] students = {
                {"4", "EN2024001", "Mike Wilson", "mike@email.com", "1234567890", "2024-01-15"},
                {"5", "EN2024002", "Emily Davis", "emily@email.com", "1234567891", "2024-01-15"},
                {"6", "EN2024003", "James Brown", "james@email.com", "1234567892", "2024-01-16"}
            };

            for (String[] student : students) {
                studentStmt.setInt(1, Integer.parseInt(student[0]));
                studentStmt.setString(2, student[1]);
                studentStmt.setString(3, student[2]);
                studentStmt.setString(4, student[3]);
                studentStmt.setString(5, student[4]);
                studentStmt.setString(6, student[5]);
                studentStmt.executeUpdate();
            }

            // ========== TEACHERS ==========
            String insertTeacher = "INSERT IGNORE INTO teachers (user_id, name, department) VALUES (?, ?, ?)";
            PreparedStatement teacherStmt = conn.prepareStatement(insertTeacher);

            String[][] teachers = {
                {"2", "John Smith", "Computer Science"},
                {"3", "Sarah Johnson", "Mathematics"}
            };

            for (String[] teacher : teachers) {
                teacherStmt.setInt(1, Integer.parseInt(teacher[0]));
                teacherStmt.setString(2, teacher[1]);
                teacherStmt.setString(3, teacher[2]);
                teacherStmt.executeUpdate();
            }

            // ========== COURSES ==========
            String insertCourse = "INSERT IGNORE INTO courses (course_name, description, teacher_id) VALUES (?, ?, ?)";
            PreparedStatement courseStmt = conn.prepareStatement(insertCourse);

            String[][] courses = {
                {"Computer Science 101", "Introduction to Programming", "1"},
                {"Data Structures", "Advanced Data Structures and Algorithms", "1"},
                {"Mathematics 101", "Basic Mathematics", "2"}
            };

            for (String[] course : courses) {
                courseStmt.setString(1, course[0]);
                courseStmt.setString(2, course[1]);
                courseStmt.setInt(3, Integer.parseInt(course[2]));
                courseStmt.executeUpdate();
            }

            // ========== SUBJECTS ==========
            String insertSubject = "INSERT IGNORE INTO subjects (subject_name, course_id, credits) VALUES (?, ?, ?)";
            PreparedStatement subjectStmt = conn.prepareStatement(insertSubject);

            String[][] subjects = {
                {"Programming Basics", "1", "4"},
                {"Object Oriented Programming", "1", "4"},
                {"Arrays and Lists", "2", "3"},
                {"Trees and Graphs", "2", "3"},
                {"Calculus", "3", "4"},
                {"Linear Algebra", "3", "3"}
            };

            for (String[] subject : subjects) {
                subjectStmt.setString(1, subject[0]);
                subjectStmt.setInt(2, Integer.parseInt(subject[1]));
                subjectStmt.setInt(3, Integer.parseInt(subject[2]));
                subjectStmt.executeUpdate();
            }

            // ========== MARKS (72 records: 3 students x 6 subjects x 4 exam types) ==========
            // Narrative:
            //   student1 (Mike Wilson):   High performer  82-98%, mostly A/A+
            //   student2 (Emily Davis):   Good student     75-96%, mostly A/B+
            //   student3 (James Brown):   Struggling       30-83%, has failing grades in math
            String insertMark = "INSERT IGNORE INTO marks (student_id, subject_id, marks_obtained, max_marks, exam_type, exam_date) VALUES (?, ?, ?, ?, ?, ?)";
            PreparedStatement markStmt = conn.prepareStatement(insertMark);

            String[][] marks = {
                // ===== MIDTERM (student1: strong across all subjects) =====
                {"1", "1", "85", "100", "Midterm", "2024-03-15"},
                {"1", "2", "92", "100", "Midterm", "2024-03-16"},
                {"1", "3", "78", "100", "Midterm", "2024-03-17"},
                {"1", "4", "88", "100", "Midterm", "2024-03-18"},
                {"1", "5", "95", "100", "Midterm", "2024-03-19"},
                {"1", "6", "82", "100", "Midterm", "2024-03-20"},
                // ===== MIDTERM (student2: good, weaker in math) =====
                {"2", "1", "90", "100", "Midterm", "2024-03-15"},
                {"2", "2", "87", "100", "Midterm", "2024-03-16"},
                {"2", "3", "92", "100", "Midterm", "2024-03-17"},
                {"2", "4", "85", "100", "Midterm", "2024-03-18"},
                {"2", "5", "75", "100", "Midterm", "2024-03-19"},
                {"2", "6", "78", "100", "Midterm", "2024-03-20"},
                // ===== MIDTERM (student3: struggling, failing math) =====
                {"3", "1", "75", "100", "Midterm", "2024-03-15"},
                {"3", "2", "80", "100", "Midterm", "2024-03-16"},
                {"3", "3", "68", "100", "Midterm", "2024-03-17"},
                {"3", "4", "62", "100", "Midterm", "2024-03-18"},
                {"3", "5", "38", "100", "Midterm", "2024-03-19"},
                {"3", "6", "72", "100", "Midterm", "2024-03-20"},

                // ===== FINAL (student1: excellent improvement) =====
                {"1", "1", "92", "100", "Final", "2024-05-20"},
                {"1", "2", "96", "100", "Final", "2024-05-21"},
                {"1", "3", "85", "100", "Final", "2024-05-22"},
                {"1", "4", "91", "100", "Final", "2024-05-23"},
                {"1", "5", "98", "100", "Final", "2024-05-24"},
                {"1", "6", "88", "100", "Final", "2024-05-25"},
                // ===== FINAL (student2: consistent) =====
                {"2", "1", "93", "100", "Final", "2024-05-20"},
                {"2", "2", "90", "100", "Final", "2024-05-21"},
                {"2", "3", "96", "100", "Final", "2024-05-22"},
                {"2", "4", "88", "100", "Final", "2024-05-23"},
                {"2", "5", "80", "100", "Final", "2024-05-24"},
                {"2", "6", "82", "100", "Final", "2024-05-25"},
                // ===== FINAL (student3: still weak in math) =====
                {"3", "1", "78", "100", "Final", "2024-05-20"},
                {"3", "2", "83", "100", "Final", "2024-05-21"},
                {"3", "3", "72", "100", "Final", "2024-05-22"},
                {"3", "4", "68", "100", "Final", "2024-05-23"},
                {"3", "5", "42", "100", "Final", "2024-05-24"},
                {"3", "6", "76", "100", "Final", "2024-05-25"},

                // ===== ASSIGNMENT (student1: near-perfect) =====
                {"1", "1", "95", "100", "Assignment", "2024-02-28"},
                {"1", "2", "98", "100", "Assignment", "2024-03-05"},
                {"1", "3", "90", "100", "Assignment", "2024-03-08"},
                {"1", "4", "88", "100", "Assignment", "2024-03-10"},
                {"1", "5", "92", "100", "Assignment", "2024-03-10"},
                {"1", "6", "90", "100", "Assignment", "2024-03-12"},
                // ===== ASSIGNMENT (student2: solid) =====
                {"2", "1", "88", "100", "Assignment", "2024-02-28"},
                {"2", "2", "85", "100", "Assignment", "2024-03-05"},
                {"2", "3", "94", "100", "Assignment", "2024-03-08"},
                {"2", "4", "82", "100", "Assignment", "2024-03-10"},
                {"2", "5", "78", "100", "Assignment", "2024-03-10"},
                {"2", "6", "80", "100", "Assignment", "2024-03-12"},
                // ===== ASSIGNMENT (student3: below average, failing math) =====
                {"3", "1", "70", "100", "Assignment", "2024-02-28"},
                {"3", "2", "75", "100", "Assignment", "2024-03-05"},
                {"3", "3", "65", "100", "Assignment", "2024-03-08"},
                {"3", "4", "40", "100", "Assignment", "2024-03-10"},
                {"3", "5", "35", "100", "Assignment", "2024-03-10"},
                {"3", "6", "60", "100", "Assignment", "2024-03-12"},

                // ===== QUIZ (student1: top scores) =====
                {"1", "1", "98", "100", "Quiz", "2024-02-10"},
                {"1", "2", "94", "100", "Quiz", "2024-02-12"},
                {"1", "3", "88", "100", "Quiz", "2024-02-15"},
                {"1", "4", "91", "100", "Quiz", "2024-02-18"},
                {"1", "5", "96", "100", "Quiz", "2024-02-18"},
                {"1", "6", "93", "100", "Quiz", "2024-02-20"},
                // ===== QUIZ (student2: good) =====
                {"2", "1", "90", "100", "Quiz", "2024-02-10"},
                {"2", "2", "86", "100", "Quiz", "2024-02-12"},
                {"2", "3", "84", "100", "Quiz", "2024-02-15"},
                {"2", "4", "82", "100", "Quiz", "2024-02-18"},
                {"2", "5", "77", "100", "Quiz", "2024-02-18"},
                {"2", "6", "79", "100", "Quiz", "2024-02-20"},
                // ===== QUIZ (student3: struggling, failing) =====
                {"3", "1", "72", "100", "Quiz", "2024-02-10"},
                {"3", "2", "68", "100", "Quiz", "2024-02-12"},
                {"3", "3", "45", "100", "Quiz", "2024-02-15"},
                {"3", "4", "30", "100", "Quiz", "2024-02-18"},
                {"3", "5", "55", "100", "Quiz", "2024-02-18"},
                {"3", "6", "48", "100", "Quiz", "2024-02-20"}
            };

            for (String[] mark : marks) {
                markStmt.setInt(1, Integer.parseInt(mark[0]));
                markStmt.setInt(2, Integer.parseInt(mark[1]));
                markStmt.setDouble(3, Double.parseDouble(mark[2]));
                markStmt.setDouble(4, Double.parseDouble(mark[3]));
                markStmt.setString(5, mark[4]);
                markStmt.setString(6, mark[5]);
                markStmt.executeUpdate();
            }

            // ========== FEEDBACK ==========
            // Teacher -> Student feedback (teacher1 gives feedback to students)
            String insertFeedback = "INSERT IGNORE INTO feedback (from_user_id, to_user_id, feedback_type, subject, message, rating, category, feedback_date) VALUES (?, ?, ?, ?, ?, ?, ?, ?)";
            PreparedStatement feedbackStmt = conn.prepareStatement(insertFeedback);

            feedbackStmt.setInt(1, 2); // teacher1
            feedbackStmt.setInt(2, 4); // student1 (Mike)
            feedbackStmt.setString(3, "TEACHER_TO_STUDENT");
            feedbackStmt.setString(4, "Excellent Programming Skills");
            feedbackStmt.setString(5, "Mike shows strong aptitude for programming. His assignment submissions are consistently top-quality. Keep up the great work!");
            feedbackStmt.setInt(6, 5);
            feedbackStmt.setString(7, "Academic");
            feedbackStmt.setString(8, "2024-04-10");
            feedbackStmt.executeUpdate();

            feedbackStmt.setInt(1, 2); // teacher1
            feedbackStmt.setInt(2, 5); // student2 (Emily)
            feedbackStmt.setString(3, "TEACHER_TO_STUDENT");
            feedbackStmt.setString(4, "Good Performance in Data Structures");
            feedbackStmt.setString(5, "Emily demonstrates solid understanding of data structures. She actively participates in class discussions and her problem-solving skills are improving.");
            feedbackStmt.setInt(6, 4);
            feedbackStmt.setString(7, "Academic");
            feedbackStmt.setString(8, "2024-04-11");
            feedbackStmt.executeUpdate();

            feedbackStmt.setInt(1, 2); // teacher1
            feedbackStmt.setInt(2, 6); // student3 (James)
            feedbackStmt.setString(3, "TEACHER_TO_STUDENT");
            feedbackStmt.setString(4, "Needs Improvement in Programming");
            feedbackStmt.setString(5, "James should focus more on practice problems and attend extra help sessions. I recommend working through the textbook exercises regularly.");
            feedbackStmt.setInt(6, 2);
            feedbackStmt.setString(7, "Academic");
            feedbackStmt.setString(8, "2024-04-12");
            feedbackStmt.executeUpdate();

            // Teacher2 -> Student feedback
            feedbackStmt.setInt(1, 3); // teacher2 (Sarah)
            feedbackStmt.setInt(2, 4); // student1 (Mike)
            feedbackStmt.setString(3, "TEACHER_TO_STUDENT");
            feedbackStmt.setString(4, "Outstanding Math Performance");
            feedbackStmt.setString(5, "Mike excels in mathematics. His calculus and linear algebra work is exemplary. Consider pursuing advanced math courses.");
            feedbackStmt.setInt(6, 5);
            feedbackStmt.setString(7, "Academic");
            feedbackStmt.setString(8, "2024-04-13");
            feedbackStmt.executeUpdate();

            feedbackStmt.setInt(1, 3); // teacher2 (Sarah)
            feedbackStmt.setInt(2, 6); // student3 (James)
            feedbackStmt.setString(3, "TEACHER_TO_STUDENT");
            feedbackStmt.setString(4, "Math Struggles - Action Needed");
            feedbackStmt.setString(5, "James is failing calculus. He must attend tutoring sessions and complete extra practice sets. I have scheduled a meeting with his advisor.");
            feedbackStmt.setInt(6, 1);
            feedbackStmt.setString(7, "Behavior");
            feedbackStmt.setString(8, "2024-04-14");
            feedbackStmt.executeUpdate();

            // Student -> Teacher feedback
            feedbackStmt.setInt(1, 4); // student1 (Mike)
            feedbackStmt.setInt(2, 2); // teacher1 (John)
            feedbackStmt.setString(3, "STUDENT_TO_TEACHER");
            feedbackStmt.setString(4, "Great Teaching Methods");
            feedbackStmt.setString(5, "Professor Smith explains programming concepts very clearly. The hands-on coding exercises and real-world examples make learning enjoyable.");
            feedbackStmt.setInt(6, 5);
            feedbackStmt.setString(7, "Academic");
            feedbackStmt.setString(8, "2024-04-15");
            feedbackStmt.executeUpdate();

            feedbackStmt.setInt(1, 5); // student2 (Emily)
            feedbackStmt.setInt(2, 2); // teacher1 (John)
            feedbackStmt.setString(3, "STUDENT_TO_TEACHER");
            feedbackStmt.setString(4, "Very Helpful Instructor");
            feedbackStmt.setString(5, "Professor Smith is always available for questions and provides detailed feedback on assignments. His teaching has helped me grow as a programmer.");
            feedbackStmt.setInt(6, 5);
            feedbackStmt.setString(7, "General");
            feedbackStmt.setString(8, "2024-04-16");
            feedbackStmt.executeUpdate();

            feedbackStmt.setInt(1, 4); // student1 (Mike)
            feedbackStmt.setInt(2, 3); // teacher2 (Sarah)
            feedbackStmt.setString(3, "STUDENT_TO_TEACHER");
            feedbackStmt.setString(4, "Excellent Math Instruction");
            feedbackStmt.setString(5, "Professor Johnson makes mathematics engaging and accessible. Her step-by-step approach to problem solving is very effective.");
            feedbackStmt.setInt(6, 5);
            feedbackStmt.setString(7, "Academic");
            feedbackStmt.setString(8, "2024-04-17");
            feedbackStmt.executeUpdate();

            feedbackStmt.setInt(1, 6); // student3 (James)
            feedbackStmt.setInt(2, 3); // teacher2 (Sarah)
            feedbackStmt.setString(3, "STUDENT_TO_TEACHER");
            feedbackStmt.setString(4, "Need More Practice Sessions");
            feedbackStmt.setString(5, "I find math challenging but Professor Johnson is very supportive. I would benefit from additional practice sessions and study groups.");
            feedbackStmt.setInt(6, 4);
            feedbackStmt.setString(7, "Participation");
            feedbackStmt.setString(8, "2024-04-18");
            feedbackStmt.executeUpdate();

            conn.commit();
            System.out.println("All demo data inserted successfully!");

        } catch (SQLException e) {
            conn.rollback();
            throw e;
        } finally {
            conn.setAutoCommit(true);
        }
    }
}
