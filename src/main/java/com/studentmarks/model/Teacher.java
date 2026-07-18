package com.studentmarks.model;

public class Teacher {
    private int teacherId;
    private int userId;
    private String name;
    private String department;

    public Teacher() {}

    public Teacher(int teacherId, int userId, String name, String department) {
        this.teacherId = teacherId;
        this.userId = userId;
        this.name = name;
        this.department = department;
    }

    public int getTeacherId() { return teacherId; }
    public void setTeacherId(int teacherId) { this.teacherId = teacherId; }
    public int getUserId() { return userId; }
    public void setUserId(int userId) { this.userId = userId; }
    public String getName() { return name; }
    public void setName(String name) { this.name = name; }
    public String getDepartment() { return department; }
    public void setDepartment(String department) { this.department = department; }
}
