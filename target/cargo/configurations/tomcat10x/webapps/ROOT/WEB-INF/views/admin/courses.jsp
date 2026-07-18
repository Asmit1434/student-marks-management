<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<!DOCTYPE html>
<html lang="en" data-theme="light">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Courses - SMS</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
    <div class="app-layout">
        <nav class="sidebar" id="sidebar">
            <div class="sidebar-brand"><div class="sidebar-brand-icon"><i class="bi bi-mortarboard-fill"></i></div><div class="sidebar-brand-text"><h3>SMS</h3><span>Admin Panel</span></div></div>
            <div class="sidebar-nav">
                <div class="sidebar-section"><div class="sidebar-section-title">Main</div><ul><li class="nav-item"><a href="${pageContext.request.contextPath}/admin/dashboard"><i class="bi bi-grid-1x2-fill"></i><span>Dashboard</span></a></li></ul></div>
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
            <div class="top-bar"><div class="top-bar-left"><button class="mobile-menu-btn" onclick="toggleSidebar()"><i class="bi bi-list"></i></button><h1>Courses</h1></div><div class="top-bar-right"><button class="theme-toggle" onclick="toggleTheme()"><i class="bi bi-moon-fill" id="themeIcon"></i></button></div></div>

            <div class="content-area">
                <div class="stats-grid" style="grid-template-columns:repeat(auto-fit,minmax(180px,1fr));margin-bottom:24px;">
                    <div class="stat-card courses" style="padding:16px;"><div class="stat-card-icon courses" style="width:40px;height:40px;font-size:18px;"><i class="bi bi-book-fill"></i></div><div style="margin-left:12px;"><div class="stat-card-value" style="font-size:24px;">${courses.size()}</div><div class="stat-card-label">Total Courses</div></div></div>
                </div>

                <div class="table-wrapper">
                    <div class="table-toolbar">
                        <div class="table-search"><i class="bi bi-search"></i><input type="text" id="searchCourse" placeholder="Search courses..."></div>
                        <div class="table-actions"><button class="btn btn-primary btn-sm" onclick="openModal('addModal')"><i class="bi bi-plus-lg"></i>Add Course</button></div>
                    </div>
                    <table class="data-table">
                        <thead><tr><th>Course Name</th><th>Description</th><th>Teacher</th><th>Actions</th></tr></thead>
                        <tbody>
                            <c:forEach var="c" items="${courses}">
                                <tr>
                                    <td><strong>${c.courseName}</strong></td>
                                    <td style="color:var(--text-secondary);max-width:300px;" class="truncate">${c.description}</td>
                                    <td><c:forEach var="t" items="${teachers}"><c:if test="${t.teacherId==c.teacherId}"><span class="badge badge-success"><i class="bi bi-person"></i> ${t.name}</span></c:if></c:forEach></td>
                                    <td>
                                        <button class="btn btn-xs btn-ghost" onclick="editCourse(${c.courseId},'${c.courseName}','${c.description}',${c.teacherId})"><i class="bi bi-pencil"></i></button>
                                        <form action="${pageContext.request.contextPath}/admin/courses/delete" method="post" style="display:inline;" onsubmit="return confirm('Delete this course?')"><input type="hidden" name="courseId" value="${c.courseId}"><button type="submit" class="btn btn-xs btn-ghost" style="color:var(--danger);"><i class="bi bi-trash"></i></button></form>
                                    </td>
                                </tr>
                            </c:forEach>
                        </tbody>
                    </table>
                </div>
            </div>
        </main>
    </div>

    <div class="modal-overlay" id="addModal">
        <div class="modal-dialog">
            <div class="modal-header"><h2><i class="bi bi-book" style="color:var(--primary);margin-right:8px;"></i>Add Course</h2><button class="modal-close" onclick="closeModal('addModal')"><i class="bi bi-x-lg"></i></button></div>
            <form action="${pageContext.request.contextPath}/admin/courses/add" method="post">
                <div class="modal-body">
                    <div class="form-group"><label>Course Name</label><input type="text" name="courseName" class="form-control" required placeholder="e.g. Computer Science 101"></div>
                    <div class="form-group"><label>Description</label><textarea name="description" class="form-control" rows="3" placeholder="Brief description of the course"></textarea></div>
                    <div class="form-group"><label>Assigned Teacher</label><select name="teacherId" class="form-control" required><option value="">Select Teacher</option><c:forEach var="t" items="${teachers}"><option value="${t.teacherId}">${t.name} - ${t.department}</option></c:forEach></select></div>
                </div>
                <div class="modal-footer"><button type="button" class="btn btn-ghost" onclick="closeModal('addModal')">Cancel</button><button type="submit" class="btn btn-primary"><i class="bi bi-check-lg"></i>Add Course</button></div>
            </form>
        </div>
    </div>

    <div class="modal-overlay" id="editModal">
        <div class="modal-dialog">
            <div class="modal-header"><h2><i class="bi bi-pencil" style="color:var(--warning);margin-right:8px;"></i>Edit Course</h2><button class="modal-close" onclick="closeModal('editModal')"><i class="bi bi-x-lg"></i></button></div>
            <form action="${pageContext.request.contextPath}/admin/courses/update" method="post">
                <div class="modal-body">
                    <input type="hidden" id="editCourseId" name="courseId">
                    <div class="form-group"><label>Course Name</label><input type="text" id="editCourseName" name="courseName" class="form-control" required></div>
                    <div class="form-group"><label>Description</label><textarea id="editDescription" name="description" class="form-control" rows="3"></textarea></div>
                    <div class="form-group"><label>Assigned Teacher</label><select id="editTeacherId" name="teacherId" class="form-control" required><option value="">Select Teacher</option><c:forEach var="t" items="${teachers}"><option value="${t.teacherId}">${t.name}</option></c:forEach></select></div>
                </div>
                <div class="modal-footer"><button type="button" class="btn btn-ghost" onclick="closeModal('editModal')">Cancel</button><button type="submit" class="btn btn-primary"><i class="bi bi-check-lg"></i>Update Course</button></div>
            </form>
        </div>
    </div>

    <script src="${pageContext.request.contextPath}/js/app.js"></script>
    <script>
        function editCourse(id,name,desc,teacher){document.getElementById('editCourseId').value=id;document.getElementById('editCourseName').value=name;document.getElementById('editDescription').value=desc||'';document.getElementById('editTeacherId').value=teacher;openModal('editModal')}
    </script>
</body>
</html>
