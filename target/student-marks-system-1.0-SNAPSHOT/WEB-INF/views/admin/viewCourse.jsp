<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<!DOCTYPE html>
<html lang="en" data-theme="light">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>${course.courseName} - SMS</title>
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
                    <li class="nav-item"><a href="${pageContext.request.contextPath}/admin/students/list"><i class="bi bi-people-fill"></i><span>Students</span></a></li>
                    <li class="nav-item active"><a href="${pageContext.request.contextPath}/admin/courses/list"><i class="bi bi-book-fill"></i><span>Courses</span></a></li>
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
                    <div class="breadcrumb"><a href="${pageContext.request.contextPath}/admin/courses/list">Courses</a> <i class="bi bi-chevron-right"></i> <span>${course.courseName}</span></div>
                </div>
                <div class="top-bar-right"><button class="theme-toggle" onclick="toggleTheme()"><i class="bi bi-moon-fill" id="themeIcon"></i></button></div>
            </div>

            <div class="content-area">
                <div class="card" style="padding:0;overflow:hidden;">
                    <div style="padding:32px;background:linear-gradient(135deg,var(--success),#059669);color:white;">
                        <div style="display:flex;align-items:center;gap:16px;">
                            <div style="width:56px;height:56px;border-radius:14px;background:rgba(255,255,255,0.2);display:flex;align-items:center;justify-content:center;font-size:24px;"><i class="bi bi-book-half"></i></div>
                            <div>
                                <h1 style="font-size:22px;font-weight:700;margin:0;">${course.courseName}</h1>
                                <p style="opacity:0.85;margin:4px 0 0;font-size:14px;">${course.description}</p>
                            </div>
                        </div>
                    </div>
                    <div class="card-body">
                        <div style="display:grid;grid-template-columns:repeat(auto-fit,minmax(200px,1fr));gap:16px;">
                            <div style="padding:16px;background:var(--input-bg);border-radius:var(--radius-sm);">
                                <div style="font-size:12px;font-weight:600;text-transform:uppercase;color:var(--text-secondary);margin-bottom:4px;">Course ID</div>
                                <div style="font-size:18px;font-weight:700;">#${course.courseId}</div>
                            </div>
                            <div style="padding:16px;background:var(--input-bg);border-radius:var(--radius-sm);">
                                <div style="font-size:12px;font-weight:600;text-transform:uppercase;color:var(--text-secondary);margin-bottom:4px;">Assigned Teacher</div>
                                <div style="font-size:18px;font-weight:700;">Teacher #${course.teacherId}</div>
                            </div>
                        </div>
                    </div>
                </div>

                <div style="margin-top:24px;">
                    <a href="${pageContext.request.contextPath}/admin/courses/list" class="btn btn-ghost"><i class="bi bi-arrow-left"></i>Back to Courses</a>
                </div>
            </div>
        </main>
    </div>

    <script src="${pageContext.request.contextPath}/js/app.js"></script>
</body>
</html>
