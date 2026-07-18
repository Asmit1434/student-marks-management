package com.studentmarks.servlet;

import com.studentmarks.dao.UserDAO;
import com.studentmarks.dao.StudentDAO;
import com.studentmarks.dao.TeacherDAO;
import com.studentmarks.model.User;
import com.studentmarks.model.Student;
import com.studentmarks.model.Teacher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.util.List;

@WebServlet("/admin/users/*")
public class AdminUserServlet extends HttpServlet {
    private UserDAO userDAO = new UserDAO();
    private StudentDAO studentDAO = new StudentDAO();
    private TeacherDAO teacherDAO = new TeacherDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        if (session == null || !"ADMIN".equals(session.getAttribute("role"))) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        String pathInfo = request.getPathInfo();
        if (pathInfo == null) pathInfo = "/list";

        switch (pathInfo) {
            case "/list":
                List<User> users = userDAO.getAllUsers();
                List<Student> students = studentDAO.getAllStudents();
                List<Teacher> teachers = teacherDAO.getAllTeachers();
                request.setAttribute("users", users);
                request.setAttribute("students", students);
                request.setAttribute("teachers", teachers);
                request.getRequestDispatcher("/WEB-INF/views/admin/users.jsp").forward(request, response);
                break;
            case "/search":
                String keyword = request.getParameter("keyword");
                if (keyword == null) keyword = "";
                List<User> filteredUsers = userDAO.searchUsers(keyword);
                response.setContentType("application/json");
                response.setCharacterEncoding("UTF-8");
                com.google.gson.Gson gson = new com.google.gson.Gson();
                gson.toJson(filteredUsers, response.getWriter());
                break;
            default:
                response.sendRedirect(request.getContextPath() + "/admin/users/list");
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        if (session == null || !"ADMIN".equals(session.getAttribute("role"))) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        String pathInfo = request.getPathInfo();
        if (pathInfo == null) pathInfo = "/list";

        switch (pathInfo) {
            case "/add":
                addUser(request, response);
                break;
            case "/update":
                updateUser(request, response);
                break;
            case "/delete":
                deleteUser(request, response);
                break;
            default:
                response.sendRedirect(request.getContextPath() + "/admin/users/list");
        }
    }

    private void addUser(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String username = request.getParameter("username");
        String password = request.getParameter("password");
        String name = request.getParameter("name");
        String role = request.getParameter("role");

        User user = new User();
        user.setUsername(username);
        user.setPassword(password);
        user.setName(name);
        user.setRole(role);

        boolean created = userDAO.createUser(user);

        if (created && "STUDENT".equals(role)) {
            // Auto-create student record
            String enrollmentNo = request.getParameter("enrollmentNo");
            String email = request.getParameter("email");
            String phone = request.getParameter("phone");

            if (enrollmentNo != null && !enrollmentNo.trim().isEmpty()) {
                // Get the newly created user's ID
                User newUser = userDAO.authenticate(username, password);
                if (newUser != null) {
                    Student student = new Student();
                    student.setUserId(newUser.getUserId());
                    student.setEnrollmentNo(enrollmentNo);
                    student.setName(name);
                    student.setEmail(email);
                    student.setPhone(phone);
                    studentDAO.createStudent(student);
                }
            }
        } else if (created && "TEACHER".equals(role)) {
            // Auto-create teacher record
            String department = request.getParameter("department");
            User newUser = userDAO.authenticate(username, password);
            if (newUser != null) {
                Teacher teacher = new Teacher();
                teacher.setUserId(newUser.getUserId());
                teacher.setName(name);
                teacher.setDepartment(department);
                teacherDAO.createTeacher(teacher);
            }
        }

        response.sendRedirect(request.getContextPath() + "/admin/users/list");
    }

    private void updateUser(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        int userId = Integer.parseInt(request.getParameter("userId"));
        String username = request.getParameter("username");
        String name = request.getParameter("name");

        User user = new User();
        user.setUserId(userId);
        user.setUsername(username);
        user.setName(name);

        userDAO.updateUser(user);
        response.sendRedirect(request.getContextPath() + "/admin/users/list");
    }

    private void deleteUser(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        int userId = Integer.parseInt(request.getParameter("userId"));
        userDAO.deleteUser(userId);
        response.sendRedirect(request.getContextPath() + "/admin/users/list");
    }
}
