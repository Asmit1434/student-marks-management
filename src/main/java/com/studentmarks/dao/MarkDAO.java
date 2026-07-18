package com.studentmarks.dao;

import com.studentmarks.model.Mark;
import com.studentmarks.util.DBConnection;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class MarkDAO {

    public List<Mark> getAllMarks() {
        List<Mark> marks = new ArrayList<>();
        String sql = "SELECT m.*, s.name as student_name, sub.subject_name " +
                     "FROM marks m " +
                     "JOIN students s ON m.student_id = s.student_id " +
                     "JOIN subjects sub ON m.subject_id = sub.subject_id " +
                     "ORDER BY s.name, sub.subject_name";
        try (Connection conn = DBConnection.getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {
            while (rs.next()) {
                marks.add(mapMark(rs));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return marks;
    }

    public List<Mark> getMarksByStudent(int studentId) {
        List<Mark> marks = new ArrayList<>();
        String sql = "SELECT m.*, s.name as student_name, sub.subject_name " +
                     "FROM marks m " +
                     "JOIN students s ON m.student_id = s.student_id " +
                     "JOIN subjects sub ON m.subject_id = sub.subject_id " +
                     "WHERE m.student_id = ? " +
                     "ORDER BY sub.subject_name";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setInt(1, studentId);
            ResultSet rs = stmt.executeQuery();
            while (rs.next()) {
                marks.add(mapMark(rs));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return marks;
    }

    public List<Mark> getMarksBySubject(int subjectId) {
        List<Mark> marks = new ArrayList<>();
        String sql = "SELECT m.*, s.name as student_name, sub.subject_name " +
                     "FROM marks m " +
                     "JOIN students s ON m.student_id = s.student_id " +
                     "JOIN subjects sub ON m.subject_id = sub.subject_id " +
                     "WHERE m.subject_id = ? " +
                     "ORDER BY s.name";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setInt(1, subjectId);
            ResultSet rs = stmt.executeQuery();
            while (rs.next()) {
                marks.add(mapMark(rs));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return marks;
    }

    public Mark getMarkById(int markId) {
        String sql = "SELECT m.*, s.name as student_name, sub.subject_name " +
                     "FROM marks m " +
                     "JOIN students s ON m.student_id = s.student_id " +
                     "JOIN subjects sub ON m.subject_id = sub.subject_id " +
                     "WHERE m.mark_id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setInt(1, markId);
            ResultSet rs = stmt.executeQuery();
            if (rs.next()) {
                return mapMark(rs);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }

    public boolean addMark(Mark mark) {
        String sql = "INSERT INTO marks (student_id, subject_id, marks_obtained, max_marks, exam_type, exam_date) VALUES (?, ?, ?, ?, ?, ?)";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setInt(1, mark.getStudentId());
            stmt.setInt(2, mark.getSubjectId());
            stmt.setDouble(3, mark.getMarksObtained());
            stmt.setDouble(4, mark.getMaxMarks());
            stmt.setString(5, mark.getExamType());
            stmt.setDate(6, new java.sql.Date(mark.getExamDate().getTime()));
            return stmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    public boolean updateMark(Mark mark) {
        String sql = "UPDATE marks SET marks_obtained = ?, max_marks = ?, exam_type = ?, exam_date = ? WHERE mark_id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setDouble(1, mark.getMarksObtained());
            stmt.setDouble(2, mark.getMaxMarks());
            stmt.setString(3, mark.getExamType());
            stmt.setDate(4, new java.sql.Date(mark.getExamDate().getTime()));
            stmt.setInt(5, mark.getMarkId());
            return stmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    public boolean deleteMark(int markId) {
        String sql = "DELETE FROM marks WHERE mark_id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setInt(1, markId);
            return stmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    public double getAverageMarks(int studentId) {
        String sql = "SELECT AVG(marks_obtained) FROM marks WHERE student_id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setInt(1, studentId);
            ResultSet rs = stmt.executeQuery();
            if (rs.next()) {
                return rs.getDouble(1);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return 0;
    }

    public double getOverallAverage() {
        String sql = "SELECT AVG(marks_obtained) FROM marks";
        try (Connection conn = DBConnection.getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {
            if (rs.next()) {
                return rs.getDouble(1);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return 0;
    }

    public int getMarkCount() {
        String sql = "SELECT COUNT(*) FROM marks";
        try (Connection conn = DBConnection.getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {
            if (rs.next()) {
                return rs.getInt(1);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return 0;
    }

    public List<Mark> getMarksByTeacher(int teacherId) {
        List<Mark> marks = new ArrayList<>();
        String sql = "SELECT m.*, s.name as student_name, sub.subject_name " +
                     "FROM marks m " +
                     "JOIN students s ON m.student_id = s.student_id " +
                     "JOIN subjects sub ON m.subject_id = sub.subject_id " +
                     "JOIN courses c ON sub.course_id = c.course_id " +
                     "WHERE c.teacher_id = ? " +
                     "ORDER BY s.name, sub.subject_name";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setInt(1, teacherId);
            ResultSet rs = stmt.executeQuery();
            while (rs.next()) {
                marks.add(mapMark(rs));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return marks;
    }

    public List<Mark> getMarksByCourse(int courseId) {
        List<Mark> marks = new ArrayList<>();
        String sql = "SELECT m.*, s.name as student_name, sub.subject_name " +
                     "FROM marks m " +
                     "JOIN students s ON m.student_id = s.student_id " +
                     "JOIN subjects sub ON m.subject_id = sub.subject_id " +
                     "WHERE sub.course_id = ? " +
                     "ORDER BY s.name";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setInt(1, courseId);
            ResultSet rs = stmt.executeQuery();
            while (rs.next()) {
                marks.add(mapMark(rs));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return marks;
    }

    private Mark mapMark(ResultSet rs) throws SQLException {
        Mark mark = new Mark();
        mark.setMarkId(rs.getInt("mark_id"));
        mark.setStudentId(rs.getInt("student_id"));
        mark.setSubjectId(rs.getInt("subject_id"));
        mark.setMarksObtained(rs.getDouble("marks_obtained"));
        mark.setMaxMarks(rs.getDouble("max_marks"));
        mark.setExamType(rs.getString("exam_type"));
        java.sql.Date sqlDate = rs.getDate("exam_date");
        mark.setExamDate(sqlDate != null ? new Date(sqlDate.getTime()) : null);
        mark.setStudentName(rs.getString("student_name"));
        mark.setSubjectName(rs.getString("subject_name"));
        return mark;
    }
}
