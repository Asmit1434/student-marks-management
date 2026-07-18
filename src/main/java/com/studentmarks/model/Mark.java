package com.studentmarks.model;

import java.util.Date;

public class Mark {
    private int markId;
    private int studentId;
    private int subjectId;
    private double marksObtained;
    private double maxMarks;
    private String examType;
    private Date examDate;
    private String studentName;
    private String subjectName;

    public Mark() {}

    public Mark(int markId, int studentId, int subjectId, double marksObtained, double maxMarks, String examType, Date examDate) {
        this.markId = markId;
        this.studentId = studentId;
        this.subjectId = subjectId;
        this.marksObtained = marksObtained;
        this.maxMarks = maxMarks;
        this.examType = examType;
        this.examDate = examDate;
    }

    public int getMarkId() { return markId; }
    public void setMarkId(int markId) { this.markId = markId; }
    public int getStudentId() { return studentId; }
    public void setStudentId(int studentId) { this.studentId = studentId; }
    public int getSubjectId() { return subjectId; }
    public void setSubjectId(int subjectId) { this.subjectId = subjectId; }
    public double getMarksObtained() { return marksObtained; }
    public void setMarksObtained(double marksObtained) { this.marksObtained = marksObtained; }
    public double getMaxMarks() { return maxMarks; }
    public void setMaxMarks(double maxMarks) { this.maxMarks = maxMarks; }
    public String getExamType() { return examType; }
    public void setExamType(String examType) { this.examType = examType; }
    public Date getExamDate() { return examDate; }
    public void setExamDate(Date examDate) { this.examDate = examDate; }
    public String getStudentName() { return studentName; }
    public void setStudentName(String studentName) { this.studentName = studentName; }
    public String getSubjectName() { return subjectName; }
    public void setSubjectName(String subjectName) { this.subjectName = subjectName; }

    public double getPercentage() {
        if (maxMarks == 0) return 0;
        return (marksObtained / maxMarks) * 100;
    }

    public String getGrade() {
        double percentage = getPercentage();
        if (percentage >= 90) return "A+";
        if (percentage >= 80) return "A";
        if (percentage >= 70) return "B+";
        if (percentage >= 60) return "B";
        if (percentage >= 50) return "C";
        if (percentage >= 40) return "D";
        return "F";
    }
}
