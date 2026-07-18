<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>
<!DOCTYPE html>
<html lang="en" data-theme="light">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Students - SMS</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
    <div class="app-layout">
        <nav class="sidebar" id="sidebar">
            <div class="sidebar-brand">
                <div class="sidebar-brand-icon"><i class="bi bi-mortarboard-fill"></i></div>
                <div class="sidebar-brand-text"><h3>SMS</h3><span>Admin Panel</span></div>
            </div>
            <div class="sidebar-nav">
                <div class="sidebar-section">
                    <div class="sidebar-section-title">Main</div>
                    <ul><li class="nav-item"><a href="${pageContext.request.contextPath}/admin/dashboard"><i class="bi bi-grid-1x2-fill"></i><span>Dashboard</span></a></li></ul>
                </div>
                <div class="sidebar-section">
                    <div class="sidebar-section-title">Management</div>
                    <ul>
                        <li class="nav-item active"><a href="${pageContext.request.contextPath}/admin/students/list"><i class="bi bi-people-fill"></i><span>Students</span></a></li>
                        <li class="nav-item"><a href="${pageContext.request.contextPath}/admin/courses/list"><i class="bi bi-book-fill"></i><span>Courses</span></a></li>
                        <li class="nav-item"><a href="${pageContext.request.contextPath}/admin/marks/list"><i class="bi bi-pencil-square"></i><span>Marks</span></a></li>
                        <li class="nav-item"><a href="${pageContext.request.contextPath}/admin/users/list"><i class="bi bi-person-gear"></i><span>Users</span></a></li>
                    <li class="nav-item"><a href="${pageContext.request.contextPath}/admin/feedback/list"><i class="bi bi-chat-heart"></i><span>Feedback</span></a></li>
                    </ul>
                </div>
                <div class="sidebar-section">
                    <div class="sidebar-section-title">Account</div>
                    <ul>
                        <li class="nav-item"><a href="${pageContext.request.contextPath}/admin/password"><i class="bi bi-key-fill"></i><span>Change Password</span></a></li>
                        <li class="nav-item"><a href="${pageContext.request.contextPath}/logout" style="color:#ef4444;"><i class="bi bi-box-arrow-left"></i><span>Logout</span></a></li>
                    </ul>
                </div>
            </div>
            <div class="sidebar-footer">
                <div class="sidebar-user">
                    <div class="sidebar-avatar admin">A</div>
                    <div class="sidebar-user-info"><div class="sidebar-user-name">${sessionScope.name}</div><div class="sidebar-user-role">Administrator</div></div>
                </div>
            </div>
        </nav>

        <main class="main-content">
            <div class="top-bar">
                <div class="top-bar-left">
                    <button class="mobile-menu-btn" onclick="toggleSidebar()"><i class="bi bi-list"></i></button>
                    <h1>Students</h1>
                </div>
                <div class="top-bar-right">
                    <button class="theme-toggle" onclick="toggleTheme()"><i class="bi bi-moon-fill" id="themeIcon"></i></button>
                </div>
            </div>

            <div class="content-area">
                <div class="table-wrapper">
                    <div class="table-toolbar">
                        <div class="table-search">
                            <i class="bi bi-search"></i>
                            <input type="text" id="searchStudent" placeholder="Search by name, enrollment no, or email...">
                        </div>
                        <div class="table-actions">
                            <a href="${pageContext.request.contextPath}/admin/students/export" class="btn btn-ghost btn-sm"><i class="bi bi-download"></i>Export CSV</a>
                            <button class="btn btn-primary btn-sm" onclick="openModal('addModal')"><i class="bi bi-plus-lg"></i>Add Student</button>
                        </div>
                    </div>
                    <table class="data-table">
                        <thead>
                            <tr>
                                <th>Enrollment No</th>
                                <th>Name</th>
                                <th>Email</th>
                                <th>Phone</th>
                                <th>Enrolled</th>
                                <th style="width:120px;">Actions</th>
                            </tr>
                        </thead>
                        <tbody id="studentsTable">
                            <c:forEach var="s" items="${students}">
                                <tr>
                                    <td><span class="badge badge-primary">${s.enrollmentNo}</span></td>
                                    <td><strong>${s.name}</strong></td>
                                    <td>${s.email}</td>
                                    <td>${s.phone}</td>
                                    <td><fmt:formatDate value="${s.enrollmentDate}" pattern="dd MMM yyyy"/></td>
                                    <td>
                                        <button class="btn btn-xs btn-ghost" onclick="editStudent(${s.studentId},'${s.enrollmentNo}','${s.name}','${s.email}','${s.phone}')"><i class="bi bi-pencil"></i></button>
                                        <form action="${pageContext.request.contextPath}/admin/students/delete" method="post" style="display:inline;" onsubmit="return confirm('Delete this student?')">
                                            <input type="hidden" name="studentId" value="${s.studentId}">
                                            <button type="submit" class="btn btn-xs btn-ghost" style="color:var(--danger);"><i class="bi bi-trash"></i></button>
                                        </form>
                                    </td>
                                </tr>
                            </c:forEach>
                        </tbody>
                    </table>
                    <div class="table-footer">
                        <span>Showing ${students.size()} students</span>
                    </div>
                </div>
            </div>
        </main>
    </div>

    <!-- Add Student Modal -->
    <div class="modal-overlay" id="addModal">
        <div class="modal-dialog">
            <div class="modal-header">
                <h2><i class="bi bi-person-plus" style="color:var(--primary);margin-right:8px;"></i>Add New Student</h2>
                <button class="modal-close" onclick="closeModal('addModal')"><i class="bi bi-x-lg"></i></button>
            </div>
            <form action="${pageContext.request.contextPath}/admin/students/add" method="post">
                <div class="modal-body">
                    <div class="form-group">
                        <label>Enrollment Number</label>
                        <input type="text" name="enrollmentNo" class="form-control" required placeholder="e.g. EN2024004">
                    </div>
                    <div class="form-group">
                        <label>Full Name</label>
                        <input type="text" name="name" class="form-control" required placeholder="Enter student name">
                    </div>
                    <div class="form-group">
                        <label>Email Address</label>
                        <input type="email" name="email" class="form-control" placeholder="student@email.com">
                    </div>
                    <div class="form-group">
                        <label>Phone Number</label>
                        <input type="text" name="phone" class="form-control" placeholder="1234567890">
                    </div>
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-ghost" onclick="closeModal('addModal')">Cancel</button>
                    <button type="submit" class="btn btn-primary"><i class="bi bi-check-lg"></i>Add Student</button>
                </div>
            </form>
        </div>
    </div>

    <!-- Edit Student Modal -->
    <div class="modal-overlay" id="editModal">
        <div class="modal-dialog">
            <div class="modal-header">
                <h2><i class="bi bi-pencil" style="color:var(--warning);margin-right:8px;"></i>Edit Student</h2>
                <button class="modal-close" onclick="closeModal('editModal')"><i class="bi bi-x-lg"></i></button>
            </div>
            <form action="${pageContext.request.contextPath}/admin/students/update" method="post">
                <div class="modal-body">
                    <input type="hidden" id="editStudentId" name="studentId">
                    <div class="form-group">
                        <label>Enrollment Number</label>
                        <input type="text" id="editEnrollmentNo" name="enrollmentNo" class="form-control" required>
                    </div>
                    <div class="form-group">
                        <label>Full Name</label>
                        <input type="text" id="editName" name="name" class="form-control" required>
                    </div>
                    <div class="form-group">
                        <label>Email Address</label>
                        <input type="email" id="editEmail" name="email" class="form-control">
                    </div>
                    <div class="form-group">
                        <label>Phone Number</label>
                        <input type="text" id="editPhone" name="phone" class="form-control">
                    </div>
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-ghost" onclick="closeModal('editModal')">Cancel</button>
                    <button type="submit" class="btn btn-primary"><i class="bi bi-check-lg"></i>Update Student</button>
                </div>
            </form>
        </div>
    </div>

    <div class="toast-container" id="toastContainer"></div>

    <script src="${pageContext.request.contextPath}/js/app.js"></script>
    <script>
        function editStudent(id,enrollment,name,email,phone){
            document.getElementById('editStudentId').value=id;
            document.getElementById('editEnrollmentNo').value=enrollment;
            document.getElementById('editName').value=name;
            document.getElementById('editEmail').value=email||'';
            document.getElementById('editPhone').value=phone||'';
            openModal('editModal');
        }

        document.getElementById('searchStudent').addEventListener('keyup',function(){
            var keyword=this.value;
            if(keyword.length>=2||keyword.length===0){
                fetch('${pageContext.request.contextPath}/admin/students/search?keyword='+encodeURIComponent(keyword))
                .then(function(r){return r.json()})
                .then(function(students){
                    var tbody=document.getElementById('studentsTable');
                    tbody.innerHTML='';
                    if(students.length===0){tbody.innerHTML='<tr><td colspan="6" class="text-center" style="padding:40px;color:var(--text-muted);"><i class="bi bi-inbox" style="font-size:36px;display:block;margin-bottom:8px;"></i>No students found</td></tr>';return}
                    students.forEach(function(s){
                        tbody.innerHTML+='<tr><td><span class="badge badge-primary">'+s.enrollmentNo+'</span></td><td><strong>'+s.name+'</strong></td><td>'+(s.email||'-')+'</td><td>'+(s.phone||'-')+'</td><td>'+(s.enrollmentDate||'')+'</td><td><button class="btn btn-xs btn-ghost" onclick="editStudent('+s.studentId+',\''+s.enrollmentNo+'\',\''+s.name+'\',\''+(s.email||'')+'\',\''+(s.phone||'')+'\')"><i class="bi bi-pencil"></i></button> <form action="${pageContext.request.contextPath}/admin/students/delete" method="post" style="display:inline;" onsubmit="return confirm(\'Delete?\')"><input type="hidden" name="studentId" value="'+s.studentId+'"><button type="submit" class="btn btn-xs btn-ghost" style="color:var(--danger);"><i class="bi bi-trash"></i></button></form></td></tr>';
                    });
                });
            }
        });
    </script>
</body>
</html>
