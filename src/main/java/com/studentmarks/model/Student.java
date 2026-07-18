package com.studentmarks.model;

import java.util.Date;

public class Student {
    private int studentId;
    private int userId;
    private String enrollmentNo;
    private String name;
    private String email;
    private String phone;
    private Date enrollmentDate;

    public Student() {}

    public Student(int studentId, int userId, String enrollmentNo, String name, String email, String phone, Date enrollmentDate) {
        this.studentId = studentId;
        this.userId = userId;
        this.enrollmentNo = enrollmentNo;
        this.name = name;
        this.email = email;
        this.phone = phone;
        this.enrollmentDate = enrollmentDate;
    }

    public int getStudentId() { return studentId; }
    public void setStudentId(int studentId) { this.studentId = studentId; }
    public int getUserId() { return userId; }
    public void setUserId(int userId) { this.userId = userId; }
    public String getEnrollmentNo() { return enrollmentNo; }
    public void setEnrollmentNo(String enrollmentNo) { this.enrollmentNo = enrollmentNo; }
    public String getName() { return name; }
    public void setName(String name) { this.name = name; }
    public String getEmail() { return email; }
    public void setEmail(String email) { this.email = email; }
    public String getPhone() { return phone; }
    public void setPhone(String phone) { this.phone = phone; }
    public Date getEnrollmentDate() { return enrollmentDate; }
    public void setEnrollmentDate(Date enrollmentDate) { this.enrollmentDate = enrollmentDate; }
}
