package com.studentmarks.servlet;

import com.studentmarks.dao.*;
import com.studentmarks.model.*;
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.text.ParseException;
import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.List;

@WebServlet("/student/feedback/*")
public class StudentFeedbackServlet extends HttpServlet {
    private FeedbackDAO feedbackDAO;
    private StudentDAO studentDAO;
    private TeacherDAO teacherDAO;
    private SimpleDateFormat dateFormat;

    @Override
    public void init() throws ServletException {
        feedbackDAO = new FeedbackDAO();
        studentDAO = new StudentDAO();
        teacherDAO = new TeacherDAO();
        dateFormat = new SimpleDateFormat("yyyy-MM-dd");
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        User user = (User) session.getAttribute("user");
        Student student = studentDAO.getStudentByUserId(user.getUserId());
        if (student == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        String pathInfo = request.getPathInfo();
        String action = (pathInfo == null) ? "/list" : pathInfo;

        switch (action) {
            case "/list":
                listGivenFeedback(request, response, student);
                break;
            case "/received":
                listReceivedFeedback(request, response, student);
                break;
            default:
                listGivenFeedback(request, response, student);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        User user = (User) session.getAttribute("user");
        Student student = studentDAO.getStudentByUserId(user.getUserId());
        if (student == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        String pathInfo = request.getPathInfo();
        String action = (pathInfo == null) ? "/add" : pathInfo;

        switch (action) {
            case "/add":
                addFeedback(request, response, user);
                break;
            case "/update":
                updateFeedback(request, response);
                break;
            case "/delete":
                deleteFeedback(request, response);
                break;
            default:
                listGivenFeedback(request, response, student);
        }
    }

    private void listGivenFeedback(HttpServletRequest request, HttpServletResponse response, Student student)
            throws ServletException, IOException {
        List<Feedback> givenFeedbacks = feedbackDAO.getFeedbackByStudent(student.getStudentId());
        List<Feedback> receivedFeedbacks = feedbackDAO.getReceivedByStudent(student.getStudentId());
        List<Teacher> teachers = teacherDAO.getAllTeachers();
        request.setAttribute("givenFeedbacks", givenFeedbacks);
        request.setAttribute("receivedFeedbacks", receivedFeedbacks);
        request.setAttribute("teachers", teachers);
        request.setAttribute("activeTab", "given");
        request.getRequestDispatcher("/WEB-INF/views/student/feedback.jsp").forward(request, response);
    }

    private void listReceivedFeedback(HttpServletRequest request, HttpServletResponse response, Student student)
            throws ServletException, IOException {
        List<Feedback> givenFeedbacks = feedbackDAO.getFeedbackByStudent(student.getStudentId());
        List<Feedback> receivedFeedbacks = feedbackDAO.getReceivedByStudent(student.getStudentId());
        List<Teacher> teachers = teacherDAO.getAllTeachers();
        request.setAttribute("givenFeedbacks", givenFeedbacks);
        request.setAttribute("receivedFeedbacks", receivedFeedbacks);
        request.setAttribute("teachers", teachers);
        request.setAttribute("activeTab", "received");
        request.getRequestDispatcher("/WEB-INF/views/student/feedback.jsp").forward(request, response);
    }

    private void addFeedback(HttpServletRequest request, HttpServletResponse response, User user)
            throws IOException {
        Feedback feedback = new Feedback();
        feedback.setFromUserId(user.getUserId());
        feedback.setToUserId(Integer.parseInt(request.getParameter("toUserId")));
        feedback.setFeedbackType("STUDENT_TO_TEACHER");
        feedback.setSubject(request.getParameter("subject"));
        feedback.setMessage(request.getParameter("message"));
        feedback.setRating(Integer.parseInt(request.getParameter("rating")));
        feedback.setCategory(request.getParameter("category"));

        try {
            feedback.setFeedbackDate(dateFormat.parse(request.getParameter("feedbackDate")));
        } catch (ParseException e) {
            feedback.setFeedbackDate(new Date());
        }

        feedbackDAO.addFeedback(feedback);
        response.sendRedirect(request.getContextPath() + "/student/feedback/list");
    }

    private void updateFeedback(HttpServletRequest request, HttpServletResponse response)
            throws IOException {
        Feedback feedback = new Feedback();
        feedback.setFeedbackId(Integer.parseInt(request.getParameter("feedbackId")));
        feedback.setSubject(request.getParameter("subject"));
        feedback.setMessage(request.getParameter("message"));
        feedback.setRating(Integer.parseInt(request.getParameter("rating")));
        feedback.setCategory(request.getParameter("category"));

        try {
            feedback.setFeedbackDate(dateFormat.parse(request.getParameter("feedbackDate")));
        } catch (ParseException e) {
            feedback.setFeedbackDate(new Date());
        }

        feedbackDAO.updateFeedback(feedback);
        response.sendRedirect(request.getContextPath() + "/student/feedback/list");
    }

    private void deleteFeedback(HttpServletRequest request, HttpServletResponse response)
            throws IOException {
        int feedbackId = Integer.parseInt(request.getParameter("feedbackId"));
        feedbackDAO.deleteFeedback(feedbackId);
        response.sendRedirect(request.getContextPath() + "/student/feedback/list");
    }
}
