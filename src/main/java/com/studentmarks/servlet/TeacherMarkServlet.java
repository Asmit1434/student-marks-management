package com.studentmarks.servlet;

import com.studentmarks.dao.*;
import com.studentmarks.model.*;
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

@WebServlet("/teacher/marks/*")
public class TeacherMarkServlet extends HttpServlet {
    private MarkDAO markDAO;
    private StudentDAO studentDAO;
    private SubjectDAO subjectDAO;
    private TeacherDAO teacherDAO;
    private CourseDAO courseDAO;
    private Gson gson;
    private SimpleDateFormat dateFormat;

    @Override
    public void init() throws ServletException {
        markDAO = new MarkDAO();
        studentDAO = new StudentDAO();
        subjectDAO = new SubjectDAO();
        teacherDAO = new TeacherDAO();
        courseDAO = new CourseDAO();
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

        User user = (User) session.getAttribute("user");
        Teacher teacher = teacherDAO.getTeacherByUserId(user.getUserId());

        String pathInfo = request.getPathInfo();
        String action = (pathInfo == null) ? "/list" : pathInfo;

        switch (action) {
            case "/list":
                listMarks(request, response, teacher);
                break;
            case "/getSubjects":
                getSubjectsByCourse(request, response);
                break;
            case "/getStudents":
                getStudents(request, response);
                break;
            default:
                listMarks(request, response, teacher);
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
                addMark(request, response);
                break;
            case "/update":
                updateMark(request, response);
                break;
            case "/delete":
                deleteMark(request, response);
                break;
            default:
                response.sendRedirect(request.getContextPath() + "/teacher/dashboard");
        }
    }

    private void listMarks(HttpServletRequest request, HttpServletResponse response, Teacher teacher)
            throws ServletException, IOException {
        List<Student> students = studentDAO.getAllStudents();
        List<Course> courses = courseDAO.getCoursesByTeacher(teacher.getTeacherId());
        List<Subject> subjects = subjectDAO.getAllSubjects();
        List<Mark> marks = markDAO.getMarksByTeacher(teacher.getTeacherId());

        request.setAttribute("students", students);
        request.setAttribute("courses", courses);
        request.setAttribute("subjects", subjects);
        request.setAttribute("marks", marks);
        request.getRequestDispatcher("/WEB-INF/views/teacher/marks.jsp").forward(request, response);
    }

    private void getSubjectsByCourse(HttpServletRequest request, HttpServletResponse response)
            throws IOException {
        int courseId = Integer.parseInt(request.getParameter("courseId"));
        List<Subject> subjects = subjectDAO.getSubjectsByCourse(courseId);
        response.setContentType("application/json");
        response.setCharacterEncoding("UTF-8");
        PrintWriter out = response.getWriter();
        out.print(gson.toJson(subjects));
        out.flush();
    }

    private void getStudents(HttpServletRequest request, HttpServletResponse response)
            throws IOException {
        List<Student> students = studentDAO.getAllStudents();
        response.setContentType("application/json");
        response.setCharacterEncoding("UTF-8");
        PrintWriter out = response.getWriter();
        out.print(gson.toJson(students));
        out.flush();
    }

    private void addMark(HttpServletRequest request, HttpServletResponse response)
            throws IOException {
        Mark mark = new Mark();
        mark.setStudentId(Integer.parseInt(request.getParameter("studentId")));
        mark.setSubjectId(Integer.parseInt(request.getParameter("subjectId")));
        mark.setMarksObtained(Double.parseDouble(request.getParameter("marksObtained")));
        mark.setMaxMarks(Double.parseDouble(request.getParameter("maxMarks")));
        mark.setExamType(request.getParameter("examType"));

        try {
            mark.setExamDate(dateFormat.parse(request.getParameter("examDate")));
        } catch (ParseException e) {
            mark.setExamDate(new Date());
        }

        markDAO.addMark(mark);
        response.sendRedirect(request.getContextPath() + "/teacher/marks/list");
    }

    private void updateMark(HttpServletRequest request, HttpServletResponse response)
            throws IOException {
        Mark mark = new Mark();
        mark.setMarkId(Integer.parseInt(request.getParameter("markId")));
        mark.setMarksObtained(Double.parseDouble(request.getParameter("marksObtained")));
        mark.setMaxMarks(Double.parseDouble(request.getParameter("maxMarks")));
        mark.setExamType(request.getParameter("examType"));

        try {
            mark.setExamDate(dateFormat.parse(request.getParameter("examDate")));
        } catch (ParseException e) {
            mark.setExamDate(new Date());
        }

        markDAO.updateMark(mark);
        response.sendRedirect(request.getContextPath() + "/teacher/marks/list");
    }

    private void deleteMark(HttpServletRequest request, HttpServletResponse response)
            throws IOException {
        int markId = Integer.parseInt(request.getParameter("markId"));
        markDAO.deleteMark(markId);
        response.sendRedirect(request.getContextPath() + "/teacher/marks/list");
    }
}
