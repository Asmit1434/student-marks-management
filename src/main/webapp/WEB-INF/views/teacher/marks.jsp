<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>
<!DOCTYPE html>
<html lang="en" data-theme="light">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Marks Management - SMS</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
    <div class="app-layout">
        <nav class="sidebar" id="sidebar">
            <div class="sidebar-brand"><div class="sidebar-brand-icon"><i class="bi bi-mortarboard-fill"></i></div><div class="sidebar-brand-text"><h3>SMS</h3><span>Teacher Panel</span></div></div>
            <div class="sidebar-nav">
                <div class="sidebar-section"><div class="sidebar-section-title">Main</div><ul><li class="nav-item"><a href="${pageContext.request.contextPath}/teacher/dashboard"><i class="bi bi-grid-1x2-fill"></i><span>Dashboard</span></a></li></ul></div>
                <div class="sidebar-section"><div class="sidebar-section-title">Management</div><ul>
                    <li class="nav-item active"><a href="${pageContext.request.contextPath}/teacher/marks/list"><i class="bi bi-pencil-square"></i><span>Marks</span></a></li>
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
            <div class="top-bar"><div class="top-bar-left"><button class="mobile-menu-btn" onclick="toggleSidebar()"><i class="bi bi-list"></i></button><h1>Manage Marks</h1></div><div class="top-bar-right"><button class="theme-toggle" onclick="toggleTheme()"><i class="bi bi-moon-fill" id="themeIcon"></i></button></div></div>

            <div class="content-area">
                <div class="table-wrapper">
                    <div class="table-toolbar">
                        <div class="table-search"><i class="bi bi-search"></i><input type="text" id="searchMark" placeholder="Search marks..."></div>
                        <div class="table-actions">
                            <a href="${pageContext.request.contextPath}/teacher/marks/export" class="btn btn-ghost btn-sm"><i class="bi bi-download"></i>Export CSV</a>
                            <button class="btn btn-primary btn-sm" onclick="openModal('addModal')"><i class="bi bi-plus-lg"></i>Add Mark</button>
                        </div>
                    </div>
                    <table class="data-table">
                        <thead><tr><th>Student</th><th>Subject</th><th>Marks</th><th>Max</th><th>%</th><th>Grade</th><th>Exam</th><th>Date</th><th>Actions</th></tr></thead>
                        <tbody>
                            <c:forEach var="m" items="${marks}">
                                <tr>
                                    <td><strong>${m.studentName}</strong></td>
                                    <td><span class="badge badge-info">${m.subjectName}</span></td>
                                    <td style="font-weight:700;">${m.marksObtained}</td>
                                    <td>${m.maxMarks}</td>
                                    <td>
                                        <div style="display:flex;align-items:center;gap:8px;">
                                            <div class="progress" style="width:60px;height:6px;"><div class="progress-bar ${m.percentage>=70?'green':m.percentage>=50?'blue':'red'}" style="width:${m.percentage}%;"></div></div>
                                            <span style="font-size:12px;font-weight:600;"><fmt:formatNumber value="${m.percentage}" maxFractionDigits="0"/>%</span>
                                        </div>
                                    </td>
                                    <td><span class="grade-badge grade-${m.grade}">${m.grade}</span></td>
                                    <td><span class="badge badge-primary">${m.examType}</span></td>
                                    <td style="font-size:13px;color:var(--text-secondary);"><fmt:formatDate value="${m.examDate}" pattern="dd MMM yy"/></td>
                                    <td>
                                        <button class="btn btn-xs btn-ghost" onclick="editMark(${m.markId},${m.marksObtained},${m.maxMarks},'${m.examType}','<fmt:formatDate value="${m.examDate}" pattern="yyyy-MM-dd"/>')"><i class="bi bi-pencil"></i></button>
                                        <form action="${pageContext.request.contextPath}/teacher/marks/delete" method="post" style="display:inline;" onsubmit="return confirm('Delete?')"><input type="hidden" name="markId" value="${m.markId}"><button type="submit" class="btn btn-xs btn-ghost" style="color:var(--danger);"><i class="bi bi-trash"></i></button></form>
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
            <div class="modal-header"><h2><i class="bi bi-pencil-square" style="color:var(--primary);margin-right:8px;"></i>Add Mark</h2><button class="modal-close" onclick="closeModal('addModal')"><i class="bi bi-x-lg"></i></button></div>
            <form action="${pageContext.request.contextPath}/teacher/marks/add" method="post">
                <div class="modal-body">
                    <div class="form-group"><label>Student</label><select name="studentId" class="form-control" required><option value="">Select Student</option><c:forEach var="s" items="${students}"><option value="${s.studentId}">${s.name}</option></c:forEach></select></div>
                    <div class="form-group"><label>Subject</label><select name="subjectId" class="form-control" required><option value="">Select Subject</option><c:forEach var="sub" items="${subjects}"><option value="${sub.subjectId}">${sub.subjectName}</option></c:forEach></select></div>
                    <div style="display:grid;grid-template-columns:1fr 1fr;gap:12px;">
                        <div class="form-group"><label>Marks Obtained</label><input type="number" name="marksObtained" class="form-control" step="0.01" required></div>
                        <div class="form-group"><label>Max Marks</label><input type="number" name="maxMarks" class="form-control" value="100" required></div>
                    </div>
                    <div style="display:grid;grid-template-columns:1fr 1fr;gap:12px;">
                        <div class="form-group"><label>Exam Type</label><select name="examType" class="form-control" required><option>Midterm</option><option>Final</option><option>Assignment</option><option>Quiz</option></select></div>
                        <div class="form-group"><label>Exam Date</label><input type="date" name="examDate" class="form-control" required></div>
                    </div>
                </div>
                <div class="modal-footer"><button type="button" class="btn btn-ghost" onclick="closeModal('addModal')">Cancel</button><button type="submit" class="btn btn-primary"><i class="bi bi-check-lg"></i>Add Mark</button></div>
            </form>
        </div>
    </div>

    <div class="modal-overlay" id="editModal">
        <div class="modal-dialog">
            <div class="modal-header"><h2><i class="bi bi-pencil" style="color:var(--warning);margin-right:8px;"></i>Edit Mark</h2><button class="modal-close" onclick="closeModal('editModal')"><i class="bi bi-x-lg"></i></button></div>
            <form action="${pageContext.request.contextPath}/teacher/marks/update" method="post">
                <div class="modal-body">
                    <input type="hidden" id="editMarkId" name="markId">
                    <div style="display:grid;grid-template-columns:1fr 1fr;gap:12px;">
                        <div class="form-group"><label>Marks Obtained</label><input type="number" id="editMarks" name="marksObtained" class="form-control" step="0.01" required></div>
                        <div class="form-group"><label>Max Marks</label><input type="number" id="editMaxMark" name="maxMarks" class="form-control" required></div>
                    </div>
                    <div style="display:grid;grid-template-columns:1fr 1fr;gap:12px;">
                        <div class="form-group"><label>Exam Type</label><select id="editExamType" name="examType" class="form-control" required><option>Midterm</option><option>Final</option><option>Assignment</option><option>Quiz</option></select></div>
                        <div class="form-group"><label>Exam Date</label><input type="date" id="editExamDate" name="examDate" class="form-control" required></div>
                    </div>
                </div>
                <div class="modal-footer"><button type="button" class="btn btn-ghost" onclick="closeModal('editModal')">Cancel</button><button type="submit" class="btn btn-primary"><i class="bi bi-check-lg"></i>Update Mark</button></div>
            </form>
        </div>
    </div>

    <script src="${pageContext.request.contextPath}/js/app.js"></script>
    <script>
        function editMark(id,marks,max,exam,date){document.getElementById('editMarkId').value=id;document.getElementById('editMarks').value=marks;document.getElementById('editMaxMark').value=max;document.getElementById('editExamType').value=exam;document.getElementById('editExamDate').value=date;openModal('editModal')}
    </script>
</body>
</html>
