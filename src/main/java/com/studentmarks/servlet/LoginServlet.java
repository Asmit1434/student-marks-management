package com.studentmarks.servlet;

import com.studentmarks.dao.UserDAO;
import com.studentmarks.dao.TeacherDAO;
import com.studentmarks.dao.StudentDAO;
import com.studentmarks.model.User;
import com.studentmarks.model.Teacher;
import com.studentmarks.model.Student;
import com.studentmarks.util.DataInitializer;
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {
    private UserDAO userDAO;

    @Override
    public void init() throws ServletException {
        userDAO = new UserDAO();
        DataInitializer.initializeData();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        if (session != null && session.getAttribute("user") != null) {
            User user = (User) session.getAttribute("user");
            redirectBasedOnRole(user.getRole(), request, response);
            return;
        }
        request.getRequestDispatcher("/WEB-INF/views/login.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String username = request.getParameter("username");
        String password = request.getParameter("password");

        User user = userDAO.authenticate(username, password);

        if (user != null) {
            HttpSession session = request.getSession();
            session.setAttribute("user", user);
            session.setAttribute("userId", user.getUserId());
            session.setAttribute("role", user.getRole());
            session.setAttribute("name", user.getName());

            if ("TEACHER".equals(user.getRole())) {
                Teacher teacher = new TeacherDAO().getTeacherByUserId(user.getUserId());
                if (teacher != null) session.setAttribute("teacherId", teacher.getTeacherId());
            } else if ("STUDENT".equals(user.getRole())) {
                Student student = new StudentDAO().getStudentByUserId(user.getUserId());
                if (student != null) session.setAttribute("studentId", student.getStudentId());
            }

            redirectBasedOnRole(user.getRole(), request, response);
        } else {
            request.setAttribute("error", "Invalid username or password");
            request.getRequestDispatcher("/WEB-INF/views/login.jsp").forward(request, response);
        }
    }

    private void redirectBasedOnRole(String role, HttpServletRequest request, HttpServletResponse response) throws IOException {
        switch (role) {
            case "ADMIN":
                response.sendRedirect(request.getContextPath() + "/admin/dashboard");
                break;
            case "TEACHER":
                response.sendRedirect(request.getContextPath() + "/teacher/dashboard");
                break;
            case "STUDENT":
                response.sendRedirect(request.getContextPath() + "/student/dashboard");
                break;
            default:
                response.sendRedirect(request.getContextPath() + "/login");
        }
    }
}
