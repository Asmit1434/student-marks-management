<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<!DOCTYPE html>
<html lang="en" data-theme="light">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>User Management - SMS</title>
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
                    <li class="nav-item"><a href="${pageContext.request.contextPath}/admin/courses/list"><i class="bi bi-book-fill"></i><span>Courses</span></a></li>
                    <li class="nav-item"><a href="${pageContext.request.contextPath}/admin/marks/list"><i class="bi bi-pencil-square"></i><span>Marks</span></a></li>
                    <li class="nav-item active"><a href="${pageContext.request.contextPath}/admin/users/list"><i class="bi bi-person-gear"></i><span>Users</span></a></li>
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
            <div class="top-bar"><div class="top-bar-left"><button class="mobile-menu-btn" onclick="toggleSidebar()"><i class="bi bi-list"></i></button><h1>User Management</h1></div><div class="top-bar-right"><button class="theme-toggle" onclick="toggleTheme()"><i class="bi bi-moon-fill" id="themeIcon"></i></button></div></div>

            <div class="content-area">
                <div class="stats-grid" style="grid-template-columns:repeat(auto-fit,minmax(150px,1fr));margin-bottom:24px;">
                    <div class="stat-card students" style="padding:16px;"><div class="stat-card-icon students" style="width:40px;height:40px;font-size:18px;"><i class="bi bi-people"></i></div><div style="margin-left:12px;"><div class="stat-card-value" style="font-size:24px;">${users.size()}</div><div class="stat-card-label">Total Users</div></div></div>
                    <div class="stat-card courses" style="padding:16px;"><div class="stat-card-icon courses" style="width:40px;height:40px;font-size:18px;"><i class="bi bi-shield-lock"></i></div><div style="margin-left:12px;"><div class="stat-card-value" style="font-size:24px;">1</div><div class="stat-card-label">Admins</div></div></div>
                    <div class="stat-card teachers" style="padding:16px;"><div class="stat-card-icon teachers" style="width:40px;height:40px;font-size:18px;"><i class="bi bi-person-workspace"></i></div><div style="margin-left:12px;"><div class="stat-card-value" style="font-size:24px;">${teachers.size()}</div><div class="stat-card-label">Teachers</div></div></div>
                    <div class="stat-card marks" style="padding:16px;"><div class="stat-card-icon marks" style="width:40px;height:40px;font-size:18px;"><i class="bi bi-person"></i></div><div style="margin-left:12px;"><div class="stat-card-value" style="font-size:24px;">${students.size()}</div><div class="stat-card-label">Students</div></div></div>
                </div>

                <div class="table-wrapper" id="usersTableWrapper">
                    <div class="table-toolbar">
                        <div class="table-search"><i class="bi bi-search"></i><input type="text" id="searchUser" placeholder="Search by name, username, or role..."></div>
                        <div class="table-actions">
                            <select id="roleFilter" class="filter-select">
                                <option value="">All Roles</option>
                                <option value="ADMIN">Admin</option>
                                <option value="TEACHER">Teacher</option>
                                <option value="STUDENT">Student</option>
                            </select>
                            <button class="btn btn-primary btn-sm" onclick="openModal('addModal')"><i class="bi bi-plus-lg"></i>Add User</button>
                        </div>
                    </div>
                    <table class="data-table" id="usersTable">
                        <thead><tr><th data-sort>Username</th><th data-sort>Name</th><th data-sort>Role</th><th>Linked Account</th><th style="width:120px;">Actions</th></tr></thead>
                        <tbody id="usersTableBody">
                            <c:forEach var="u" items="${users}">
                                <tr>
                                    <td><strong>${u.username}</strong></td>
                                    <td>${u.name}</td>
                                    <td>
                                        <c:choose>
                                            <c:when test="${u.role == 'ADMIN'}"><span class="badge badge-primary"><i class="bi bi-shield-lock"></i> Admin</span></c:when>
                                            <c:when test="${u.role == 'TEACHER'}"><span class="badge badge-success"><i class="bi bi-person-workspace"></i> Teacher</span></c:when>
                                            <c:when test="${u.role == 'STUDENT'}"><span class="badge badge-warning"><i class="bi bi-person"></i> Student</span></c:when>
                                        </c:choose>
                                    </td>
                                    <td>
                                        <c:choose>
                                            <c:when test="${u.role == 'STUDENT'}">
                                                <c:forEach var="s" items="${students}">
                                                    <c:if test="${s.userId == u.userId}">
                                                        <span class="badge badge-info">${s.enrollmentNo}</span>
                                                    </c:if>
                                                </c:forEach>
                                            </c:when>
                                            <c:when test="${u.role == 'TEACHER'}">
                                                <c:forEach var="t" items="${teachers}">
                                                    <c:if test="${t.userId == u.userId}">
                                                        <span class="badge badge-info">${t.department}</span>
                                                    </c:if>
                                                </c:forEach>
                                            </c:when>
                                            <c:otherwise>-</c:otherwise>
                                        </c:choose>
                                    </td>
                                    <td>
                                        <button class="btn btn-xs btn-ghost" onclick="editUser(${u.userId},'${u.username}','${u.name}')"><i class="bi bi-pencil"></i></button>
                                        <form action="${pageContext.request.contextPath}/admin/users/delete" method="post" style="display:inline;" onsubmit="return confirm('Delete this user? This action cannot be undone.')">
                                            <input type="hidden" name="userId" value="${u.userId}">
                                            <button type="submit" class="btn btn-xs btn-ghost" style="color:var(--danger);"><i class="bi bi-trash"></i></button>
                                        </form>
                                    </td>
                                </tr>
                            </c:forEach>
                        </tbody>
                    </table>
                    <div class="table-footer"><span>Showing ${users.size()} users</span></div>
                </div>
            </div>
        </main>
    </div>

    <!-- Add User Modal -->
    <div class="modal-overlay" id="addModal">
        <div class="modal-dialog" style="max-width:560px;">
            <div class="modal-header"><h2><i class="bi bi-person-plus" style="color:var(--primary);margin-right:8px;"></i>Add New User</h2><button class="modal-close" onclick="closeModal('addModal')"><i class="bi bi-x-lg"></i></button></div>
            <form action="${pageContext.request.contextPath}/admin/users/add" method="post" id="addUserForm">
                <div class="modal-body">
                    <div style="display:grid;grid-template-columns:1fr 1fr;gap:12px;">
                        <div class="form-group"><label>Username</label><input type="text" name="username" class="form-control" required placeholder="e.g. john_doe"></div>
                        <div class="form-group"><label>Password</label><input type="password" name="password" class="form-control" required placeholder="Minimum 4 characters" minlength="4"></div>
                    </div>
                    <div style="display:grid;grid-template-columns:1fr 1fr;gap:12px;">
                        <div class="form-group"><label>Full Name</label><input type="text" name="name" class="form-control" required placeholder="Enter full name"></div>
                        <div class="form-group"><label>Role</label><select name="role" class="form-control" required id="addRole" onchange="toggleRoleFields('add')">
                            <option value="STUDENT">Student</option>
                            <option value="TEACHER">Teacher</option>
                            <option value="ADMIN">Admin</option>
                        </select></div>
                    </div>
                    <div id="addStudentFields">
                        <div style="display:grid;grid-template-columns:1fr 1fr;gap:12px;">
                            <div class="form-group"><label>Enrollment Number</label><input type="text" name="enrollmentNo" class="form-control" placeholder="e.g. EN2024004"></div>
                            <div class="form-group"><label>Email</label><input type="email" name="email" class="form-control" placeholder="student@email.com"></div>
                        </div>
                        <div class="form-group"><label>Phone</label><input type="text" name="phone" class="form-control" placeholder="1234567890"></div>
                    </div>
                    <div id="addTeacherFields" style="display:none;">
                        <div class="form-group"><label>Department</label><input type="text" name="department" class="form-control" placeholder="e.g. Computer Science"></div>
                    </div>
                </div>
                <div class="modal-footer"><button type="button" class="btn btn-ghost" onclick="closeModal('addModal')">Cancel</button><button type="submit" class="btn btn-primary"><i class="bi bi-check-lg"></i>Add User</button></div>
            </form>
        </div>
    </div>

    <!-- Edit User Modal -->
    <div class="modal-overlay" id="editModal">
        <div class="modal-dialog" style="max-width:480px;">
            <div class="modal-header"><h2><i class="bi bi-pencil" style="color:var(--warning);margin-right:8px;"></i>Edit User</h2><button class="modal-close" onclick="closeModal('editModal')"><i class="bi bi-x-lg"></i></button></div>
            <form action="${pageContext.request.contextPath}/admin/users/update" method="post">
                <div class="modal-body">
                    <input type="hidden" id="editUserId" name="userId">
                    <div class="form-group"><label>Username</label><input type="text" id="editUsername" name="username" class="form-control" required></div>
                    <div class="form-group"><label>Full Name</label><input type="text" id="editName" name="name" class="form-control" required></div>
                </div>
                <div class="modal-footer"><button type="button" class="btn btn-ghost" onclick="closeModal('editModal')">Cancel</button><button type="submit" class="btn btn-primary"><i class="bi bi-check-lg"></i>Update User</button></div>
            </form>
        </div>
    </div>

    <script src="${pageContext.request.contextPath}/js/app.js"></script>
    <script>
        function editUser(id,username,name){
            document.getElementById('editUserId').value=id;
            document.getElementById('editUsername').value=username;
            document.getElementById('editName').value=name;
            openModal('editModal');
        }

        function toggleRoleFields(prefix){
            var role=document.getElementById(prefix+'Role').value;
            var studentFields=document.getElementById(prefix+'StudentFields');
            var teacherFields=document.getElementById(prefix+'TeacherFields');
            if(studentFields) studentFields.style.display=role==='STUDENT'?'':'none';
            if(teacherFields) teacherFields.style.display=role==='TEACHER'?'':'none';
        }

        TableSort.init('usersTable');

        // Role filter
        document.getElementById('roleFilter').addEventListener('change',function(){
            var selected=this.value;
            var rows=document.querySelectorAll('#usersTableBody tr');
            rows.forEach(function(row){
                if(!selected){row.style.display='';return;}
                var badge=row.querySelector('.badge');
                row.style.display=(badge&&badge.textContent.trim().indexOf(selected)!==-1)?'':'none';
            });
        });

        // AJAX search
        document.getElementById('searchUser').addEventListener('keyup',function(){
            var keyword=this.value;
            if(keyword.length>=2||keyword.length===0){
                fetch('${pageContext.request.contextPath}/admin/users/search?keyword='+encodeURIComponent(keyword))
                .then(function(r){return r.json()})
                .then(function(users){
                    var tbody=document.getElementById('usersTableBody');
                    tbody.innerHTML='';
                    if(users.length===0){tbody.innerHTML='<tr><td colspan="5" class="text-center" style="padding:40px;color:var(--text-muted);"><i class="bi bi-inbox" style="font-size:36px;display:block;margin-bottom:8px;"></i>No users found</td></tr>';return}
                    users.forEach(function(u){
                        var roleBadge=u.role==='ADMIN'?'<span class="badge badge-primary"><i class="bi bi-shield-lock"></i> Admin</span>':u.role==='TEACHER'?'<span class="badge badge-success"><i class="bi bi-person-workspace"></i> Teacher</span>:'<span class="badge badge-warning"><i class="bi bi-person"></i> Student</span>';
                        tbody.innerHTML+='<tr><td><strong>'+u.username+'</strong></td><td>'+u.name+'</td><td>'+roleBadge+'</td><td>-</td><td><button class="btn btn-xs btn-ghost" onclick="editUser('+u.userId+',\''+u.username+'\',\''+u.name+'\')"><i class="bi bi-pencil"></i></button> <form action="${pageContext.request.contextPath}/admin/users/delete" method="post" style="display:inline;" onsubmit="return confirm(\'Delete this user?\')"><input type="hidden" name="userId" value="'+u.userId+'"><button type="submit" class="btn btn-xs btn-ghost" style="color:var(--danger);"><i class="bi bi-trash"></i></button></form></td></tr>';
                    });
                });
            }
        });
    </script>
</body>
</html>
