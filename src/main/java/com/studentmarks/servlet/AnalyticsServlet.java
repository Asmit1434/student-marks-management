package com.studentmarks.servlet;

import com.studentmarks.dao.*;
import com.studentmarks.model.*;
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.io.PrintWriter;
import java.util.*;
import com.google.gson.Gson;

@WebServlet("/admin/analytics")
public class AnalyticsServlet extends HttpServlet {
    private MarkDAO markDAO = new MarkDAO();
    private StudentDAO studentDAO = new StudentDAO();
    private SubjectDAO subjectDAO = new SubjectDAO();
    private Gson gson = new Gson();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        String type = request.getParameter("type");
        if (type == null) type = "overview";

        Map<String, Object> result = new HashMap<>();

        switch (type) {
            case "top-performers":
                result = getTopPerformers();
                break;
            case "bottom-performers":
                result = getBottomPerformers();
                break;
            case "exam-distribution":
                result = getExamTypeDistribution();
                break;
            case "subject-performance":
                result = getSubjectPerformance();
                break;
            case "gpa":
                result = getGPADistribution();
                break;
            default:
                result = getOverview();
        }

        response.setContentType("application/json");
        response.setCharacterEncoding("UTF-8");
        PrintWriter out = response.getWriter();
        out.print(gson.toJson(result));
        out.flush();
    }

    private Map<String, Object> getOverview() {
        Map<String, Object> result = new HashMap<>();
        List<Mark> allMarks = markDAO.getAllMarks();
        List<Student> allStudents = studentDAO.getAllStudents();

        // Calculate average percentage
        double totalPercentage = 0;
        for (Mark mark : allMarks) {
            totalPercentage += mark.getPercentage();
        }
        result.put("overallAverage", allMarks.isEmpty() ? 0 : Math.round(totalPercentage / allMarks.size() * 10.0) / 10.0);
        result.put("totalMarks", allMarks.size());
        result.put("totalStudents", allStudents.size());

        // Grade distribution
        Map<String, Integer> gradeDist = new LinkedHashMap<>();
        gradeDist.put("A+", 0); gradeDist.put("A", 0); gradeDist.put("B+", 0);
        gradeDist.put("B", 0); gradeDist.put("C", 0); gradeDist.put("D", 0); gradeDist.put("F", 0);
        for (Mark mark : allMarks) {
            String grade = mark.getGrade();
            gradeDist.put(grade, gradeDist.getOrDefault(grade, 0) + 1);
        }
        result.put("gradeDistribution", gradeDist);

        return result;
    }

    private Map<String, Object> getTopPerformers() {
        Map<String, Object> result = new HashMap<>();
        List<Student> students = studentDAO.getAllStudents();
        List<Map<String, Object>> performers = new ArrayList<>();

        for (Student student : students) {
            double avg = markDAO.getAverageMarks(student.getStudentId());
            int count = getMarkCountForStudent(student.getStudentId());
            if (count > 0) {
                Map<String, Object> perf = new HashMap<>();
                perf.put("name", student.getName());
                perf.put("enrollmentNo", student.getEnrollmentNo());
                perf.put("average", Math.round(avg * 10.0) / 10.0);
                perf.put("marksCount", count);
                perf.put("gpa", calculateGPA(avg));
                performers.add(perf);
            }
        }

        performers.sort((a, b) -> Double.compare((double) b.get("average"), (double) a.get("average")));
        if (performers.size() > 5) performers = performers.subList(0, 5);

        result.put("performers", performers);
        return result;
    }

    private Map<String, Object> getBottomPerformers() {
        Map<String, Object> result = new HashMap<>();
        List<Student> students = studentDAO.getAllStudents();
        List<Map<String, Object>> performers = new ArrayList<>();

        for (Student student : students) {
            double avg = markDAO.getAverageMarks(student.getStudentId());
            int count = getMarkCountForStudent(student.getStudentId());
            if (count > 0) {
                Map<String, Object> perf = new HashMap<>();
                perf.put("name", student.getName());
                perf.put("enrollmentNo", student.getEnrollmentNo());
                perf.put("average", Math.round(avg * 10.0) / 10.0);
                perf.put("marksCount", count);
                performers.add(perf);
            }
        }

        performers.sort((a, b) -> Double.compare((double) a.get("average"), (double) b.get("average")));
        if (performers.size() > 5) performers = performers.subList(0, 5);

        result.put("performers", performers);
        return result;
    }

    private Map<String, Object> getExamTypeDistribution() {
        Map<String, Object> result = new HashMap<>();
        List<Mark> allMarks = markDAO.getAllMarks();
        Map<String, Integer> distribution = new LinkedHashMap<>();

        for (Mark mark : allMarks) {
            String type = mark.getExamType();
            distribution.put(type, distribution.getOrDefault(type, 0) + 1);
        }

        result.put("distribution", distribution);
        return result;
    }

    private Map<String, Object> getSubjectPerformance() {
        Map<String, Object> result = new HashMap<>();
        List<Subject> subjects = subjectDAO.getAllSubjects();
        List<Mark> allMarks = markDAO.getAllMarks();

        List<String> names = new ArrayList<>();
        List<Double> averages = new ArrayList<>();
        List<Integer> counts = new ArrayList<>();

        for (Subject subject : subjects) {
            double total = 0;
            int count = 0;
            for (Mark mark : allMarks) {
                if (mark.getSubjectId() == subject.getSubjectId()) {
                    total += mark.getPercentage();
                    count++;
                }
            }
            names.add(subject.getSubjectName());
            averages.add(count > 0 ? Math.round(total / count * 10.0) / 10.0 : 0);
            counts.add(count);
        }

        result.put("subjectNames", names);
        result.put("subjectAverages", averages);
        result.put("subjectCounts", counts);
        return result;
    }

    private Map<String, Object> getGPADistribution() {
        Map<String, Object> result = new HashMap<>();
        List<Student> students = studentDAO.getAllStudents();
        Map<String, Integer> gpaBuckets = new LinkedHashMap<>();
        gpaBuckets.put("4.0", 0);
        gpaBuckets.put("3.5-3.9", 0);
        gpaBuckets.put("3.0-3.4", 0);
        gpaBuckets.put("2.5-2.9", 0);
        gpaBuckets.put("2.0-2.4", 0);
        gpaBuckets.put("Below 2.0", 0);

        for (Student student : students) {
            double avg = markDAO.getAverageMarks(student.getStudentId());
            if (getMarkCountForStudent(student.getStudentId()) == 0) continue;
            double gpa = calculateGPA(avg);

            if (gpa >= 4.0) gpaBuckets.put("4.0", gpaBuckets.get("4.0") + 1);
            else if (gpa >= 3.5) gpaBuckets.put("3.5-3.9", gpaBuckets.get("3.5-3.9") + 1);
            else if (gpa >= 3.0) gpaBuckets.put("3.0-3.4", gpaBuckets.get("3.0-3.4") + 1);
            else if (gpa >= 2.5) gpaBuckets.put("2.5-2.9", gpaBuckets.get("2.5-2.9") + 1);
            else if (gpa >= 2.0) gpaBuckets.put("2.0-2.4", gpaBuckets.get("2.0-2.4") + 1);
            else gpaBuckets.put("Below 2.0", gpaBuckets.get("Below 2.0") + 1);
        }

        result.put("distribution", gpaBuckets);
        return result;
    }

    private int getMarkCountForStudent(int studentId) {
        List<Mark> marks = markDAO.getMarksByStudent(studentId);
        return marks.size();
    }

    private double calculateGPA(double percentage) {
        if (percentage >= 90) return 4.0;
        if (percentage >= 80) return 3.5;
        if (percentage >= 70) return 3.0;
        if (percentage >= 60) return 2.5;
        if (percentage >= 50) return 2.0;
        if (percentage >= 40) return 1.5;
        return 0.0;
    }
}
