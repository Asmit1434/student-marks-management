package com.studentmarks.dao;

import com.studentmarks.model.Feedback;
import com.studentmarks.util.DBConnection;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class FeedbackDAO {

    public List<Feedback> getAllFeedback() {
        List<Feedback> feedbacks = new ArrayList<>();
        String sql = "SELECT f.*, fu.name as from_user_name, tu.name as to_user_name " +
                     "FROM feedback f " +
                     "JOIN users fu ON f.from_user_id = fu.user_id " +
                     "JOIN users tu ON f.to_user_id = tu.user_id " +
                     "ORDER BY f.created_at DESC";
        try (Connection conn = DBConnection.getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {
            while (rs.next()) {
                feedbacks.add(mapFeedback(rs));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return feedbacks;
    }

    public Feedback getFeedbackById(int feedbackId) {
        String sql = "SELECT f.*, fu.name as from_user_name, tu.name as to_user_name " +
                     "FROM feedback f " +
                     "JOIN users fu ON f.from_user_id = fu.user_id " +
                     "JOIN users tu ON f.to_user_id = tu.user_id " +
                     "WHERE f.feedback_id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setInt(1, feedbackId);
            ResultSet rs = stmt.executeQuery();
            if (rs.next()) {
                return mapFeedback(rs);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }

    public List<Feedback> getFeedbackByFromUser(int fromUserId) {
        List<Feedback> feedbacks = new ArrayList<>();
        String sql = "SELECT f.*, fu.name as from_user_name, tu.name as to_user_name " +
                     "FROM feedback f " +
                     "JOIN users fu ON f.from_user_id = fu.user_id " +
                     "JOIN users tu ON f.to_user_id = tu.user_id " +
                     "WHERE f.from_user_id = ? " +
                     "ORDER BY f.created_at DESC";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setInt(1, fromUserId);
            ResultSet rs = stmt.executeQuery();
            while (rs.next()) {
                feedbacks.add(mapFeedback(rs));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return feedbacks;
    }

    public List<Feedback> getFeedbackByToUser(int toUserId) {
        List<Feedback> feedbacks = new ArrayList<>();
        String sql = "SELECT f.*, fu.name as from_user_name, tu.name as to_user_name " +
                     "FROM feedback f " +
                     "JOIN users fu ON f.from_user_id = fu.user_id " +
                     "JOIN users tu ON f.to_user_id = tu.user_id " +
                     "WHERE f.to_user_id = ? " +
                     "ORDER BY f.created_at DESC";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setInt(1, toUserId);
            ResultSet rs = stmt.executeQuery();
            while (rs.next()) {
                feedbacks.add(mapFeedback(rs));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return feedbacks;
    }

    public List<Feedback> getFeedbackByType(String feedbackType) {
        List<Feedback> feedbacks = new ArrayList<>();
        String sql = "SELECT f.*, fu.name as from_user_name, tu.name as to_user_name " +
                     "FROM feedback f " +
                     "JOIN users fu ON f.from_user_id = fu.user_id " +
                     "JOIN users tu ON f.to_user_id = tu.user_id " +
                     "WHERE f.feedback_type = ? " +
                     "ORDER BY f.created_at DESC";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setString(1, feedbackType);
            ResultSet rs = stmt.executeQuery();
            while (rs.next()) {
                feedbacks.add(mapFeedback(rs));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return feedbacks;
    }

    public List<Feedback> getFeedbackByTeacher(int teacherId) {
        List<Feedback> feedbacks = new ArrayList<>();
        String sql = "SELECT f.*, fu.name as from_user_name, tu.name as to_user_name " +
                     "FROM feedback f " +
                     "JOIN users fu ON f.from_user_id = fu.user_id " +
                     "JOIN users tu ON f.to_user_id = tu.user_id " +
                     "JOIN teachers t ON f.from_user_id = t.user_id " +
                     "WHERE t.teacher_id = ? AND f.feedback_type = 'TEACHER_TO_STUDENT' " +
                     "ORDER BY f.created_at DESC";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setInt(1, teacherId);
            ResultSet rs = stmt.executeQuery();
            while (rs.next()) {
                feedbacks.add(mapFeedback(rs));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return feedbacks;
    }

    public List<Feedback> getFeedbackByStudent(int studentId) {
        List<Feedback> feedbacks = new ArrayList<>();
        String sql = "SELECT f.*, fu.name as from_user_name, tu.name as to_user_name " +
                     "FROM feedback f " +
                     "JOIN users fu ON f.from_user_id = fu.user_id " +
                     "JOIN users tu ON f.to_user_id = tu.user_id " +
                     "JOIN students s ON f.from_user_id = s.user_id " +
                     "WHERE s.student_id = ? AND f.feedback_type = 'STUDENT_TO_TEACHER' " +
                     "ORDER BY f.created_at DESC";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setInt(1, studentId);
            ResultSet rs = stmt.executeQuery();
            while (rs.next()) {
                feedbacks.add(mapFeedback(rs));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return feedbacks;
    }

    public List<Feedback> getReceivedByTeacher(int teacherId) {
        List<Feedback> feedbacks = new ArrayList<>();
        String sql = "SELECT f.*, fu.name as from_user_name, tu.name as to_user_name " +
                     "FROM feedback f " +
                     "JOIN users fu ON f.from_user_id = fu.user_id " +
                     "JOIN users tu ON f.to_user_id = tu.user_id " +
                     "JOIN teachers t ON f.to_user_id = t.user_id " +
                     "WHERE t.teacher_id = ? AND f.feedback_type = 'STUDENT_TO_TEACHER' " +
                     "ORDER BY f.created_at DESC";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setInt(1, teacherId);
            ResultSet rs = stmt.executeQuery();
            while (rs.next()) {
                feedbacks.add(mapFeedback(rs));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return feedbacks;
    }

    public List<Feedback> getReceivedByStudent(int studentId) {
        List<Feedback> feedbacks = new ArrayList<>();
        String sql = "SELECT f.*, fu.name as from_user_name, tu.name as to_user_name " +
                     "FROM feedback f " +
                     "JOIN users fu ON f.from_user_id = fu.user_id " +
                     "JOIN users tu ON f.to_user_id = tu.user_id " +
                     "JOIN students s ON f.to_user_id = s.user_id " +
                     "WHERE s.student_id = ? AND f.feedback_type = 'TEACHER_TO_STUDENT' " +
                     "ORDER BY f.created_at DESC";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setInt(1, studentId);
            ResultSet rs = stmt.executeQuery();
            while (rs.next()) {
                feedbacks.add(mapFeedback(rs));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return feedbacks;
    }

    public boolean addFeedback(Feedback feedback) {
        String sql = "INSERT INTO feedback (from_user_id, to_user_id, feedback_type, subject, message, rating, category, feedback_date) VALUES (?, ?, ?, ?, ?, ?, ?, ?)";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setInt(1, feedback.getFromUserId());
            stmt.setInt(2, feedback.getToUserId());
            stmt.setString(3, feedback.getFeedbackType());
            stmt.setString(4, feedback.getSubject());
            stmt.setString(5, feedback.getMessage());
            stmt.setInt(6, feedback.getRating());
            stmt.setString(7, feedback.getCategory());
            stmt.setDate(8, new java.sql.Date(feedback.getFeedbackDate().getTime()));
            return stmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    public boolean updateFeedback(Feedback feedback) {
        String sql = "UPDATE feedback SET subject = ?, message = ?, rating = ?, category = ?, feedback_date = ? WHERE feedback_id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setString(1, feedback.getSubject());
            stmt.setString(2, feedback.getMessage());
            stmt.setInt(3, feedback.getRating());
            stmt.setString(4, feedback.getCategory());
            stmt.setDate(5, new java.sql.Date(feedback.getFeedbackDate().getTime()));
            stmt.setInt(6, feedback.getFeedbackId());
            return stmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    public boolean deleteFeedback(int feedbackId) {
        String sql = "DELETE FROM feedback WHERE feedback_id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setInt(1, feedbackId);
            return stmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    public int getFeedbackCount() {
        String sql = "SELECT COUNT(*) FROM feedback";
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

    public int getFeedbackCountByType(String type) {
        String sql = "SELECT COUNT(*) FROM feedback WHERE feedback_type = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setString(1, type);
            ResultSet rs = stmt.executeQuery();
            if (rs.next()) {
                return rs.getInt(1);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return 0;
    }

    private Feedback mapFeedback(ResultSet rs) throws SQLException {
        Feedback feedback = new Feedback();
        feedback.setFeedbackId(rs.getInt("feedback_id"));
        feedback.setFromUserId(rs.getInt("from_user_id"));
        feedback.setToUserId(rs.getInt("to_user_id"));
        feedback.setFeedbackType(rs.getString("feedback_type"));
        feedback.setSubject(rs.getString("subject"));
        feedback.setMessage(rs.getString("message"));
        feedback.setRating(rs.getInt("rating"));
        feedback.setCategory(rs.getString("category"));
        java.sql.Date sqlDate = rs.getDate("feedback_date");
        feedback.setFeedbackDate(sqlDate != null ? new java.util.Date(sqlDate.getTime()) : null);
        Timestamp timestamp = rs.getTimestamp("created_at");
        feedback.setCreatedAt(timestamp != null ? new java.util.Date(timestamp.getTime()) : null);
        feedback.setFromUserName(rs.getString("from_user_name"));
        feedback.setToUserName(rs.getString("to_user_name"));
        return feedback;
    }
}
