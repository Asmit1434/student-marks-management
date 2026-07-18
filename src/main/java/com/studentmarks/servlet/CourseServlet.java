package com.studentmarks.servlet;

import com.studentmarks.dao.CourseDAO;
import com.studentmarks.dao.TeacherDAO;
import com.studentmarks.model.Course;
import com.studentmarks.model.Teacher;
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.util.List;

@WebServlet("/admin/courses/*")
public class CourseServlet extends HttpServlet {
    private CourseDAO courseDAO;
    private TeacherDAO teacherDAO;

    @Override
    public void init() throws ServletException {
        courseDAO = new CourseDAO();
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

        String pathInfo = request.getPathInfo();
        String action = (pathInfo == null) ? "/list" : pathInfo;

        switch (action) {
            case "/list":
                listCourses(request, response);
                break;
            case "/view":
                viewCourse(request, response);
                break;
            default:
                listCourses(request, response);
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

        String pathInfo = request.getPathInfo();
        String action = (pathInfo == null) ? "/add" : pathInfo;

        switch (action) {
            case "/add":
                addCourse(request, response);
                break;
            case "/update":
                updateCourse(request, response);
                break;
            case "/delete":
                deleteCourse(request, response);
                break;
            default:
                listCourses(request, response);
        }
    }

    private void listCourses(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        List<Course> courses = courseDAO.getAllCourses();
        List<Teacher> teachers = teacherDAO.getAllTeachers();
        request.setAttribute("courses", courses);
        request.setAttribute("teachers", teachers);
        request.getRequestDispatcher("/WEB-INF/views/admin/courses.jsp").forward(request, response);
    }

    private void viewCourse(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        int courseId = Integer.parseInt(request.getParameter("id"));
        Course course = courseDAO.getCourseById(courseId);
        request.setAttribute("course", course);
        request.getRequestDispatcher("/WEB-INF/views/admin/viewCourse.jsp").forward(request, response);
    }

    private void addCourse(HttpServletRequest request, HttpServletResponse response)
            throws IOException {
        Course course = new Course();
        course.setCourseName(request.getParameter("courseName"));
        course.setDescription(request.getParameter("description"));
        course.setTeacherId(Integer.parseInt(request.getParameter("teacherId")));

        courseDAO.addCourse(course);
        response.sendRedirect(request.getContextPath() + "/admin/courses/list");
    }

    private void updateCourse(HttpServletRequest request, HttpServletResponse response)
            throws IOException {
        Course course = new Course();
        course.setCourseId(Integer.parseInt(request.getParameter("courseId")));
        course.setCourseName(request.getParameter("courseName"));
        course.setDescription(request.getParameter("description"));
        course.setTeacherId(Integer.parseInt(request.getParameter("teacherId")));

        courseDAO.updateCourse(course);
        response.sendRedirect(request.getContextPath() + "/admin/courses/list");
    }

    private void deleteCourse(HttpServletRequest request, HttpServletResponse response)
            throws IOException {
        int courseId = Integer.parseInt(request.getParameter("courseId"));
        courseDAO.deleteCourse(courseId);
        response.sendRedirect(request.getContextPath() + "/admin/courses/list");
    }
}
