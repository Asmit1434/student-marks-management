package com.studentmarks.servlet;

import com.studentmarks.dao.*;
import com.studentmarks.model.*;
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.util.List;

@WebServlet("/teacher/dashboard")
public class TeacherDashboardServlet extends HttpServlet {
    private TeacherDAO teacherDAO;
    private CourseDAO courseDAO;
    private StudentDAO studentDAO;
    private MarkDAO markDAO;

    @Override
    public void init() throws ServletException {
        teacherDAO = new TeacherDAO();
        courseDAO = new CourseDAO();
        studentDAO = new StudentDAO();
        markDAO = new MarkDAO();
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
        Teacher teacher = teacherDAO.getTeacherByUserId(user.getUserId());

        if (teacher != null) {
            List<Course> courses = courseDAO.getCoursesByTeacher(teacher.getTeacherId());
            List<Mark> marks = markDAO.getMarksByTeacher(teacher.getTeacherId());
            request.setAttribute("teacher", teacher);
            request.setAttribute("courses", courses);
            request.setAttribute("studentCount", studentDAO.getStudentCount());
            request.setAttribute("marksCount", marks.size());
        }

        request.getRequestDispatcher("/WEB-INF/views/teacher/dashboard.jsp").forward(request, response);
    }
}
