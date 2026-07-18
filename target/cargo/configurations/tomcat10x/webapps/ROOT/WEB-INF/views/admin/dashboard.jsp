<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<!DOCTYPE html>
<html lang="en" data-theme="light">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin Dashboard - SMS</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
    <script src="https://cdn.jsdelivr.net/npm/chart.js@4.4.0/dist/chart.umd.min.js"></script>
</head>
<body>
    <div class="app-layout">
        <nav class="sidebar" id="sidebar">
            <div class="sidebar-brand">
                <div class="sidebar-brand-icon"><i class="bi bi-mortarboard-fill"></i></div>
                <div class="sidebar-brand-text">
                    <h3>SMS</h3>
                    <span>Admin Panel</span>
                </div>
            </div>
            <div class="sidebar-nav">
                <div class="sidebar-section">
                    <div class="sidebar-section-title">Main</div>
                    <ul>
                        <li class="nav-item active"><a href="${pageContext.request.contextPath}/admin/dashboard"><i class="bi bi-grid-1x2-fill"></i><span>Dashboard</span></a></li>
                    </ul>
                </div>
                <div class="sidebar-section">
                    <div class="sidebar-section-title">Management</div>
                    <ul>
                        <li class="nav-item"><a href="${pageContext.request.contextPath}/admin/students/list"><i class="bi bi-people-fill"></i><span>Students</span></a></li>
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
                    <div class="sidebar-user-info">
                        <div class="sidebar-user-name">${sessionScope.name}</div>
                        <div class="sidebar-user-role">Administrator</div>
                    </div>
                </div>
            </div>
        </nav>

        <main class="main-content">
            <div class="top-bar">
                <div class="top-bar-left">
                    <button class="mobile-menu-btn" onclick="toggleSidebar()"><i class="bi bi-list"></i></button>
                    <h1>Dashboard</h1>
                </div>
                <div class="top-bar-right">
                    <button class="theme-toggle" onclick="toggleTheme()" title="Toggle Dark Mode">
                        <i class="bi bi-moon-fill" id="themeIcon"></i>
                    </button>
                </div>
            </div>

            <div class="content-area">
                <div class="stats-grid">
                    <div class="stat-card students">
                        <div class="stat-card-header">
                            <div class="stat-card-icon students"><i class="bi bi-people-fill"></i></div>
                        </div>
                        <div class="stat-card-value">${totalStudents}</div>
                        <div class="stat-card-label">Total Students</div>
                    </div>
                    <div class="stat-card courses">
                        <div class="stat-card-header">
                            <div class="stat-card-icon courses"><i class="bi bi-book-fill"></i></div>
                        </div>
                        <div class="stat-card-value">${totalCourses}</div>
                        <div class="stat-card-label">Total Courses</div>
                    </div>
                    <div class="stat-card teachers">
                        <div class="stat-card-header">
                            <div class="stat-card-icon teachers"><i class="bi bi-person-workspace"></i></div>
                        </div>
                        <div class="stat-card-value">${totalTeachers}</div>
                        <div class="stat-card-label">Total Teachers</div>
                    </div>
                    <div class="stat-card marks">
                        <div class="stat-card-header">
                            <div class="stat-card-icon marks"><i class="bi bi-pencil-square"></i></div>
                        </div>
                        <div class="stat-card-value">${totalMarks}</div>
                        <div class="stat-card-label">Marks Entries</div>
                    </div>
                </div>

                <div class="charts-grid">
                    <div class="card">
                        <div class="card-header">
                            <h3><i class="bi bi-bar-chart-fill" style="color:var(--primary);margin-right:8px;"></i>Subject-wise Average</h3>
                        </div>
                        <div class="card-body">
                            <div class="chart-container"><canvas id="subjectChart"></canvas></div>
                        </div>
                    </div>
                    <div class="card">
                        <div class="card-header">
                            <h3><i class="bi bi-pie-chart-fill" style="color:var(--success);margin-right:8px;"></i>Grade Distribution</h3>
                        </div>
                        <div class="card-body">
                            <div class="chart-container"><canvas id="gradeChart"></canvas></div>
                        </div>
                    </div>
                </div>

                <div class="charts-grid">
                    <div class="card">
                        <div class="card-header">
                            <h3><i class="bi bi-speedometer" style="color:var(--warning);margin-right:8px;"></i>Overall Performance</h3>
                        </div>
                        <div class="card-body" style="text-align:center;padding:40px;">
                            <div style="font-size:48px;font-weight:800;color:var(--primary);margin-bottom:8px;">${String.format("%.1f", averageMarks)}%</div>
                            <div style="font-size:14px;color:var(--text-secondary);margin-bottom:20px;">Class Average</div>
                            <div class="progress" style="height:12px;border-radius:6px;">
                                <div class="progress-bar ${averageMarks >= 70 ? 'green' : averageMarks >= 50 ? 'blue' : 'red'}" style="width:${averageMarks}%;border-radius:6px;"></div>
                            </div>
                        </div>
                    </div>
                    <div class="card">
                        <div class="card-header">
                            <h3><i class="bi bi-trophy-fill" style="color:var(--success);margin-right:8px;"></i>Top Performers</h3>
                        </div>
                        <div class="card-body" id="topPerformers">
                            <div class="skeleton skeleton-stat"></div>
                        </div>
                    </div>
                </div>

                <div class="charts-grid">
                    <div class="card">
                        <div class="card-header">
                            <h3><i class="bi bi-bar-chart-steps" style="color:var(--info);margin-right:8px;"></i>GPA Distribution</h3>
                        </div>
                        <div class="card-body">
                            <div class="chart-container"><canvas id="gpaChart"></canvas></div>
                        </div>
                    </div>
                    <div class="card">
                        <div class="card-header">
                            <h3><i class="bi bi-lightning-fill" style="color:var(--danger);margin-right:8px;"></i>Quick Actions</h3>
                        </div>
                        <div class="card-body">
                            <a href="${pageContext.request.contextPath}/admin/students/list" class="btn btn-primary w-full mb-2"><i class="bi bi-person-plus-fill"></i>Manage Students</a>
                            <a href="${pageContext.request.contextPath}/admin/courses/list" class="btn btn-success w-full mb-2"><i class="bi bi-book"></i>Manage Courses</a>
                            <a href="${pageContext.request.contextPath}/admin/marks/list" class="btn btn-warning w-full mb-2"><i class="bi bi-pencil"></i>Enter Marks</a>
                            <a href="${pageContext.request.contextPath}/admin/users/list" class="btn btn-ghost w-full"><i class="bi bi-person-gear"></i>Manage Users</a>
                        </div>
                    </div>
                </div>
            </div>
        </main>
    </div>

    <div class="toast-container" id="toastContainer"></div>

    <script src="https://cdn.jsdelivr.net/npm/chart.js@4.4.0/dist/chart.umd.min.js"></script>
    <script src="${pageContext.request.contextPath}/js/app.js"></script>
    <script>
        // Load top performers
        fetch('${pageContext.request.contextPath}/admin/analytics?type=top-performers')
            .then(function(r){return r.json()})
            .then(function(data){
                var container=document.getElementById('topPerformers');
                if(!data.performers||data.performers.length===0){container.innerHTML='<div style="text-align:center;padding:20px;color:var(--text-muted);">No data available</div>';return;}
                var html='';
                data.performers.forEach(function(p,i){
                    var medal=i===0?'🥇':i===1?'🥈':i===2?'🥉':'';
                    html+='<div style="display:flex;align-items:center;gap:12px;padding:10px 0;border-bottom:1px solid var(--border-color);">';
                    html+='<div style="font-size:18px;width:28px;text-align:center;">'+medal+'</div>';
                    html+='<div style="flex:1;"><div style="font-weight:600;font-size:14px;">'+p.name+'</div><div style="font-size:12px;color:var(--text-secondary);">'+p.enrollmentNo+'</div></div>';
                    html+='<div style="text-align:right;"><div style="font-weight:700;font-size:16px;color:var(--primary);">'+p.average+'%</div><div style="font-size:11px;color:var(--text-secondary);">GPA: '+p.gpa.toFixed(1)+'</div></div>';
                    html+='</div>';
                });
                container.innerHTML=html;
            })
            .catch(function(){document.getElementById('topPerformers').innerHTML='<div style="text-align:center;padding:20px;color:var(--text-muted);">Failed to load</div>';});

        // Load GPA distribution chart
        fetch('${pageContext.request.contextPath}/admin/analytics?type=gpa')
            .then(function(r){return r.json()})
            .then(function(data){
                new Chart(document.getElementById('gpaChart'),{
                    type:'bar',
                    data:{
                        labels:Object.keys(data.distribution),
                        datasets:[{
                            label:'Students',
                            data:Object.values(data.distribution),
                            backgroundColor:['#10b981','#06b6d4','#3b82f6','#8b5cf6','#f59e0b','#ef4444'],
                            borderRadius:8,
                            borderSkipped:false
                        }]
                    },
                    options:{
                        responsive:true,
                        maintainAspectRatio:false,
                        plugins:{legend:{display:false}},
                        scales:{y:{beginAtZero:true,grid:{color:'#e2e8f0'}},x:{grid:{display:false}}}
                    }
                });
            })
            .catch(function(){});

        // Existing chart data
        fetch('${pageContext.request.contextPath}/admin/chart-data')
            .then(function(r) { return r.json(); })
            .then(function(data) {
                new Chart(document.getElementById('subjectChart'), {
                    type: 'bar',
                    data: {
                        labels: data.subjectNames,
                        datasets: [{
                            label: 'Average Marks',
                            data: data.subjectAverages,
                            backgroundColor: ['#6366f1','#10b981','#f59e0b','#ef4444','#06b6d4','#8b5cf6'],
                            borderRadius: 8,
                            borderSkipped: false
                        }]
                    },
                    options: {
                        responsive: true,
                        maintainAspectRatio: false,
                        plugins: { legend: { display: false } },
                        scales: {
                            y: { beginAtZero: true, max: 100, grid: { color: '#e2e8f0' } },
                            x: { grid: { display: false } }
                        }
                    }
                });
                new Chart(document.getElementById('gradeChart'), {
                    type: 'doughnut',
                    data: {
                        labels: Object.keys(data.gradeDistribution),
                        datasets: [{
                            data: Object.values(data.gradeDistribution),
                            backgroundColor: ['#10b981','#06b6d4','#3b82f6','#f59e0b','#f97316','#ef4444'],
                            borderWidth: 0,
                            spacing: 2
                        }]
                    },
                    options: {
                        responsive: true,
                        maintainAspectRatio: false,
                        cutout: '65%',
                        plugins: { legend: { position: 'right', labels: { padding: 16, usePointStyle: true } } }
                    }
                });
            })
            .catch(function() {});
    </script>
</body>
</html>
