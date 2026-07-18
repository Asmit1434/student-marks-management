package com.studentmarks.servlet;

import com.studentmarks.dao.*;
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet("/admin/dashboard")
public class AdminDashboardServlet extends HttpServlet {
    private StudentDAO studentDAO;
    private CourseDAO courseDAO;
    private MarkDAO markDAO;
    private TeacherDAO teacherDAO;

    @Override
    public void init() throws ServletException {
        studentDAO = new StudentDAO();
        courseDAO = new CourseDAO();
        markDAO = new MarkDAO();
        teacherDAO = new TeacherDAO();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        request.setAttribute("totalStudents", studentDAO.getStudentCount());
        request.setAttribute("totalCourses", courseDAO.getCourseCount());
        request.setAttribute("totalTeachers", teacherDAO.getAllTeachers().size());
        request.setAttribute("totalMarks", markDAO.getMarkCount());
        request.setAttribute("averageMarks", markDAO.getOverallAverage());

        request.getRequestDispatcher("/WEB-INF/views/admin/dashboard.jsp").forward(request, response);
    }
}
