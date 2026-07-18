package com.studentmarks.servlet;

import com.studentmarks.dao.*;
import com.studentmarks.model.*;
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.util.List;

@WebServlet("/student/dashboard")
public class StudentDashboardServlet extends HttpServlet {
    private StudentDAO studentDAO;
    private MarkDAO markDAO;

    @Override
    public void init() throws ServletException {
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
        Student student = studentDAO.getStudentByUserId(user.getUserId());

        if (student != null) {
            List<Mark> marks = markDAO.getMarksByStudent(student.getStudentId());
            double averageMarks = markDAO.getAverageMarks(student.getStudentId());

            double highestMark = 0;
            java.util.Set<String> subjects = new java.util.HashSet<>();
            for (Mark m : marks) {
                if (m.getPercentage() > highestMark) highestMark = m.getPercentage();
                subjects.add(m.getSubjectName());
            }

            java.text.SimpleDateFormat sdf = new java.text.SimpleDateFormat("dd MMM yyyy");
            String currentDate = sdf.format(new java.util.Date());

            List<Mark> recentMarks = marks.size() > 5 ? marks.subList(0, 5) : marks;

            request.setAttribute("student", student);
            request.setAttribute("marks", marks);
            request.setAttribute("averageMarks", averageMarks);
            request.setAttribute("highestMark", highestMark);
            request.setAttribute("subjectsEnrolled", subjects.size());
            request.setAttribute("currentDate", currentDate);
            request.setAttribute("recentMarks", recentMarks);
        }

        request.getRequestDispatcher("/WEB-INF/views/student/dashboard.jsp").forward(request, response);
    }
}
