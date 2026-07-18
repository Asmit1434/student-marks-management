<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>
<!DOCTYPE html>
<html lang="en" data-theme="light">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Teacher Dashboard - SMS</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
    <div class="app-layout">
        <nav class="sidebar" id="sidebar">
            <div class="sidebar-brand"><div class="sidebar-brand-icon"><i class="bi bi-mortarboard-fill"></i></div><div class="sidebar-brand-text"><h3>SMS</h3><span>Teacher Panel</span></div></div>
            <div class="sidebar-nav">
                <div class="sidebar-section"><div class="sidebar-section-title">Main</div><ul><li class="nav-item active"><a href="${pageContext.request.contextPath}/teacher/dashboard"><i class="bi bi-grid-1x2-fill"></i><span>Dashboard</span></a></li></ul></div>
                <div class="sidebar-section"><div class="sidebar-section-title">Management</div><ul>
                    <li class="nav-item"><a href="${pageContext.request.contextPath}/teacher/marks/list"><i class="bi bi-pencil-square"></i><span>Marks</span></a></li>
                    <li class="nav-item"><a href="${pageContext.request.contextPath}/teacher/feedback/list"><i class="bi bi-chat-heart"></i><span>Feedback</span></a></li>
                </ul></div>
                <div class="sidebar-section"><div class="sidebar-section-title">Account</div><ul>
                    <li class="nav-item"><a href="${pageContext.request.contextPath}/teacher/password"><i class="bi bi-key-fill"></i><span>Change Password</span></a></li>
                    <li class="nav-item"><a href="${pageContext.request.contextPath}/logout" style="color:#ef4444;"><i class="bi bi-box-arrow-left"></i><span>Logout</span></a></li>
                </ul></div>
            </div>
            <div class="sidebar-footer"><div class="sidebar-user"><div class="sidebar-avatar teacher">T</div><div class="sidebar-user-info"><div class="sidebar-user-name">${sessionScope.name}</div><div class="sidebar-user-role">Teacher</div></div></div></div>
        </nav>

        <main class="main-content">
            <div class="top-bar"><div class="top-bar-left"><button class="mobile-menu-btn" onclick="toggleSidebar()"><i class="bi bi-list"></i></button><h1>Teacher Dashboard</h1></div><div class="top-bar-right"><button class="theme-toggle" onclick="toggleTheme()"><i class="bi bi-moon-fill" id="themeIcon"></i></button></div></div>

            <div class="content-area">
                <div class="welcome-section animate-slide-up">
                    <div class="welcome-text"><span class="welcome-badge"><i class="bi bi-person-workspace"></i> Teacher</span><h1>Welcome, ${sessionScope.name}!</h1><p>Manage your assigned courses and student marks. View analytics and keep track of student performance.</p></div>
                    <div class="welcome-stats">
                        <div class="welcome-stat-card"><div class="welcome-stat-icon"><i class="bi bi-book"></i></div><div><div class="welcome-stat-value">${courses.size()}</div><div class="welcome-stat-label">My Courses</div></div></div>
                        <div class="welcome-stat-card"><div class="welcome-stat-icon"><i class="bi bi-people"></i></div><div><div class="welcome-stat-value">${studentCount}</div><div class="welcome-stat-label">Total Students</div></div></div>
                        <div class="welcome-stat-card"><div class="welcome-stat-icon"><i class="bi bi-pencil-square"></i></div><div><div class="welcome-stat-value">${marksCount}</div><div class="welcome-stat-label">Marks Entered</div></div></div>
                    </div>
                </div>

                <h2 class="section-title animate-slide-up"><i class="bi bi-book" style="color:var(--primary);margin-right:8px;"></i>My Assigned Courses</h2>
                <div class="grid-3 animate-slide-up">
                    <c:forEach var="course" items="${courses}">
                        <div class="card" style="padding:0;overflow:hidden;">
                            <div style="padding:20px;">
                                <div style="display:flex;align-items:center;gap:12px;margin-bottom:16px;"><div style="width:48px;height:48px;border-radius:12px;background:linear-gradient(135deg,#10b981,#059669);display:flex;align-items:center;justify-content:center;color:#fff;font-size:20px;"><i class="bi bi-book-half"></i></div><div><h3 style="margin:0;font-size:16px;">${course.courseName}</h3><span style="font-size:13px;color:var(--text-secondary);">${course.description}</span></div></div>
                            </div>
                            <div class="card-footer" style="display:flex;gap:8px;padding:12px 20px;">
                                <a href="${pageContext.request.contextPath}/teacher/marks/list?courseId=${course.courseId}" class="btn btn-success btn-sm" style="flex:1;"><i class="bi bi-pencil-square"></i>Enter Marks</a>
                                <a href="${pageContext.request.contextPath}/teacher/marks/list?courseId=${course.courseId}" class="btn btn-ghost btn-sm" style="flex:1;"><i class="bi bi-eye"></i>View All</a>
                            </div>
                        </div>
                    </c:forEach>
                </div>
            </div>
        </main>
    </div>

    <script src="${pageContext.request.contextPath}/js/app.js"></script>
</body>
</html>
