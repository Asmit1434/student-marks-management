<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en" data-theme="light">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Login - Student Marks Management System</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body class="login-body">
    <div class="login-container">
        <div class="login-card">
            <div class="login-header">
                <div class="login-logo">
                    <i class="bi bi-mortarboard-fill"></i>
                </div>
                <h1>Student Marks System</h1>
                <p>Sign in to your account</p>
            </div>

            <% if (request.getAttribute("error") != null) { %>
                <div class="toast-container" style="position:relative;top:0;right:0;margin-bottom:16px;">
                    <div class="toast error" style="min-width:auto;">
                        <i class="bi bi-exclamation-circle-fill toast-icon"></i>
                        <span><%= request.getAttribute("error") %></span>
                    </div>
                </div>
            <% } %>

            <form action="${pageContext.request.contextPath}/login" method="post" class="login-form" id="loginForm">
                <div class="form-floating">
                    <i class="bi bi-person input-icon"></i>
                    <input type="text" id="username" name="username" required placeholder=" " autocomplete="username">
                    <label for="username">Username</label>
                </div>

                <div class="form-floating">
                    <i class="bi bi-lock input-icon"></i>
                    <input type="password" id="password" name="password" required placeholder=" " autocomplete="current-password">
                    <label for="password">Password</label>
                    <button type="button" class="password-toggle" onclick="togglePassword()">
                        <i class="bi bi-eye" id="toggleIcon"></i>
                    </button>
                </div>

                <button type="submit" class="btn-login" id="loginBtn">
                    <span class="btn-text">Sign In</span>
                    <div class="spinner"></div>
                </button>
            </form>

            <div class="quick-login">
                <div class="quick-login-title">Quick Demo Access</div>
                <div class="quick-login-buttons">
                    <button class="quick-login-btn" onclick="quickLogin('admin', 'admin123')">
                        <div class="role-icon admin"><i class="bi bi-shield-lock-fill"></i></div>
                        <div class="role-name">Admin</div>
                    </button>
                    <button class="quick-login-btn" onclick="quickLogin('teacher1', 'teacher123')">
                        <div class="role-icon teacher"><i class="bi bi-person-workspace"></i></div>
                        <div class="role-name">Teacher</div>
                    </button>
                    <button class="quick-login-btn" onclick="quickLogin('student1', 'student123')">
                        <div class="role-icon student"><i class="bi bi-person-fill"></i></div>
                        <div class="role-name">Student</div>
                    </button>
                </div>
            </div>
        </div>
    </div>

    <script>
        function togglePassword() {
            var pwd = document.getElementById('password');
            var icon = document.getElementById('toggleIcon');
            if (pwd.type === 'password') {
                pwd.type = 'text';
                icon.className = 'bi bi-eye-slash';
            } else {
                pwd.type = 'password';
                icon.className = 'bi bi-eye';
            }
        }

        function quickLogin(username, password) {
            document.getElementById('username').value = username;
            document.getElementById('password').value = password;
            document.getElementById('loginForm').submit();
        }

        document.getElementById('loginForm').addEventListener('submit', function() {
            document.getElementById('loginBtn').classList.add('loading');
        });
    </script>
</body>
</html>
