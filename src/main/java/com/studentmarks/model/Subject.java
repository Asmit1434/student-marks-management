package com.studentmarks.model;

public class Subject {
    private int subjectId;
    private String subjectName;
    private int courseId;
    private int credits;

    public Subject() {}

    public Subject(int subjectId, String subjectName, int courseId, int credits) {
        this.subjectId = subjectId;
        this.subjectName = subjectName;
        this.courseId = courseId;
        this.credits = credits;
    }

    public int getSubjectId() { return subjectId; }
    public void setSubjectId(int subjectId) { this.subjectId = subjectId; }
    public String getSubjectName() { return subjectName; }
    public void setSubjectName(String subjectName) { this.subjectName = subjectName; }
    public int getCourseId() { return courseId; }
    public void setCourseId(int courseId) { this.courseId = courseId; }
    public int getCredits() { return credits; }
    public void setCredits(int credits) { this.credits = credits; }
}
