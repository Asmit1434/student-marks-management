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

@WebServlet("/admin/chart-data")
public class ChartDataServlet extends HttpServlet {
    private MarkDAO markDAO;
    private SubjectDAO subjectDAO;
    private Gson gson;

    @Override
    public void init() throws ServletException {
        markDAO = new MarkDAO();
        subjectDAO = new SubjectDAO();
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

        List<Subject> subjects = subjectDAO.getAllSubjects();
        List<Mark> allMarks = markDAO.getAllMarks();

        List<String> subjectNames = new ArrayList<>();
        List<Double> subjectAverages = new ArrayList<>();

        for (Subject subject : subjects) {
            double total = 0;
            int count = 0;
            for (Mark mark : allMarks) {
                if (mark.getSubjectId() == subject.getSubjectId()) {
                    total += mark.getMarksObtained();
                    count++;
                }
            }
            subjectNames.add(subject.getSubjectName());
            subjectAverages.add(count > 0 ? Math.round((total / count) * 100.0) / 100.0 : 0);
        }

        Map<String, Integer> gradeDistribution = new LinkedHashMap<>();
        gradeDistribution.put("A+", 0);
        gradeDistribution.put("A", 0);
        gradeDistribution.put("B+", 0);
        gradeDistribution.put("B", 0);
        gradeDistribution.put("C", 0);
        gradeDistribution.put("D", 0);
        gradeDistribution.put("F", 0);

        for (Mark mark : allMarks) {
            String grade = mark.getGrade();
            gradeDistribution.put(grade, gradeDistribution.getOrDefault(grade, 0) + 1);
        }

        Map<String, Object> result = new HashMap<>();
        result.put("subjectNames", subjectNames);
        result.put("subjectAverages", subjectAverages);
        result.put("gradeDistribution", gradeDistribution);

        response.setContentType("application/json");
        response.setCharacterEncoding("UTF-8");
        PrintWriter out = response.getWriter();
        out.print(gson.toJson(result));
        out.flush();
    }
}
