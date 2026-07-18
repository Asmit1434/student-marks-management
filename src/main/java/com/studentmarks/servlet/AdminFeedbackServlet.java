package com.studentmarks.servlet;

import com.studentmarks.dao.FeedbackDAO;
import com.studentmarks.dao.UserDAO;
import com.studentmarks.model.Feedback;
import com.studentmarks.model.User;
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.io.PrintWriter;
import java.text.ParseException;
import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.List;
import com.google.gson.Gson;

@WebServlet("/admin/feedback/*")
public class AdminFeedbackServlet extends HttpServlet {
    private FeedbackDAO feedbackDAO;
    private UserDAO userDAO;
    private Gson gson;
    private SimpleDateFormat dateFormat;

    @Override
    public void init() throws ServletException {
        feedbackDAO = new FeedbackDAO();
        userDAO = new UserDAO();
        gson = new Gson();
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
        if (!"ADMIN".equals(session.getAttribute("role"))) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        String pathInfo = request.getPathInfo();
        String action = (pathInfo == null) ? "/list" : pathInfo;

        switch (action) {
            case "/list":
                listFeedback(request, response);
                break;
            case "/getByType":
                getFeedbackByType(request, response);
                break;
            case "/getUsers":
                getUsers(request, response);
                break;
            default:
                listFeedback(request, response);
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
        if (!"ADMIN".equals(session.getAttribute("role"))) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        String pathInfo = request.getPathInfo();
        String action = (pathInfo == null) ? "/list" : pathInfo;

        switch (action) {
            case "/add":
                addFeedback(request, response);
                break;
            case "/update":
                updateFeedback(request, response);
                break;
            case "/delete":
                deleteFeedback(request, response);
                break;
            default:
                listFeedback(request, response);
        }
    }

    private void listFeedback(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        List<Feedback> feedbacks = feedbackDAO.getAllFeedback();
        List<User> users = userDAO.getAllUsers();
        request.setAttribute("feedbacks", feedbacks);
        request.setAttribute("users", users);
        request.getRequestDispatcher("/WEB-INF/views/admin/feedback.jsp").forward(request, response);
    }

    private void getFeedbackByType(HttpServletRequest request, HttpServletResponse response)
            throws IOException {
        String type = request.getParameter("type");
        List<Feedback> feedbacks;
        if (type == null || type.isEmpty()) {
            feedbacks = feedbackDAO.getAllFeedback();
        } else {
            feedbacks = feedbackDAO.getFeedbackByType(type);
        }
        response.setContentType("application/json");
        response.setCharacterEncoding("UTF-8");
        PrintWriter out = response.getWriter();
        out.print(gson.toJson(feedbacks));
        out.flush();
    }

    private void getUsers(HttpServletRequest request, HttpServletResponse response)
            throws IOException {
        List<User> users = userDAO.getAllUsers();
        response.setContentType("application/json");
        response.setCharacterEncoding("UTF-8");
        PrintWriter out = response.getWriter();
        out.print(gson.toJson(users));
        out.flush();
    }

    private void addFeedback(HttpServletRequest request, HttpServletResponse response)
            throws IOException {
        Feedback feedback = new Feedback();
        feedback.setFromUserId(Integer.parseInt(request.getParameter("fromUserId")));
        feedback.setToUserId(Integer.parseInt(request.getParameter("toUserId")));
        feedback.setFeedbackType(request.getParameter("feedbackType"));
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
        response.sendRedirect(request.getContextPath() + "/admin/feedback/list");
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
        response.sendRedirect(request.getContextPath() + "/admin/feedback/list");
    }

    private void deleteFeedback(HttpServletRequest request, HttpServletResponse response)
            throws IOException {
        int feedbackId = Integer.parseInt(request.getParameter("feedbackId"));
        feedbackDAO.deleteFeedback(feedbackId);
        response.sendRedirect(request.getContextPath() + "/admin/feedback/list");
    }
}
