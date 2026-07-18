<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<!DOCTYPE html>
<html lang="en" data-theme="light">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Change Password - SMS</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
    <div class="app-layout">
        <nav class="sidebar" id="sidebar">
            <div class="sidebar-brand"><div class="sidebar-brand-icon"><i class="bi bi-mortarboard-fill"></i></div><div class="sidebar-brand-text"><h3>SMS</h3><span>${sessionScope.role eq 'admin' ? 'Admin Panel' : sessionScope.role eq 'teacher' ? 'Teacher Panel' : 'Student Portal'}</span></div></div>
            <div class="sidebar-nav">
                <div class="sidebar-section"><div class="sidebar-section-title">Main</div><ul>
                    <li class="nav-item"><a href="${pageContext.request.contextPath}/${sessionScope.role}/dashboard"><i class="bi bi-grid-1x2-fill"></i><span>Dashboard</span></a></li>
                </ul></div>
                <c:if test="${sessionScope.role == 'ADMIN'}">
                <div class="sidebar-section"><div class="sidebar-section-title">Management</div><ul>
                    <li class="nav-item"><a href="${pageContext.request.contextPath}/admin/feedback/list"><i class="bi bi-chat-heart"></i><span>Feedback</span></a></li>
                </ul></div>
                </c:if>
                <c:if test="${sessionScope.role == 'TEACHER'}">
                <div class="sidebar-section"><div class="sidebar-section-title">Management</div><ul>
                    <li class="nav-item"><a href="${pageContext.request.contextPath}/teacher/feedback/list"><i class="bi bi-chat-heart"></i><span>Feedback</span></a></li>
                </ul></div>
                </c:if>
                <c:if test="${sessionScope.role == 'STUDENT'}">
                <div class="sidebar-section"><div class="sidebar-section-title">Academics</div><ul>
                    <li class="nav-item"><a href="${pageContext.request.contextPath}/student/feedback/list"><i class="bi bi-chat-heart"></i><span>My Feedback</span></a></li>
                </ul></div>
                </c:if>
                <div class="sidebar-section"><div class="sidebar-section-title">Account</div><ul>
                    <li class="nav-item active"><a href="${pageContext.request.contextPath}/${sessionScope.role}/password"><i class="bi bi-key-fill"></i><span>Change Password</span></a></li>
                    <li class="nav-item"><a href="${pageContext.request.contextPath}/logout" style="color:#ef4444;"><i class="bi bi-box-arrow-left"></i><span>Logout</span></a></li>
                </ul></div>
            </div>
            <div class="sidebar-footer"><div class="sidebar-user"><div class="sidebar-avatar ${sessionScope.role}">${sessionScope.name.charAt(0)}</div><div class="sidebar-user-info"><div class="sidebar-user-name">${sessionScope.name}</div><div class="sidebar-user-role">${sessionScope.role}</div></div></div></div>
        </nav>

        <main class="main-content">
            <div class="top-bar"><div class="top-bar-left"><button class="mobile-menu-btn" onclick="toggleSidebar()"><i class="bi bi-list"></i></button><h1>Change Password</h1></div><div class="top-bar-right"><button class="theme-toggle" onclick="toggleTheme()"><i class="bi bi-moon-fill" id="themeIcon"></i></button></div></div>

            <div class="content-area">
                <div style="max-width:480px;margin:0 auto;" class="animate-slide-up">
                    <c:if test="${not empty error}">
                        <div style="background:var(--danger);color:#fff;padding:12px 16px;border-radius:12px;margin-bottom:20px;display:flex;align-items:center;gap:8px;">
                            <i class="bi bi-exclamation-circle-fill"></i>${error}
                        </div>
                    </c:if>
                    <c:if test="${not empty success}">
                        <div style="background:var(--success);color:#fff;padding:12px 16px;border-radius:12px;margin-bottom:20px;display:flex;align-items:center;gap:8px;">
                            <i class="bi bi-check-circle-fill"></i>${success}
                        </div>
                    </c:if>

                    <div class="card" style="padding:0;overflow:hidden;">
                        <div class="card-header"><div class="card-header-icon"><i class="bi bi-key-fill"></i></div><div class="card-header-text"><h3>Update Your Password</h3><span>Enter your current and new password</span></div></div>
                        <div class="card-body">
                            <form method="post" action="${pageContext.request.contextPath}/${sessionScope.role}/password">
                                <div class="form-group">
                                    <label>Current Password</label>
                                    <div class="input-group" style="position:relative;">
                                        <input type="password" name="currentPassword" class="form-control" required placeholder="Enter current password" id="currentPw">
                                        <button type="button" class="btn btn-xs btn-ghost" onclick="togglePw('currentPw')" style="position:absolute;right:8px;top:50%;transform:translateY(-50%);"><i class="bi bi-eye"></i></button>
                                    </div>
                                </div>
                                <div class="form-group">
                                    <label>New Password</label>
                                    <div class="input-group" style="position:relative;">
                                        <input type="password" name="newPassword" class="form-control" required placeholder="Enter new password" minlength="4" id="newPw" oninput="checkPwStrength(this.value)">
                                        <button type="button" class="btn btn-xs btn-ghost" onclick="togglePw('newPw')" style="position:absolute;right:8px;top:50%;transform:translateY(-50%);"><i class="bi bi-eye"></i></button>
                                    </div>
                                    <div id="pwStrength" style="margin-top:8px;height:4px;border-radius:2px;background:var(--input-bg);overflow:hidden;">
                                        <div id="pwStrengthBar" style="height:100%;width:0%;border-radius:2px;transition:all 0.3s;"></div>
                                    </div>
                                    <div id="pwStrengthText" style="font-size:12px;margin-top:4px;color:var(--text-secondary);"></div>
                                </div>
                                <div class="form-group">
                                    <label>Confirm New Password</label>
                                    <div class="input-group" style="position:relative;">
                                        <input type="password" name="confirmPassword" class="form-control" required placeholder="Confirm new password" id="confirmPw">
                                        <button type="button" class="btn btn-xs btn-ghost" onclick="togglePw('confirmPw')" style="position:absolute;right:8px;top:50%;transform:translateY(-50%);"><i class="bi bi-eye"></i></button>
                                    </div>
                                </div>
                                <button type="submit" class="btn btn-primary" style="width:100%;margin-top:8px;"><i class="bi bi-shield-lock"></i>Update Password</button>
                            </form>
                        </div>
                    </div>
                </div>
            </div>
        </main>
    </div>

    <script src="${pageContext.request.contextPath}/js/app.js"></script>
    <script>
        function togglePw(id){var el=document.getElementById(id);el.type=el.type==='password'?'text':'password'}
        function checkPwStrength(pw){var bar=document.getElementById('pwStrengthBar'),txt=document.getElementById('pwStrengthText');var s=0;if(pw.length>=4)s++;if(pw.length>=8)s++;if(/[A-Z]/.test(pw))s++;if(/[0-9]/.test(pw))s++;if(/[^A-Za-z0-9]/.test(pw))s++;var colors=['#ef4444','#f59e0b','#3b82f6','#10b981','#10b981'];var labels=['Very Weak','Weak','Fair','Strong','Very Strong'];bar.style.width=(s*20)+'%';bar.style.background=colors[Math.min(s,4)];txt.textContent=pw.length>0?labels[Math.min(s,4)]:'';txt.style.color=colors[Math.min(s,4)]}
    </script>
</body>
</html>
