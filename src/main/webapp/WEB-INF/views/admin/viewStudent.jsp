<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>
<!DOCTYPE html>
<html lang="en" data-theme="light">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>${student.name} - SMS</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
    <div class="app-layout">
        <nav class="sidebar" id="sidebar">
            <div class="sidebar-brand"><div class="sidebar-brand-icon"><i class="bi bi-mortarboard-fill"></i></div><div class="sidebar-brand-text"><h3>SMS</h3><span>Admin Panel</span></div></div>
            <div class="sidebar-nav">
                <div class="sidebar-section"><div class="sidebar-section-title">Main</div><ul>
                    <li class="nav-item"><a href="${pageContext.request.contextPath}/admin/dashboard"><i class="bi bi-grid-1x2-fill"></i><span>Dashboard</span></a></li>
                </ul></div>
                <div class="sidebar-section"><div class="sidebar-section-title">Management</div><ul>
                    <li class="nav-item active"><a href="${pageContext.request.contextPath}/admin/students/list"><i class="bi bi-people-fill"></i><span>Students</span></a></li>
                    <li class="nav-item"><a href="${pageContext.request.contextPath}/admin/courses/list"><i class="bi bi-book-fill"></i><span>Courses</span></a></li>
                    <li class="nav-item"><a href="${pageContext.request.contextPath}/admin/marks/list"><i class="bi bi-pencil-square"></i><span>Marks</span></a></li>
                    <li class="nav-item"><a href="${pageContext.request.contextPath}/admin/users/list"><i class="bi bi-person-gear"></i><span>Users</span></a></li>
                    <li class="nav-item"><a href="${pageContext.request.contextPath}/admin/feedback/list"><i class="bi bi-chat-heart"></i><span>Feedback</span></a></li>
                </ul></div>
                <div class="sidebar-section"><div class="sidebar-section-title">Account</div><ul>
                    <li class="nav-item"><a href="${pageContext.request.contextPath}/admin/password"><i class="bi bi-key-fill"></i><span>Change Password</span></a></li>
                    <li class="nav-item"><a href="${pageContext.request.contextPath}/logout" style="color:#ef4444;"><i class="bi bi-box-arrow-left"></i><span>Logout</span></a></li>
                </ul></div>
            </div>
            <div class="sidebar-footer"><div class="sidebar-user"><div class="sidebar-avatar admin">A</div><div class="sidebar-user-info"><div class="sidebar-user-name">${sessionScope.name}</div><div class="sidebar-user-role">Administrator</div></div></div></div>
        </nav>

        <main class="main-content">
            <div class="top-bar">
                <div class="top-bar-left">
                    <button class="mobile-menu-btn" onclick="toggleSidebar()"><i class="bi bi-list"></i></button>
                    <div class="breadcrumb"><a href="${pageContext.request.contextPath}/admin/students/list">Students</a> <i class="bi bi-chevron-right"></i> <span>${student.name}</span></div>
                </div>
                <div class="top-bar-right"><button class="theme-toggle" onclick="toggleTheme()"><i class="bi bi-moon-fill" id="themeIcon"></i></button></div>
            </div>

            <div class="content-area">
                <div class="profile-header">
                    <div style="display:flex;align-items:center;gap:20px;position:relative;z-index:1;">
                        <div style="width:72px;height:72px;border-radius:16px;background:rgba(255,255,255,0.2);display:flex;align-items:center;justify-content:center;font-size:32px;font-weight:700;">${student.name.charAt(0)}</div>
                        <div>
                            <h1 style="font-size:24px;font-weight:700;margin:0;">${student.name}</h1>
                            <p style="opacity:0.8;margin:4px 0 0;">${student.enrollmentNo}</p>
                        </div>
                    </div>
                    <div class="profile-info-grid" style="margin-top:24px;position:relative;z-index:1;">
                        <div class="profile-info-item"><label>Email</label><span>${not empty student.email ? student.email : 'Not provided'}</span></div>
                        <div class="profile-info-item"><label>Phone</label><span>${not empty student.phone ? student.phone : 'Not provided'}</span></div>
                        <div class="profile-info-item"><label>Enrolled</label><span><fmt:formatDate value="${student.enrollmentDate}" pattern="dd MMM yyyy"/></span></div>
                        <div class="profile-info-item"><label>Student ID</label><span>#${student.studentId}</span></div>
                    </div>
                </div>

                <div style="display:flex;gap:12px;margin-bottom:24px;">
                    <a href="${pageContext.request.contextPath}/admin/students/list" class="btn btn-ghost"><i class="bi bi-arrow-left"></i>Back to Students</a>
                </div>
            </div>
        </main>
    </div>

    <script src="${pageContext.request.contextPath}/js/app.js"></script>
</body>
</html>
