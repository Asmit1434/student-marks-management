package com.studentmarks.servlet;

import com.studentmarks.dao.StudentDAO;
import com.studentmarks.model.Student;
import com.studentmarks.model.User;
import com.studentmarks.dao.UserDAO;
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.io.PrintWriter;
import java.util.Date;
import java.util.List;
import com.google.gson.Gson;

@WebServlet("/admin/students/*")
public class StudentServlet extends HttpServlet {
    private StudentDAO studentDAO;
    private UserDAO userDAO;
    private Gson gson;

    @Override
    public void init() throws ServletException {
        studentDAO = new StudentDAO();
        userDAO = new UserDAO();
        gson = new Gson();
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
                listStudents(request, response);
                break;
            case "/search":
                searchStudents(request, response);
                break;
            case "/view":
                viewStudent(request, response);
                break;
            case "/export":
                exportStudents(request, response);
                break;
            default:
                listStudents(request, response);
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
                addStudent(request, response);
                break;
            case "/update":
                updateStudent(request, response);
                break;
            case "/delete":
                deleteStudent(request, response);
                break;
            default:
                listStudents(request, response);
        }
    }

    private void listStudents(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        List<Student> students = studentDAO.getAllStudents();
        request.setAttribute("students", students);
        request.getRequestDispatcher("/WEB-INF/views/admin/students.jsp").forward(request, response);
    }

    private void searchStudents(HttpServletRequest request, HttpServletResponse response)
            throws IOException {
        String keyword = request.getParameter("keyword");
        List<Student> students = studentDAO.searchStudents(keyword);
        response.setContentType("application/json");
        response.setCharacterEncoding("UTF-8");
        PrintWriter out = response.getWriter();
        out.print(gson.toJson(students));
        out.flush();
    }

    private void viewStudent(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String idParam = request.getParameter("id");
        if (idParam == null || idParam.isEmpty()) {
            response.sendRedirect(request.getContextPath() + "/admin/students/list");
            return;
        }
        int studentId = Integer.parseInt(idParam);
        Student student = studentDAO.getStudentById(studentId);
        request.setAttribute("student", student);
        request.getRequestDispatcher("/WEB-INF/views/admin/viewStudent.jsp").forward(request, response);
    }

    private void addStudent(HttpServletRequest request, HttpServletResponse response)
            throws IOException {
        Student student = new Student();
        student.setEnrollmentNo(request.getParameter("enrollmentNo"));
        student.setName(request.getParameter("name"));
        student.setEmail(request.getParameter("email"));
        student.setPhone(request.getParameter("phone"));
        student.setEnrollmentDate(new Date());

        User user = new User();
        user.setUsername(request.getParameter("enrollmentNo"));
        user.setPassword("student123");
        user.setRole("STUDENT");
        user.setName(request.getParameter("name"));

        if (userDAO.createUser(user)) {
            student.setUserId(user.getUserId());
            studentDAO.addStudent(student);
        }

        response.sendRedirect(request.getContextPath() + "/admin/students/list");
    }

    private void updateStudent(HttpServletRequest request, HttpServletResponse response)
            throws IOException {
        String idParam = request.getParameter("studentId");
        if (idParam == null || idParam.isEmpty()) {
            response.sendRedirect(request.getContextPath() + "/admin/students/list");
            return;
        }
        Student student = new Student();
        student.setStudentId(Integer.parseInt(idParam));
        student.setEnrollmentNo(request.getParameter("enrollmentNo"));
        student.setName(request.getParameter("name"));
        student.setEmail(request.getParameter("email"));
        student.setPhone(request.getParameter("phone"));

        studentDAO.updateStudent(student);
        response.sendRedirect(request.getContextPath() + "/admin/students/list");
    }

    private void deleteStudent(HttpServletRequest request, HttpServletResponse response)
            throws IOException {
        String idParam = request.getParameter("studentId");
        if (idParam != null && !idParam.isEmpty()) {
            try {
                int studentId = Integer.parseInt(idParam);
                studentDAO.deleteStudent(studentId);
            } catch (NumberFormatException e) {
                e.printStackTrace();
            }
        }
        response.sendRedirect(request.getContextPath() + "/admin/students/list");
    }

    private void exportStudents(HttpServletRequest request, HttpServletResponse response)
            throws IOException {
        List<Student> students = studentDAO.getAllStudents();
        response.setContentType("text/csv");
        response.setHeader("Content-Disposition", "attachment;filename=students.csv");

        PrintWriter out = response.getWriter();
        out.println("Enrollment No,Name,Email,Phone,Enrollment Date");
        for (Student s : students) {
            out.println(String.format("\"%s\",\"%s\",\"%s\",\"%s\",\"%s\"",
                s.getEnrollmentNo(),
                s.getName(),
                s.getEmail() != null ? s.getEmail() : "",
                s.getPhone() != null ? s.getPhone() : "",
                s.getEnrollmentDate() != null ? s.getEnrollmentDate().toString() : ""));
        }
        out.flush();
    }
}
