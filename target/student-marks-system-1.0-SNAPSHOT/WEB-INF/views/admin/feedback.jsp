<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>
<!DOCTYPE html>
<html lang="en" data-theme="light">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Feedback - SMS</title>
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
                    <li class="nav-item"><a href="${pageContext.request.contextPath}/admin/courses/list"><i class="bi bi-book-fill"></i><span>Courses</span></a></li>
                    <li class="nav-item"><a href="${pageContext.request.contextPath}/admin/marks/list"><i class="bi bi-pencil-square"></i><span>Marks</span></a></li>
                    <li class="nav-item"><a href="${pageContext.request.contextPath}/admin/users/list"><i class="bi bi-person-gear"></i><span>Users</span></a></li>
                    <li class="nav-item active"><a href="${pageContext.request.contextPath}/admin/feedback/list"><i class="bi bi-chat-heart"></i><span>Feedback</span></a></li>
                </ul></div>
                <div class="sidebar-section"><div class="sidebar-section-title">Account</div><ul>
                    <li class="nav-item"><a href="${pageContext.request.contextPath}/admin/password"><i class="bi bi-key-fill"></i><span>Change Password</span></a></li>
                    <li class="nav-item"><a href="${pageContext.request.contextPath}/logout" style="color:#ef4444;"><i class="bi bi-box-arrow-left"></i><span>Logout</span></a></li>
                </ul></div>
            </div>
            <div class="sidebar-footer"><div class="sidebar-user"><div class="sidebar-avatar admin">A</div><div class="sidebar-user-info"><div class="sidebar-user-name">${sessionScope.name}</div><div class="sidebar-user-role">Administrator</div></div></div></div>
        </nav>

        <main class="main-content">
            <div class="top-bar"><div class="top-bar-left"><button class="mobile-menu-btn" onclick="toggleSidebar()"><i class="bi bi-list"></i></button><h1>Feedback Management</h1></div><div class="top-bar-right"><button class="theme-toggle" onclick="toggleTheme()"><i class="bi bi-moon-fill" id="themeIcon"></i></button></div></div>

            <div class="content-area">
                <div class="table-wrapper">
                    <div class="table-toolbar">
                        <div class="table-search"><i class="bi bi-search"></i><input type="text" id="searchFeedback" placeholder="Search by subject, from, or to..."></div>
                        <div class="table-actions">
                            <select id="typeFilter" class="filter-select">
                                <option value="">All Types</option>
                                <option value="TEACHER_TO_STUDENT">Teacher -> Student</option>
                                <option value="STUDENT_TO_TEACHER">Student -> Teacher</option>
                            </select>
                            <button class="btn btn-primary btn-sm" onclick="openModal('addModal')"><i class="bi bi-plus-lg"></i>Add Feedback</button>
                        </div>
                    </div>
                    <table class="data-table" id="feedbackTable">
                        <thead><tr><th data-sort>From</th><th data-sort>To</th><th data-sort>Type</th><th data-sort>Subject</th><th>Message</th><th data-sort>Rating</th><th data-sort>Category</th><th data-sort>Date</th><th>Actions</th></tr></thead>
                        <tbody>
                            <c:forEach var="f" items="${feedbacks}">
                                <tr>
                                    <td><strong>${f.fromUserName}</strong></td>
                                    <td><strong>${f.toUserName}</strong></td>
                                    <td><span class="badge ${f.feedbackType == 'TEACHER_TO_STUDENT' ? 'badge-teacher-to-student' : 'badge-student-to-teacher'}">${f.feedbackType == 'TEACHER_TO_STUDENT' ? 'Teacher -> Student' : 'Student -> Teacher'}</span></td>
                                    <td><span class="badge badge-info">${f.subject}</span></td>
                                    <td><div class="feedback-message" title="${f.message}">${f.message}</div></td>
                                    <td>
                                        <div class="star-display">
                                            <c:forEach begin="1" end="5" var="i"><i class="bi ${i <= f.rating ? 'bi-star-fill' : 'bi-star'}"></i></c:forEach>
                                        </div>
                                    </td>
                                    <td><span class="badge badge-primary">${f.category}</span></td>
                                    <td style="font-size:13px;color:var(--text-secondary);"><fmt:formatDate value="${f.feedbackDate}" pattern="dd MMM yy"/></td>
                                    <td>
                                        <button class="btn btn-xs btn-ghost" onclick="editFeedback(${f.feedbackId},'${f.subject}','${f.message}',${f.rating},'${f.category}','<fmt:formatDate value="${f.feedbackDate}" pattern="yyyy-MM-dd"/>')"><i class="bi bi-pencil"></i></button>
                                        <form action="${pageContext.request.contextPath}/admin/feedback/delete" method="post" style="display:inline;" onsubmit="return confirm('Delete this feedback?')"><input type="hidden" name="feedbackId" value="${f.feedbackId}"><button type="submit" class="btn btn-xs btn-ghost" style="color:var(--danger);"><i class="bi bi-trash"></i></button></form>
                                    </td>
                                </tr>
                            </c:forEach>
                        </tbody>
                    </table>
                    <div class="table-footer"><span>Showing ${feedbacks.size()} feedbacks</span></div>
                </div>
            </div>
        </main>
    </div>

    <!-- Add Feedback Modal -->
    <div class="modal-overlay" id="addModal">
        <div class="modal-dialog">
            <div class="modal-header"><h2><i class="bi bi-chat-heart" style="color:var(--primary);margin-right:8px;"></i>Add Feedback</h2><button class="modal-close" onclick="closeModal('addModal')"><i class="bi bi-x-lg"></i></button></div>
            <form action="${pageContext.request.contextPath}/admin/feedback/add" method="post">
                <div class="modal-body">
                    <div class="form-group"><label>Feedback Type</label><select name="feedbackType" id="addFeedbackType" class="form-control" required onchange="filterToUsers()"><option value="TEACHER_TO_STUDENT">Teacher -> Student</option><option value="STUDENT_TO_TEACHER">Student -> Teacher</option></select></div>
                    <div style="display:grid;grid-template-columns:1fr 1fr;gap:12px;">
                        <div class="form-group"><label>From User</label><select name="fromUserId" id="addFromUser" class="form-control" required><option value="">Select User</option><c:forEach var="u" items="${users}"><option value="${u.userId}" data-role="${u.role}">${u.name} (${u.role})</option></c:forEach></select></div>
                        <div class="form-group"><label>To User</label><select name="toUserId" id="addToUser" class="form-control" required><option value="">Select User</option><c:forEach var="u" items="${users}"><option value="${u.userId}" data-role="${u.role}">${u.name} (${u.role})</option></c:forEach></select></div>
                    </div>
                    <div class="form-group"><label>Subject</label><input type="text" name="subject" class="form-control" required placeholder="e.g., Good Performance in Midterm"></div>
                    <div class="form-group"><label>Message</label><textarea name="message" class="form-control" rows="3" required placeholder="Write your feedback..."></textarea></div>
                    <div class="form-group"><label>Rating</label>
                        <div class="star-rating" id="addStarRating">
                            <i class="bi bi-star" data-rating="1" onclick="setAddRating(1)"></i>
                            <i class="bi bi-star" data-rating="2" onclick="setAddRating(2)"></i>
                            <i class="bi bi-star" data-rating="3" onclick="setAddRating(3)"></i>
                            <i class="bi bi-star" data-rating="4" onclick="setAddRating(4)"></i>
                            <i class="bi bi-star" data-rating="5" onclick="setAddRating(5)"></i>
                        </div>
                        <input type="hidden" name="rating" id="addRatingValue" value="3" required>
                    </div>
                    <div style="display:grid;grid-template-columns:1fr 1fr;gap:12px;">
                        <div class="form-group"><label>Category</label><select name="category" class="form-control" required><option>Academic</option><option>Behavior</option><option>Participation</option><option>General</option></select></div>
                        <div class="form-group"><label>Date</label><input type="date" name="feedbackDate" class="form-control" required></div>
                    </div>
                </div>
                <div class="modal-footer"><button type="button" class="btn btn-ghost" onclick="closeModal('addModal')">Cancel</button><button type="submit" class="btn btn-primary"><i class="bi bi-check-lg"></i>Add Feedback</button></div>
            </form>
        </div>
    </div>

    <!-- Edit Feedback Modal -->
    <div class="modal-overlay" id="editModal">
        <div class="modal-dialog">
            <div class="modal-header"><h2><i class="bi bi-pencil" style="color:var(--warning);margin-right:8px;"></i>Edit Feedback</h2><button class="modal-close" onclick="closeModal('editModal')"><i class="bi bi-x-lg"></i></button></div>
            <form action="${pageContext.request.contextPath}/admin/feedback/update" method="post">
                <div class="modal-body">
                    <input type="hidden" id="editFeedbackId" name="feedbackId">
                    <div class="form-group"><label>Subject</label><input type="text" id="editSubject" name="subject" class="form-control" required></div>
                    <div class="form-group"><label>Message</label><textarea id="editMessage" name="message" class="form-control" rows="3" required></textarea></div>
                    <div class="form-group"><label>Rating</label>
                        <div class="star-rating" id="editStarRating">
                            <i class="bi bi-star" data-rating="1" onclick="setEditRating(1)"></i>
                            <i class="bi bi-star" data-rating="2" onclick="setEditRating(2)"></i>
                            <i class="bi bi-star" data-rating="3" onclick="setEditRating(3)"></i>
                            <i class="bi bi-star" data-rating="4" onclick="setEditRating(4)"></i>
                            <i class="bi bi-star" data-rating="5" onclick="setEditRating(5)"></i>
                        </div>
                        <input type="hidden" name="rating" id="editRatingValue" value="3" required>
                    </div>
                    <div style="display:grid;grid-template-columns:1fr 1fr;gap:12px;">
                        <div class="form-group"><label>Category</label><select id="editCategory" name="category" class="form-control" required><option>Academic</option><option>Behavior</option><option>Participation</option><option>General</option></select></div>
                        <div class="form-group"><label>Date</label><input type="date" id="editFeedbackDate" name="feedbackDate" class="form-control" required></div>
                    </div>
                </div>
                <div class="modal-footer"><button type="button" class="btn btn-ghost" onclick="closeModal('editModal')">Cancel</button><button type="submit" class="btn btn-primary"><i class="bi bi-check-lg"></i>Update Feedback</button></div>
            </form>
        </div>
    </div>

    <script src="${pageContext.request.contextPath}/js/app.js"></script>
    <script>
        function editFeedback(id, subject, message, rating, category, date) {
            document.getElementById('editFeedbackId').value = id;
            document.getElementById('editSubject').value = subject;
            document.getElementById('editMessage').value = message;
            document.getElementById('editRatingValue').value = rating;
            document.getElementById('editCategory').value = category;
            document.getElementById('editFeedbackDate').value = date;
            setEditRating(rating);
            openModal('editModal');
        }

        function setAddRating(rating) {
            document.getElementById('addRatingValue').value = rating;
            var stars = document.querySelectorAll('#addStarRating .bi');
            stars.forEach(function(star) {
                var r = parseInt(star.getAttribute('data-rating'));
                star.className = r <= rating ? 'bi bi-star-fill' : 'bi bi-star';
            });
        }

        function setEditRating(rating) {
            document.getElementById('editRatingValue').value = rating;
            var stars = document.querySelectorAll('#editStarRating .bi');
            stars.forEach(function(star) {
                var r = parseInt(star.getAttribute('data-rating'));
                star.className = r <= rating ? 'bi bi-star-fill' : 'bi bi-star';
            });
        }

        function filterToUsers() {
            var type = document.getElementById('addFeedbackType').value;
            var fromSelect = document.getElementById('addFromUser');
            var toSelect = document.getElementById('addToUser');
            var fromOptions = fromSelect.querySelectorAll('option[data-role]');
            var toOptions = toSelect.querySelectorAll('option[data-role]');

            fromSelect.innerHTML = '<option value="">Select User</option>';
            toSelect.innerHTML = '<option value="">Select User</option>';

            if (type === 'TEACHER_TO_STUDENT') {
                fromOptions.forEach(function(opt) {
                    if (opt.getAttribute('data-role') === 'TEACHER') fromSelect.appendChild(opt.cloneNode(true));
                });
                toOptions.forEach(function(opt) {
                    if (opt.getAttribute('data-role') === 'STUDENT') toSelect.appendChild(opt.cloneNode(true));
                });
            } else {
                fromOptions.forEach(function(opt) {
                    if (opt.getAttribute('data-role') === 'STUDENT') fromSelect.appendChild(opt.cloneNode(true));
                });
                toOptions.forEach(function(opt) {
                    if (opt.getAttribute('data-role') === 'TEACHER') toSelect.appendChild(opt.cloneNode(true));
                });
            }
        }

        setAddRating(3);
        TableSort.init('feedbackTable');
        document.getElementById('typeFilter').addEventListener('change', function() {
            var type = this.value;
            var rows = document.querySelectorAll('#feedbackTable tbody tr');
            rows.forEach(function(row) {
                if (!type || row.cells[2].textContent.includes(type === 'TEACHER_TO_STUDENT' ? 'Teacher -> Student' : 'Student -> Teacher')) {
                    row.style.display = '';
                } else {
                    row.style.display = 'none';
                }
            });
        });
        TableFilter.init('searchFeedback', 'feedbackTable');
    </script>
</body>
</html>
