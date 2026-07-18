package com.studentmarks.servlet;

import com.studentmarks.dao.UserDAO;
import com.studentmarks.model.User;
import com.studentmarks.util.PasswordUtil;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet({"/admin/password", "/teacher/password", "/student/password"})
public class PasswordChangeServlet extends HttpServlet {
    private UserDAO userDAO = new UserDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        if (session == null) { response.sendRedirect(request.getContextPath() + "/login"); return; }
        String role = (String) session.getAttribute("role");
        String path = "/WEB-INF/views/" + role + "/password.jsp";
        request.getRequestDispatcher(path).forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        if (session == null) { response.sendRedirect(request.getContextPath() + "/login"); return; }

        int userId = (int) session.getAttribute("userId");
        String currentPassword = request.getParameter("currentPassword");
        String newPassword = request.getParameter("newPassword");
        String confirmPassword = request.getParameter("confirmPassword");

        User user = userDAO.getUserById(userId);

        if (user == null || !PasswordUtil.verify(currentPassword, user.getPassword())) {
            request.setAttribute("error", "Current password is incorrect");
        } else if (newPassword == null || newPassword.length() < 4) {
            request.setAttribute("error", "New password must be at least 4 characters");
        } else if (!newPassword.equals(confirmPassword)) {
            request.setAttribute("error", "New passwords do not match");
        } else {
            boolean updated = userDAO.updatePassword(userId, newPassword);
            if (updated) {
                request.setAttribute("success", "Password updated successfully!");
            } else {
                request.setAttribute("error", "Failed to update password");
            }
        }

        String role = (String) session.getAttribute("role");
        String path = "/WEB-INF/views/" + role + "/password.jsp";
        request.getRequestDispatcher(path).forward(request, response);
    }
}
