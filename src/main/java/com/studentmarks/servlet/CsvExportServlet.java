package com.studentmarks.servlet;

import com.studentmarks.dao.MarkDAO;
import com.studentmarks.model.Mark;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.io.PrintWriter;
import java.util.List;

@WebServlet({"/admin/marks/export", "/teacher/marks/export", "/student/marks/export"})
public class CsvExportServlet extends HttpServlet {
    private MarkDAO markDAO = new MarkDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        if (session == null) { response.sendRedirect(request.getContextPath() + "/login"); return; }

        String servletPath = request.getServletPath();
        List<Mark> marks = null;
        String filename = "marks_export.csv";

        if (servletPath.contains("/admin/")) {
            marks = markDAO.getAllMarks();
            filename = "all_marks_export.csv";
        } else if (servletPath.contains("/teacher/")) {
            int teacherId = (int) session.getAttribute("teacherId");
            marks = markDAO.getMarksByTeacher(teacherId);
            filename = "teacher_marks_export.csv";
        } else if (servletPath.contains("/student/")) {
            int studentId = (int) session.getAttribute("studentId");
            marks = markDAO.getMarksByStudent(studentId);
            filename = "my_marks_export.csv";
        }

        response.setContentType("text/csv");
        response.setHeader("Content-Disposition", "attachment;filename=" + filename);

        PrintWriter out = response.getWriter();
        out.println("Student,Subject,Marks Obtained,Max Marks,Percentage,Grade,Exam Type,Exam Date");

        if (marks != null) {
            for (Mark m : marks) {
                out.println(String.format("\"%s\",\"%s\",%.1f,%d,%.1f%%,%s,\"%s\",\"%s\"",
                    escapeCsv(m.getStudentName()),
                    escapeCsv(m.getSubjectName()),
                    m.getMarksObtained(),
                    m.getMaxMarks(),
                    m.getPercentage(),
                    m.getGrade(),
                    escapeCsv(m.getExamType()),
                    m.getExamDate() != null ? m.getExamDate().toString() : "N/A"
                ));
            }
        }

        out.flush();
    }

    private String escapeCsv(String value) {
        if (value == null) return "";
        return value.replace("\"", "\"\"");
    }
}
